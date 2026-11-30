import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/network/seller_api.dart';
import 'pos_models.dart';
import 'pos_offline.dart';

/// The till's calls (`/api/seller/pos/*`). Every call after unlocking carries
/// the cashier's token, and — for the one action a manager stepped in for —
/// the manager's approver token.
class PosRepository {
  PosRepository({ApiClient? apiClient}) : _api = apiClient ?? SellerApi.client;

  final ApiClient _api;

  /// Set by the session when a cashier unlocks the till.
  String? staffToken;

  Map<String, String> _headers({String? approver}) => {
        if (staffToken != null) 'X-Pos-Staff': staffToken!,
        if (approver != null) 'X-Pos-Approver': approver,
      };

  Map<String, dynamic> _data(Map<String, dynamic> response) {
    final data = response['data'];
    return data is Map ? Map<String, dynamic>.from(data) : const {};
  }

  // ── Setup ─────────────────────────────────────────────────────────

  Future<PosBootstrap> bootstrap() async => PosBootstrap.fromJson(
      _data(await _api.get('/api/seller/pos/bootstrap', auth: true)));

  Future<({String token, DateTime expiresAt, PosStaffMember staff})> verifyPin(
      int staffId, String pin,
      {bool approval = false}) async {
    final data = _data(await _api.post('/api/seller/pos/staff/verify',
        auth: true,
        body: {'staff_id': staffId, 'pin': pin, 'approval': approval}));
    return (
      token: '${data['token']}',
      expiresAt: DateTime.tryParse('${data['expires_at']}') ??
          DateTime.now().add(const Duration(hours: 1)),
      staff: PosStaffMember.fromJson(
          Map<String, dynamic>.from(data['staff'] as Map)),
    );
  }

  Future<PosStaffMember> createStaff({
    required String name,
    required String pin,
    String role = 'cashier',
    List<String> permissions = const [],
    double maxDiscountPercent = 0,
  }) async =>
      PosStaffMember.fromJson(_data(await _api.post('/api/seller/pos/staff',
          auth: true,
          headers: _headers(),
          body: {
            'name': name,
            'pin': pin,
            'role': role,
            'permissions': permissions,
            'max_discount_percent': maxDiscountPercent,
          })));

  Future<PosStaffMember> updateStaff(
          int id, Map<String, dynamic> changes) async =>
      PosStaffMember.fromJson(_data(await _api.patch(
          '/api/seller/pos/staff/$id',
          auth: true,
          headers: _headers(),
          body: changes)));

  Future<PosRegisterInfo> createRegister(String name,
          {String? deviceId}) async =>
      PosRegisterInfo.fromJson(_data(await _api.post(
          '/api/seller/pos/registers',
          auth: true,
          headers: _headers(),
          body: {'name': name, 'device_id': deviceId})));

  Future<PosRegisterInfo> updateRegister(
          int id, Map<String, dynamic> changes) async =>
      PosRegisterInfo.fromJson(_data(await _api.patch(
          '/api/seller/pos/registers/$id',
          auth: true,
          headers: _headers(),
          body: changes)));

  // ── Catalogue ─────────────────────────────────────────────────────

  /// Null when [etag] still matches: keep the copy you have.
  Future<PosCatalog?> catalog({String? etag}) async {
    final response = await _api.get('/api/seller/pos/catalog',
        auth: true, headers: {if (etag != null) 'If-None-Match': etag});
    if (response['_not_modified'] == true) return null;
    return PosCatalog.fromJson(response, etag: response['_etag'] as String?);
  }

  // ── Offline (docs/POS_PLAN.md §9) ───────────────────────────────

  /// The till's price list for selling with no internet.
  Future<PosOfflinePack> offlinePack(int registerId) async =>
      PosOfflinePack.fromJson(_data(await _api.get(
          '/api/seller/pos/offline-pack',
          auth: true,
          query: {'register_id': '$registerId'})));

  /// Queued sales, oldest first; one result each (synced, duplicate,
  /// failed or error). No cashier token: the sales already happened.
  Future<List<Map<String, dynamic>>> syncOffline(
      List<Map<String, dynamic>> sales) async {
    final response = await _api.post('/api/seller/pos/offline-sales',
        auth: true, body: {'sales': sales});
    final data = response['data'];
    return data is List
        ? data
            .whereType<Map>()
            .map((e) => Map<String, dynamic>.from(e))
            .toList()
        : const [];
  }

  /// A scanned or typed code → product (and option) id; null when unknown.
  Future<({int productId, int? optionId})?> lookup(String code) async {
    try {
      final data = _data(await _api.get('/api/seller/pos/lookup',
          auth: true, headers: _headers(), query: {'code': code}));
      return (
        productId: (data['product_id'] as num).toInt(),
        optionId: (data['option_id'] as num?)?.toInt()
      );
    } on ApiException catch (e) {
      if (e.statusCode == 404) return null;
      rethrow;
    }
  }

  // ── Sales ─────────────────────────────────────────────────────────

  Future<PosQuote> quote({
    required List<PosCartLine> lines,
    PosDiscount? discount,
    List<PosTender> tenders = const [],
    String? customerToken,
  }) async =>
      PosQuote.fromJson(_data(await _api.post('/api/seller/pos/quote',
          auth: true,
          headers: _headers(),
          body: {
            'lines': lines.map((l) => l.toJson()).toList(),
            if (discount != null) 'discount': discount.toJson(),
            if (tenders.isNotEmpty)
              'tenders': tenders.map((t) => t.toJson()).toList(),
            if (customerToken != null) 'customer_token': customerToken,
          })));

  Future<PosSale> completeSale({
    required String clientRef,
    required int registerId,
    required List<PosCartLine> lines,
    required List<PosTender> tenders,
    PosDiscount? discount,
    String? customerToken,
    String? approverToken,
    int? tabId,
  }) async =>
      PosSale.fromJson(_data(await _api.post('/api/seller/pos/sales',
          auth: true,
          headers: _headers(approver: approverToken),
          body: {
            'client_ref': clientRef,
            'register_id': registerId,
            'lines': lines.map((l) => l.toJson()).toList(),
            'tenders': tenders.map((t) => t.toJson()).toList(),
            if (discount != null) 'discount': discount.toJson(),
            if (customerToken != null) 'customer_token': customerToken,
            if (tabId != null) 'tab_id': tabId,
          })));

  Future<({List<PosSale> sales, bool more})> sales(
      {int? shiftId, String? query, int page = 1}) async {
    final response = await _api
        .get('/api/seller/pos/sales', auth: true, headers: _headers(), query: {
      'page': '$page',
      if (shiftId != null) 'shift_id': '$shiftId',
      if (query != null && query.isNotEmpty) 'q': query,
    });
    final data = response['data'];
    final meta = response['meta'];
    final list = data is List
        ? data
            .whereType<Map>()
            .map((e) => PosSale.fromJson(Map<String, dynamic>.from(e)))
            .toList()
        : <PosSale>[];
    final more =
        meta is Map && (meta['current_page'] ?? 1) < (meta['last_page'] ?? 1);
    return (sales: list, more: more);
  }

  Future<PosSale> sale(int id) async => PosSale.fromJson(_data(await _api
      .get('/api/seller/pos/sales/$id', auth: true, headers: _headers())));

  Future<PosSale> refund({
    required int saleId,
    required String clientRef,
    required int registerId,
    required Map<int, int> qtyByItem,
    required String method,
    required bool restock,
    String? reason,
    String? approverToken,
  }) async =>
      PosSale.fromJson(_data(await _api.post(
          '/api/seller/pos/sales/$saleId/refunds',
          auth: true,
          headers: _headers(approver: approverToken),
          body: {
            'client_ref': clientRef,
            'register_id': registerId,
            'lines': qtyByItem.entries
                .map((e) => {'order_item_id': e.key, 'qty': e.value})
                .toList(),
            'method': method,
            'restock': restock,
            if (reason != null && reason.isNotEmpty) 'reason': reason,
          })));

  Future<PosCustomer?> lookupCustomer(String phone) async {
    try {
      final data = _data(await _api.post('/api/seller/pos/customers/lookup',
          auth: true, headers: _headers(), body: {'phone': phone}));
      return PosCustomer(name: '${data['name']}', token: '${data['token']}');
    } on ApiException catch (e) {
      if (e.statusCode == 404) return null;
      rethrow;
    }
  }

  /// The customer's Taste Track pass (QR from their app). Null when expired.
  Future<PosCustomer?> readPass(String code) async {
    try {
      final data = _data(await _api.post('/api/seller/pos/customers/pass',
          auth: true, headers: _headers(), body: {'code': code}));
      return PosCustomer(
        name: '${data['name']}',
        token: '${data['token']}',
        pass: '${data['pass']}',
        walletAvailable: (data['wallet_available'] as num?)?.toDouble() ?? 0,
      );
    } on ApiException catch (e) {
      if (e.statusCode == 404) return null;
      rethrow;
    }
  }

  // ── Shifts and parked carts ───────────────────────────────────────

  Future<PosShiftReport> openShift(int registerId, double float) async =>
      PosShiftReport.fromJson(_data(await _api.post('/api/seller/pos/shifts',
          auth: true,
          headers: _headers(),
          body: {'register_id': registerId, 'opening_float': float})));

  Future<PosShiftReport> shiftReport(int shiftId) async =>
      PosShiftReport.fromJson(_data(await _api.get(
          '/api/seller/pos/shifts/$shiftId',
          auth: true,
          headers: _headers())));

  Future<PosShiftReport> moveCash(
          int shiftId, String type, double amount, String? reason,
          {String? approverToken}) async =>
      PosShiftReport.fromJson(_data(await _api.post(
          '/api/seller/pos/shifts/$shiftId/movements',
          auth: true,
          headers: _headers(approver: approverToken),
          body: {
            'type': type,
            'amount': amount,
            if (reason != null && reason.isNotEmpty) 'reason': reason
          })));

  Future<PosShiftReport> closeShift(int shiftId, double counted,
          {String? notes, String? approverToken}) async =>
      PosShiftReport.fromJson(_data(await _api.post(
          '/api/seller/pos/shifts/$shiftId/close',
          auth: true,
          headers: _headers(approver: approverToken),
          body: {
            'counted_cash': counted,
            if (notes != null && notes.isNotEmpty) 'notes': notes
          })));

  Future<List<PosHeldCart>> heldCarts() async {
    final response =
        await _api.get('/api/seller/pos/held', auth: true, headers: _headers());
    final data = response['data'];
    return data is List
        ? data
            .whereType<Map>()
            .map((e) => PosHeldCart.fromJson(Map<String, dynamic>.from(e)))
            .toList()
        : const [];
  }

  Future<void> holdCart(
          int registerId, String? label, List<PosCartLine> lines) =>
      _api.post('/api/seller/pos/held', auth: true, headers: _headers(), body: {
        'register_id': registerId,
        if (label != null && label.isNotEmpty) 'label': label,
        'lines': lines.map((l) => l.toJson()).toList(),
      });

  // ── Dine-in tabs (docs/POS_PLAN.md §20) ─────────────────────────

  Future<List<PosTab>> tabs() async {
    final response =
        await _api.get('/api/seller/pos/tabs', auth: true, headers: _headers());
    final data = response['data'];
    return data is List
        ? data
            .whereType<Map>()
            .map((e) => PosTab.fromJson(Map<String, dynamic>.from(e)))
            .toList()
        : const [];
  }

  Future<PosTab> openTab(
          {int? registerId,
          required String table,
          int? guests,
          List<Map<String, dynamic>> lines = const []}) async =>
      PosTab.fromJson(_data(await _api
          .post('/api/seller/pos/tabs', auth: true, headers: _headers(), body: {
        'register_id': registerId,
        'table': table,
        if (guests != null) 'guests': guests,
        'lines': lines,
      })));

  /// Saves the tab as of [version]. A 409 (`tab_changed`) means another
  /// till saved first; its `data` is the tab as it is now.
  Future<PosTab> saveTab(int id,
          {required int version,
          required List<Map<String, dynamic>> lines,
          String? table,
          int? guests}) async =>
      PosTab.fromJson(_data(await _api.patch('/api/seller/pos/tabs/$id',
          auth: true,
          headers: _headers(),
          body: {
            'version': version,
            'lines': lines,
            if (table != null) 'table': table,
            if (guests != null) 'guests': guests,
          })));

  Future<void> closeTab(int id, {String? approverToken}) =>
      _api.delete('/api/seller/pos/tabs/$id',
          auth: true, headers: _headers(approver: approverToken));

  /// Kitchen tickets for the kitchen display (docs/VENDOR_PANEL_PLAN.md §6).
  Future<void> postKitchenTickets(
          {int? registerId, required List<Map<String, dynamic>> tickets}) =>
      _api.post('/api/seller/pos/kitchen-tickets',
          auth: true,
          headers: _headers(),
          body: {'register_id': registerId, 'tickets': tickets});

  Future<void> dropHeldCart(int id) =>
      _api.delete('/api/seller/pos/held/$id', auth: true, headers: _headers());
}
