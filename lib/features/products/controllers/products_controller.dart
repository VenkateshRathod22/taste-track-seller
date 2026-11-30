import 'dart:async';

import 'package:get/get.dart';

import '../../../core/data/products_repository.dart';
import '../../../core/models/seller_product.dart';
import '../../../core/network/friendly_error.dart';

class ProductsController extends GetxController {
  ProductsController({ProductsRepository? repository})
      : _repo = repository ?? ProductsRepository();

  final ProductsRepository _repo;

  final filter = 'all'.obs;
  final products = <SellerProduct>[].obs;
  final isLoading = false.obs;
  final isLoadingMore = false.obs;
  final errorMessage = ''.obs;
  final loadMoreFailed = false.obs;

  /// Search text (title or SKU, server-side); empty = no search.
  final search = ''.obs;
  Timer? _searchDebounce;

  /// Products with a quick switch in flight.
  final busyIds = <int>{}.obs;

  /// Server totals per filter key; missing until the first count returns.
  final counts = <String, int>{}.obs;

  int _page = 1;
  int _lastPage = 1;

  /// Bumped on every reload so a slow response for an old tab is dropped.
  int _generation = 0;

  /// Filter keys; the screen maps each to a localized label.
  static const filters = ['all', 'active', 'out', 'paused', 'draft'];

  bool get hasMore => _page < _lastPage;

  /// Orders change stock: reload next time the tab is shown.
  bool _stale = false;
  DateTime? _loadedAt;

  void markStale() => _stale = true;

  /// Tab shown: reload when marked stale or older than a minute.
  void refreshIfStale() {
    final old = _loadedAt == null ||
        DateTime.now().difference(_loadedAt!) > const Duration(minutes: 1);
    if (_stale || old) loadData();
  }

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  /// False once the server is seen ignoring `in_stock` (it returned
  /// stocked items for the "Out" tab); "Out" then falls back to the
  /// out_of_stock status, which the server sets when stock hits zero.
  bool _serverStockFilter = true;

  /// Server-side filter for each tab. "Out" is by stock, not status.
  ({String? status, bool? inStock}) _query(String key) => switch (key) {
        'active' => (status: 'active', inStock: null),
        'out' => _serverStockFilter
            ? (status: null, inStock: false)
            : (status: 'out_of_stock', inStock: null),
        'paused' => (status: 'paused', inStock: null),
        'draft' => (status: 'draft', inStock: null),
        _ => (status: null, inStock: null),
      };

  Future<void> loadData() async {
    final generation = ++_generation;
    isLoading.value = true;
    errorMessage.value = '';
    loadMoreFailed.value = false;
    _refreshCounts();
    try {
      final q = _query(filter.value);
      final page = await _repo.list(
          status: q.status, inStock: q.inStock, search: search.value.trim());
      if (generation != _generation) return;
      if (filter.value == 'out' &&
          _serverStockFilter &&
          page.items.any((p) => !p.isUnavailable)) {
        _serverStockFilter = false;
        isLoading.value = false;
        return loadData();
      }
      _page = page.page;
      _lastPage = page.lastPage;
      products.assignAll(page.items);
      counts[filter.value] = page.total;
      _stale = false;
      _loadedAt = DateTime.now();
    } catch (e) {
      if (generation != _generation) return;
      products.clear();
      errorMessage.value = friendlyError(e);
    } finally {
      if (generation == _generation) isLoading.value = false;
    }
  }

  Future<void> loadMore() async {
    if (isLoading.value || isLoadingMore.value || !hasMore) return;
    final generation = _generation;
    isLoadingMore.value = true;
    loadMoreFailed.value = false;
    try {
      final q = _query(filter.value);
      final page = await _repo.list(
        status: q.status,
        inStock: q.inStock,
        search: search.value.trim(),
        page: _page + 1,
      );
      if (generation != _generation) return;
      _page = page.page;
      _lastPage = page.lastPage;
      final seen = products.map((p) => p.id).toSet();
      products.addAll(page.items.where((p) => !seen.contains(p.id)));
    } catch (_) {
      if (generation == _generation) loadMoreFailed.value = true;
    } finally {
      isLoadingMore.value = false;
    }
  }

  Future<void> _refreshCounts() async {
    await Future.wait(filters.map((key) async {
      try {
        var q = _query(key);
        var page =
            await _repo.list(status: q.status, inStock: q.inStock, perPage: 1);
        if (key == 'out' &&
            _serverStockFilter &&
            page.items.any((p) => !p.isUnavailable)) {
          _serverStockFilter = false;
          q = _query(key);
          page = await _repo.list(
              status: q.status, inStock: q.inStock, perPage: 1);
        }
        counts[key] = page.total;
      } catch (_) {
        // Keep the last known count; the tab still works without it.
      }
    }));
  }

  int? countFor(String key) => counts[key];

  /// Search box: reloads 350 ms after typing stops.
  void setSearch(String value) {
    if (value == search.value) return;
    search.value = value;
    _searchDebounce?.cancel();
    _searchDebounce = Timer(const Duration(milliseconds: 350), loadData);
  }

  bool isBusy(int id) => busyIds.contains(id);

  /// Quick switch from the list. Returns an error message, or null.
  Future<String?> setAvailability(SellerProduct product,
      {required bool available, bool untilTomorrow = false}) async {
    if (busyIds.contains(product.id)) return null;
    busyIds.add(product.id);
    try {
      final updated = await _repo.setAvailability(product.id,
          available: available, untilTomorrow: untilTomorrow);
      final index = products.indexWhere((p) => p.id == product.id);
      if (index >= 0) products[index] = updated;
      _refreshCounts();
      return null;
    } catch (e) {
      return friendlyError(e);
    } finally {
      busyIds.remove(product.id);
    }
  }

  @override
  void onClose() {
    _searchDebounce?.cancel();
    super.onClose();
  }

  void selectFilter(String key) {
    if (filter.value == key) return;
    filter.value = key;
    products.clear();
    loadData();
  }

  /// Deletes on the server, then reloads the list and counts.
  /// Returns false (and leaves the list alone) when the delete fails.
  Future<bool> deleteProduct(int id) async {
    try {
      await _repo.delete(id);
    } catch (_) {
      return false;
    }
    products.removeWhere((p) => p.id == id);
    await loadData();
    return true;
  }
}
