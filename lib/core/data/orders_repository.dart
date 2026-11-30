import '../network/seller_api.dart';
import '../models/seller_dashboard.dart';
import '../models/seller_order.dart';
import '../network/api_client.dart';

class OrdersRepository {
  OrdersRepository({ApiClient? apiClient})
      : _api = apiClient ?? SellerApi.client;

  final ApiClient _api;

  static const pageSize = 20;

  /// One page of orders in a tab [group] (`new`, `preparing`, …) or, failing
  /// that, in [statuses] (a comma list, e.g. `accepted,preparing`).
  Future<SellerOrderPage> list({
    String? group,
    String? statuses,
    int page = 1,
  }) async {
    final response = await _api.get(
      '/api/seller/orders',
      auth: true,
      query: {
        if (group != null && group.isNotEmpty)
          'group': group
        else if (statuses != null && statuses.isNotEmpty)
          'status': statuses,
        'page': '$page',
        'per_page': '$pageSize',
      },
    );
    final data = response['data'];
    final orders = data is List
        ? data
            .whereType<Map>()
            .map((e) => SellerOrder.fromJson(Map<String, dynamic>.from(e)))
            .toList(growable: false)
        : const <SellerOrder>[];
    final meta = response['meta'];
    final current =
        meta is Map ? (meta['current_page'] as num?)?.toInt() : null;
    final last = meta is Map ? (meta['last_page'] as num?)?.toInt() : null;
    return SellerOrderPage(
      orders: orders,
      page: current ?? page,
      // Without pagination meta, a full page suggests there may be more.
      lastPage: last ?? (orders.length >= pageSize ? page + 1 : page),
    );
  }

  Future<SellerOrderCounts> counts() async {
    final response = await _api.get('/api/seller/orders/counts', auth: true);
    final data = response['data'];
    return SellerOrderCounts.fromJson(
        data is Map ? Map<String, dynamic>.from(data) : const {});
  }

  Future<SellerOrder> show(int id) async {
    final response = await _api.get('/api/seller/orders/$id', auth: true);
    return _order(response);
  }

  Future<SellerOrder> accept(int id, {int? etaMinutes}) async {
    final response = await _api.patch(
      '/api/seller/orders/$id/accept',
      auth: true,
      body: {if (etaMinutes != null) 'eta_minutes': etaMinutes},
    );
    return _order(response);
  }

  Future<SellerOrder> reject(int id, {String? code, String? note}) async {
    final response = await _api.patch(
      '/api/seller/orders/$id/reject',
      auth: true,
      body: {
        if (code != null) 'reason_code': code,
        if (note != null && note.trim().isNotEmpty) 'note': note.trim(),
      },
    );
    return _order(response);
  }

  /// The shop cancels an order it accepted but the rider hasn't picked up
  /// (docs/SELLER_OPERATIONS.md "Cancel after accept"); 422
  /// `cancel_not_allowed` once it's too late.
  Future<SellerOrder> cancel(int id,
      {required String code, String? note}) async {
    final response = await _api.patch(
      '/api/seller/orders/$id/cancel',
      auth: true,
      body: {
        'reason_code': code,
        if (note != null && note.trim().isNotEmpty) 'note': note.trim(),
      },
    );
    return _order(response);
  }

  Future<SellerOrder> preparing(int id) async {
    final response =
        await _api.patch('/api/seller/orders/$id/preparing', auth: true);
    return _order(response);
  }

  Future<SellerOrder> ready(int id) async {
    final response =
        await _api.patch('/api/seller/orders/$id/ready', auth: true);
    return _order(response);
  }

  /// A pickup order handed over at the counter.
  Future<SellerOrder> collected(int id) async {
    final response =
        await _api.patch('/api/seller/orders/$id/collected', auth: true);
    return _order(response);
  }

  Future<SellerDashboard> dashboard() async {
    final response = await _api.get('/api/seller/dashboard', auth: true);
    final data = response['data'];
    return SellerDashboard.fromJson(
        data is Map ? Map<String, dynamic>.from(data) : const {});
  }

  SellerOrder _order(Map<String, dynamic> response) {
    final data = response['data'];
    return SellerOrder.fromJson(Map<String, dynamic>.from(data as Map));
  }
}
