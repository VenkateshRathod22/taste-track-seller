import '../models/seller_order.dart';
import '../models/seller_prescription.dart';
import '../network/api_client.dart';
import '../network/seller_api.dart';

/// The pharmacy's prescription desk (docs/PRESCRIPTIONS.md): orders whose
/// prescription must be verified before they can be accepted, and
/// "upload and get a quote" requests answered from the store's catalog.
class PrescriptionsRepository {
  PrescriptionsRepository({ApiClient? apiClient})
      : _api = apiClient ?? SellerApi.client;

  final ApiClient _api;

  Future<({int verify, int requests})> counts() async {
    final response =
        await _api.get('/api/seller/prescriptions/counts', auth: true);
    final data = response['data'];
    final map = data is Map ? data : const {};
    return (
      verify: (map['verify'] as num?)?.toInt() ?? 0,
      requests: (map['requests'] as num?)?.toInt() ?? 0,
    );
  }

  Future<List<RxRejectReason>> reasons() async {
    final response =
        await _api.get('/api/seller/prescriptions/reasons', auth: true);
    final data = response['data'];
    return data is List
        ? data
            .whereType<Map>()
            .map((e) => RxRejectReason.fromJson(Map<String, dynamic>.from(e)))
            .toList(growable: false)
        : const [];
  }

  static const pageSize = 30;

  /// Orders waiting for prescription verification, oldest first.
  Future<List<SellerOrder>> ordersToVerify() async =>
      (await ordersToVerifyPage()).items;

  /// One page of [ordersToVerify] (the desk loads more on scroll).
  Future<RxPage<SellerOrder>> ordersToVerifyPage({int page = 1}) async {
    final response = await _api.get('/api/seller/prescriptions/orders',
        auth: true, query: {'per_page': '$pageSize', 'page': '$page'});
    return RxPage.fromResponse(response, page, SellerOrder.fromJson);
  }

  Future<SellerOrder> approveOrder(int orderId, {DateTime? validUntil}) async {
    final response = await _api.post(
      '/api/seller/orders/$orderId/prescription/approve',
      auth: true,
      body: {
        if (validUntil != null)
          'valid_until': validUntil.toIso8601String().substring(0, 10),
      },
    );
    return SellerOrder.fromJson(
        Map<String, dynamic>.from(response['data'] as Map));
  }

  Future<SellerOrder> rejectOrder(int orderId,
      {required String code, String? note}) async {
    final response = await _api.post(
      '/api/seller/orders/$orderId/prescription/reject',
      auth: true,
      body: {
        'reason_code': code,
        if (note != null && note.trim().isNotEmpty) 'note': note.trim(),
      },
    );
    return SellerOrder.fromJson(
        Map<String, dynamic>.from(response['data'] as Map));
  }

  /// [tab]: `open` (to quote), `quoted`, `closed`.
  Future<List<SellerPrescription>> requests({String tab = 'open'}) async =>
      (await requestsPage(tab: tab)).items;

  /// One page of [requests].
  Future<RxPage<SellerPrescription>> requestsPage(
      {String tab = 'open', int page = 1}) async {
    final response = await _api.get('/api/seller/prescriptions/requests',
        auth: true,
        query: {'tab': tab, 'per_page': '$pageSize', 'page': '$page'});
    return RxPage.fromResponse(response, page, SellerPrescription.fromJson);
  }

  /// Takes an open request nearby pharmacies can see: from then on it's
  /// this pharmacy's to quote, and the patient's full details show
  /// (docs/PRESCRIPTIONS.md, "Open requests and privacy").
  /// Hands a claimed, unquoted request back to the zone pool.
  Future<SellerPrescription> release(int id) async {
    final response = await _api
        .post('/api/seller/prescriptions/requests/$id/release', auth: true);
    return SellerPrescription.fromJson(
        Map<String, dynamic>.from(response['data'] as Map));
  }

  Future<SellerPrescription> claim(int id) async {
    final response = await _api
        .post('/api/seller/prescriptions/requests/$id/claim', auth: true);
    return SellerPrescription.fromJson(
        Map<String, dynamic>.from(response['data'] as Map));
  }

  Future<SellerPrescription> request(int id) async {
    final response =
        await _api.get('/api/seller/prescriptions/requests/$id', auth: true);
    return SellerPrescription.fromJson(
        Map<String, dynamic>.from(response['data'] as Map));
  }

  Future<SellerPrescription> sendQuote(int id,
      {required List<QuoteLine> lines, String? notes}) async {
    final response = await _api.post(
      '/api/seller/prescriptions/requests/$id/quote',
      auth: true,
      body: {
        'items': lines.map((l) => l.toJson()).toList(),
        if (notes != null && notes.trim().isNotEmpty) 'notes': notes.trim(),
      },
    );
    return SellerPrescription.fromJson(
        Map<String, dynamic>.from(response['data'] as Map));
  }

  Future<SellerPrescription> rejectRequest(int id,
      {required String code, String? note}) async {
    final response = await _api.post(
      '/api/seller/prescriptions/requests/$id/reject',
      auth: true,
      body: {
        'reason_code': code,
        if (note != null && note.trim().isNotEmpty) 'note': note.trim(),
      },
    );
    return SellerPrescription.fromJson(
        Map<String, dynamic>.from(response['data'] as Map));
  }
}

/// One page of a desk list (Laravel pagination `meta`).
class RxPage<T> {
  const RxPage(this.items, {required this.page, required this.lastPage});

  factory RxPage.fromResponse(Map<String, dynamic> response, int page,
      T Function(Map<String, dynamic>) parse) {
    final data = response['data'];
    final items = data is List
        ? data
            .whereType<Map>()
            .map((e) => parse(Map<String, dynamic>.from(e)))
            .toList(growable: false)
        : <T>[];
    final meta = response['meta'];
    final current =
        meta is Map ? (meta['current_page'] as num?)?.toInt() : null;
    final last = meta is Map ? (meta['last_page'] as num?)?.toInt() : null;
    return RxPage(
      items,
      page: current ?? page,
      // Without meta, a full page suggests there may be more.
      lastPage: last ??
          (items.length >= PrescriptionsRepository.pageSize ? page + 1 : page),
    );
  }

  final List<T> items;
  final int page;
  final int lastPage;

  bool get hasMore => page < lastPage;
}
