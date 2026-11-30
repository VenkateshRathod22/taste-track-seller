import 'dart:async';

import 'package:get/get.dart';

import '../../../core/data/prescriptions_repository.dart';
import '../../../core/data/products_repository.dart';
import '../../../core/models/seller_prescription.dart';
import '../../../core/models/seller_product.dart';
import '../../../core/network/friendly_error.dart';

/// Answer a quote request from the store's own catalog: each line is a
/// product (price comes from the catalog on the server) with a quantity,
/// optionally a substitute for a prescribed medicine, or a medicine the
/// pharmacy can't supply.
class RxRequestController extends GetxController {
  RxRequestController({
    PrescriptionsRepository? prescriptions,
    ProductsRepository? products,
  })  : _repo = prescriptions ?? PrescriptionsRepository(),
        _products = products ?? ProductsRepository();

  final PrescriptionsRepository _repo;
  final ProductsRepository _products;

  final requestId = int.tryParse(Get.parameters['id'] ?? '') ?? 0;

  final request = Rxn<SellerPrescription>();
  final reasons = <RxRejectReason>[].obs;
  final lines = <QuoteLine>[].obs;
  final notes = ''.obs;
  final searchResults = <SellerProduct>[].obs;
  final isSearching = false.obs;
  final isLoading = true.obs;
  final isSubmitting = false.obs;
  final isClaiming = false.obs;
  final error = ''.obs;

  Timer? _searchDebounce;
  int _searchSeq = 0;

  @override
  void onInit() {
    super.onInit();
    load();
  }

  @override
  void onClose() {
    _searchDebounce?.cancel();
    super.onClose();
  }

  Future<void> load() async {
    isLoading.value = true;
    error.value = '';
    try {
      request.value = await _repo.request(requestId);
      if (reasons.isEmpty) reasons.assignAll(await _repo.reasons());
    } catch (e) {
      error.value = friendlyError(e);
    } finally {
      isLoading.value = false;
    }
  }

  /// Takes an open request for this pharmacy (its full details then show).
  /// Returns an error message, or null on success.
  Future<String?> claim() async {
    if (isClaiming.value) return null;
    isClaiming.value = true;
    try {
      request.value = await _repo.claim(requestId);
      return null;
    } catch (e) {
      // Taken by another pharmacy meanwhile, or gone: show its real state.
      load();
      return friendlyError(e);
    } finally {
      isClaiming.value = false;
    }
  }

  /// Hands the request back to nearby pharmacies. Returns an error
  /// message, or null on success.
  Future<String?> release() async {
    if (isClaiming.value) return null;
    isClaiming.value = true;
    try {
      request.value = await _repo.release(requestId);
      lines.clear();
      return null;
    } catch (e) {
      return friendlyError(e);
    } finally {
      isClaiming.value = false;
    }
  }

  void search(String term) {
    _searchDebounce?.cancel();
    if (term.trim().length < 2) {
      searchResults.clear();
      return;
    }
    _searchDebounce = Timer(const Duration(milliseconds: 300), () async {
      final seq = ++_searchSeq;
      isSearching.value = true;
      try {
        final page = await _products.list(
            search: term.trim(), status: 'active', perPage: 15);
        if (seq == _searchSeq) searchResults.assignAll(page.items);
      } catch (_) {
        if (seq == _searchSeq) searchResults.clear();
      } finally {
        if (seq == _searchSeq) isSearching.value = false;
      }
    });
  }

  void addProduct(SellerProduct product) {
    lines.assignAll(
        addProductLine(lines, product.id, product.title, product.price));
    searchResults.clear();
  }

  void addUnavailable(String title) {
    if (title.trim().isEmpty) return;
    lines.add(QuoteLine(title: title.trim(), qty: 1, status: 'unavailable'));
  }

  void setQty(int index, int qty) =>
      lines[index] = lines[index].copyWith(qty: qty.clamp(1, 99));

  void setSubstitute(int index, String? prescribedName) {
    lines[index] = lines[index].copyWith(
      status: prescribedName == null ? 'available' : 'substitute',
      substituteFor: prescribedName ?? '',
    );
  }

  void removeLine(int index) => lines.removeAt(index);

  bool get canSend => !isSubmitting.value && quoteIsSendable(lines);

  /// Each returns an error message, or null on success.
  Future<String?> send() => _submit(() =>
      _repo.sendQuote(requestId, lines: lines.toList(), notes: notes.value));

  Future<String?> reject(String code, String? note) =>
      _submit(() => _repo.rejectRequest(requestId, code: code, note: note));

  Future<String?> _submit(Future<SellerPrescription> Function() action) async {
    if (isSubmitting.value) return null;
    isSubmitting.value = true;
    try {
      request.value = await action();
      lines.clear();
      return null;
    } catch (e) {
      return friendlyError(e);
    } finally {
      isSubmitting.value = false;
    }
  }
}

/// Adding a product already in the quote adds one to its quantity.
List<QuoteLine> addProductLine(
    List<QuoteLine> lines, int productId, String title, double price) {
  final index = lines.indexWhere((l) => l.productId == productId);
  if (index >= 0) {
    final copy = [...lines];
    copy[index] = copy[index].copyWith(qty: (copy[index].qty + 1).clamp(1, 99));
    return copy;
  }
  return [
    ...lines,
    QuoteLine(
        productId: productId,
        title: title,
        qty: 1,
        status: 'available',
        unitPrice: price),
  ];
}

/// A quote needs at least one product the customer can order, and every
/// substitute must say what it replaces.
bool quoteIsSendable(List<QuoteLine> lines) =>
    lines.any((l) => !l.isUnavailable && l.productId != null) &&
    lines.every((l) =>
        l.status != 'substitute' ||
        (l.substituteFor?.trim().isNotEmpty ?? false));

/// Items subtotal of the orderable lines (the server re-prices from the catalog).
double quoteSubtotal(List<QuoteLine> lines) => lines
    .where((l) => !l.isUnavailable)
    .fold(0.0, (sum, l) => sum + l.unitPrice * l.qty);
