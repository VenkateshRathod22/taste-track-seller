import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/network/api_exception.dart';
import '../data/pos_models.dart';
import '../data/pos_offline.dart';
import '../data/pos_offline_store.dart';
import '../data/pos_repository.dart';

/// Where the till is in its start-up: nothing set up yet → which till this
/// device is → who's using it (PIN) → is a shift open → selling.
enum PosStage {
  loading,
  error,
  needsSetup,
  needsRegister,
  locked,
  needsShift,
  ready
}

/// The till session (docs/POS_PLAN.md §6): the store's POS setup, which
/// register this device is, the cashier who unlocked it (and their token),
/// the open shift and the catalogue cache. Locks itself after a few idle
/// minutes, like any counter till.
///
/// Offline (§9): the setup, catalogue and price snapshot are kept on the
/// device; a cashier who unlocked the till online in the last day can unlock
/// it again with no internet, and cash and card-machine sales queue here
/// until they sync — oldest first, each with the client_ref it was made with.
class PosSessionController extends GetxController {
  PosSessionController(
      {PosRepository? repository,
      SharedPreferences? prefs,
      PosOfflineStore? store})
      : repo = repository ?? PosRepository(),
        _prefsOverride = prefs,
        _store = store ?? PosFileStore();

  static const idleLock = Duration(minutes: 5);
  static const _registerKey = 'pos.register_id';
  static const _deviceKey = 'pos.device_id';

  /// How long a cashier's last online unlock lets them in offline.
  static const offlinePinValid = Duration(hours: 24);
  static const _pinRounds = 20000;
  static const _syncEvery = Duration(seconds: 20);

  final PosRepository repo;
  final SharedPreferences? _prefsOverride;
  final PosOfflineStore _store;

  final stage = PosStage.loading.obs;
  final error = RxnString();
  final boot = Rxn<PosBootstrap>();
  final register = Rxn<PosRegisterInfo>();
  final staff = Rxn<PosStaffMember>();
  final shiftId = RxnInt();
  final catalog = PosCatalog.empty.obs;
  final catalogLoading = false.obs;

  /// The server can't be reached; the till sells from [pack].
  final offline = false.obs;
  final pack = Rxn<PosOfflinePack>();
  final queue = <PosOfflineSale>[].obs;
  final syncing = false.obs;

  DateTime? _tokenExpires;
  Timer? _idle;
  Timer? _sync;
  late String deviceId;

  /// The cashier was let in by this device's PIN check, not the server's:
  /// no token, so the till keeps selling offline until the next unlock.
  bool _offlineUnlock = false;
  Map<String, dynamic> _verifiers = {};
  Map<String, dynamic> _receiptSeq = {};
  final _wrongPins = <int, ({int count, DateTime at})>{};

  Future<SharedPreferences> get _prefs async =>
      _prefsOverride ?? await SharedPreferences.getInstance();

  /// Sales are priced and saved on the device.
  bool get sellsOffline => offline.value || _offlineUnlock;

  int get waitingCount => queue.where((s) => !s.failed).length;

  @override
  void onInit() {
    super.onInit();
    load();
  }

  @override
  void onClose() {
    _idle?.cancel();
    _sync?.cancel();
    repo.staffToken = null;
    super.onClose();
  }

  Future<void> load() async {
    stage.value = PosStage.loading;
    error.value = null;
    final prefs = await _prefs;
    deviceId = prefs.getString(_deviceKey) ?? const Uuid().v4();
    await prefs.setString(_deviceKey, deviceId);
    await _loadQueue();

    try {
      final data = await repo.bootstrap();
      offline.value = false;
      boot.value = data;
      final savedId = prefs.getInt(_registerKey);
      register.value = data.registers.firstWhereOrNull((r) => r.id == savedId);
      shiftId.value = register.value?.openShift?.id;
      await _readCache(keepServerSetup: true);
      unawaited(refreshCatalog());
      unawaited(_saveCache());
      _route();
    } catch (e) {
      if (isNetworkError(e) && await _readCache()) {
        markOffline();
        _route();
        return;
      }
      error.value = friendlyError(e);
      stage.value = PosStage.error;
    }
    if (queue.isNotEmpty) _scheduleSync();
  }

  void _route() {
    final data = boot.value;
    if (data == null) return;
    if (data.needsSetup) {
      stage.value = PosStage.needsSetup;
    } else if (register.value == null) {
      stage.value = PosStage.needsRegister;
    } else if (!_unlocked) {
      stage.value = PosStage.locked;
    } else if (shiftId.value == null) {
      stage.value = PosStage.needsShift;
    } else {
      stage.value = PosStage.ready;
    }
  }

  bool get _unlocked =>
      staff.value != null &&
      (_offlineUnlock || repo.staffToken != null) &&
      (_tokenExpires?.isAfter(DateTime.now()) ?? false);

  /// The store's first manager and its first till, in one go.
  Future<void> setUp(
      {required String name,
      required String pin,
      required String tillName}) async {
    final manager =
        await repo.createStaff(name: name, pin: pin, role: 'manager');
    // Unlocked as that manager, who may then add the till.
    await unlock(manager, pin);
    final till = await repo.createRegister(tillName, deviceId: deviceId);
    await _saveRegister(till);
    await load();
  }

  Future<void> useRegister(PosRegisterInfo till) async {
    await _saveRegister(till);
    if (till.deviceId != deviceId) {
      // Best effort: the till now lives on this device.
      unawaited(repo.updateRegister(
          till.id, {'device_id': deviceId}).then((_) {}, onError: (_) {}));
    }
    register.value = till;
    shiftId.value = till.openShift?.id;
    unawaited(refreshPack(force: true));
    unawaited(_saveCache());
    _route();
  }

  Future<void> createRegister(String name) async {
    final till = await repo.createRegister(name, deviceId: deviceId);
    final data = boot.value;
    if (data != null) {
      boot.value = PosBootstrap(
        storeName: data.storeName,
        storeAddress: data.storeAddress,
        taxNumber: data.taxNumber,
        receiptFooter: data.receiptFooter,
        requireCustomer: data.requireCustomer,
        cashStep: data.cashStep,
        needsSetup: false,
        staff: data.staff,
        registers: [...data.registers, till],
        refundDays: data.refundDays,
        pricesIncludeTax: data.pricesIncludeTax,
        raw: data.raw,
      );
    }
    await useRegister(till);
    // The device's copy of the setup should know the new till too.
    unawaited(repo.bootstrap().then((fresh) {
      boot.value = fresh;
      return _saveCache();
    }, onError: (_) {}));
  }

  Future<void> _saveRegister(PosRegisterInfo till) async {
    final prefs = await _prefs;
    await prefs.setInt(_registerKey, till.id);
  }

  /// A cashier's PIN unlocks the till for them. With no internet, the PIN
  /// is checked against the one they last unlocked with online.
  Future<void> unlock(PosStaffMember member, String pin) async {
    try {
      final result = await repo.verifyPin(member.id, pin);
      repo.staffToken = result.token;
      _tokenExpires = result.expiresAt;
      _offlineUnlock = false;
      staff.value = result.staff;
      _rememberPin(result.staff, pin);
    } catch (e) {
      if (!isNetworkError(e)) rethrow;
      markOffline();
      staff.value = _checkOfflinePin(member, pin);
      repo.staffToken = null;
      _offlineUnlock = true;
      _tokenExpires = DateTime.now().add(const Duration(hours: 12));
    }
    touch();
    _route();
  }

  /// A manager's PIN for one action; returns the approver token.
  Future<String> approve(PosStaffMember manager, String pin) async {
    if (sellsOffline) throw PosOfflineBlocked(l10n.posOfflineNeedsManager);
    return (await repo.verifyPin(manager.id, pin, approval: true)).token;
  }

  void lock() {
    _idle?.cancel();
    repo.staffToken = null;
    _tokenExpires = null;
    _offlineUnlock = false;
    staff.value = null;
    _route();
  }

  /// Any tap at the till keeps it unlocked a while longer.
  void touch() {
    if (staff.value == null) return;
    _idle?.cancel();
    _idle = Timer(idleLock, lock);
  }

  Future<void> openShift(double float) async {
    final till = register.value;
    if (till == null) return;
    if (sellsOffline) throw PosOfflineBlocked(l10n.posOfflineNoShift);
    final report = await repo.openShift(till.id, float);
    shiftId.value = report.shiftId;
    unawaited(_saveCache());
    _route();
  }

  /// After the shift closes the till needs a new one before selling again.
  void shiftClosed() {
    shiftId.value = null;
    unawaited(_saveCache());
    _route();
  }

  /// The catalogue, re-downloaded only when it changed (ETag), and the
  /// offline price list with it.
  Future<void> refreshCatalog() async {
    if (catalogLoading.value) return;
    catalogLoading.value = true;
    try {
      final fresh = await repo.catalog(etag: catalog.value.etag);
      if (fresh != null) catalog.value = fresh;
      await refreshPack(force: fresh != null);
      if (fresh != null) unawaited(_saveCache());
    } catch (e) {
      // The till keeps the copy it has and sells from it offline.
      if (isNetworkError(e)) markOffline();
    } finally {
      catalogLoading.value = false;
    }
  }

  /// A new price snapshot when the catalogue changed or this one is
  /// past half its life.
  Future<void> refreshPack({bool force = false}) async {
    final till = register.value;
    if (till == null) return;
    final current = pack.value;
    final halfLife = current?.expiresAt.subtract(const Duration(hours: 12));
    if (!force &&
        current != null &&
        (halfLife?.isAfter(DateTime.now()) ?? false)) {
      return;
    }
    try {
      pack.value = await repo.offlinePack(till.id);
      await _saveCache();
    } catch (e) {
      if (isNetworkError(e)) markOffline();
    }
  }

  /// A 423 from the server: the cashier's token expired or was revoked.
  bool handleLocked(Object error) {
    if (error is ApiException && error.statusCode == 423) {
      lock();
      return true;
    }
    return false;
  }

  List<PosStaffMember> get managers =>
      (boot.value?.staff ?? const []).where((s) => s.isManager).toList();

  // ── Offline selling ────────────────────────────────────────────────

  /// A request got no answer: price and save sales here until one does.
  void markOffline() {
    offline.value = true;
    _scheduleSync();
  }

  /// Prices a cart from the snapshot. Throws [PosOfflineBlocked] when it
  /// can't be (no snapshot, too old, a product it doesn't know).
  PosQuote priceOffline(List<PosCartLine> lines,
      {PosDiscount? discount, List<PosTender> tenders = const []}) {
    final current = pack.value;
    if (current == null || !current.isFresh) {
      throw PosOfflineBlocked(l10n.posOfflinePackExpired);
    }
    return PosOfflinePricer(current).price(
      lines.map(PosPricedLine.ofCart).toList(),
      discount: discount,
      tenders: tenders,
      notInPriceList: () => l10n.posOfflineNotInPriceList,
    );
  }

  /// Saves a sale made with no internet and returns it as its receipt
  /// shows it. [clientRef] is the sale's own: if the server did get an
  /// earlier attempt, syncing finds it instead of selling twice.
  Future<PosSale> saveOfflineSale({
    required String clientRef,
    required List<PosCartLine> lines,
    required PosDiscount? discount,
    required List<PosTender> tenders,
  }) async {
    final till = register.value!;
    final cashier = staff.value!;
    final quote = priceOffline(lines, discount: discount, tenders: tenders);
    final now = DateTime.now();
    final receiptNumber = _nextReceiptNumber(till, now);

    final cash = tenders.firstWhereOrNull((t) => t.isCash);
    final cashDue = quote.cashDue;
    final tendered = cash == null ? null : (cash.tendered ?? cashDue);

    final payments = [
      for (final t in tenders.where((t) => !t.isCash))
        {
          'method': t.method,
          'label': l10n.posCardMachine,
          'amount': t.amount,
          'reference': t.reference,
        },
      if (cash != null && (cashDue > 0 || tenders.length == 1))
        {
          'method': 'cash',
          'label': l10n.posCash,
          'amount': cashDue,
          'tendered': tendered,
          'change_given': pack.value!.money.sub(tendered ?? cashDue, cashDue),
        },
    ];

    final sale = PosOfflineSale(
      clientRef: clientRef,
      receiptNumber: receiptNumber,
      createdAt: now,
      total: quote.total,
      payload: {
        'client_ref': clientRef,
        'register_id': till.id,
        'shift_id': shiftId.value,
        'staff_id': cashier.id,
        'snapshot_id': pack.value!.id,
        'offline_created_at': now.toUtc().toIso8601String(),
        'receipt_number': receiptNumber,
        'total': quote.total,
        'lines': lines.map((l) => l.toJson()).toList(),
        if (discount != null) 'discount': discount.toJson(),
        'tenders': tenders.map((t) => t.toJson()).toList(),
      },
      receipt: {
        'id': 0,
        'number': receiptNumber,
        'receipt_number': receiptNumber,
        'placed_at': now.toUtc().toIso8601String(),
        'staff': cashier.name,
        'register': till.name,
        'items': [
          for (var i = 0; i < lines.length; i++)
            {
              'id': 0,
              'title': lines[i].product.title,
              'qty': lines[i].qty,
              if (lines[i].weight != null) 'weight': lines[i].weight,
              'unit_price': lines[i].priceOverride ?? lines[i].product.price,
              'line_total': quote.lines[i].lineTotal,
              'manual_discount': quote.lines[i].manualDiscount,
              'options': [
                for (final name in lines[i].optionNames) {'name': name}
              ],
              'price_overridden': lines[i].priceOverride != null,
            }
        ],
        'subtotal': quote.subtotal,
        'discount': quote.discount,
        'tax_total': quote.taxTotal,
        'prices_include_tax': quote.pricesIncludeTax,
        'cash_rounding': quote.cashRounding,
        'total': quote.total,
        'payment_status': 'paid',
        'payments': payments,
        'offline': true,
        'pending_sync': true,
      },
    );

    queue.add(sale);
    await _saveQueue();
    unawaited(_saveCache());
    _scheduleSync(now: true);
    return sale.toSale();
  }

  /// Sends queued sales, oldest first, and keeps going while there are
  /// more. A sale the server refuses stays with its reason; one that hit a
  /// server error is tried again next time.
  Future<void> syncNow() async {
    // A run already going (a timer tick): wait for it, then look again.
    while (_inFlight != null) {
      await _inFlight;
    }
    final run = _syncOnce();
    _inFlight = run;
    try {
      await run;
    } finally {
      _inFlight = null;
    }
  }

  Future<void>? _inFlight;

  Future<void> _syncOnce() async {
    syncing.value = true;
    try {
      while (true) {
        final batch = queue.where((s) => !s.failed).take(25).toList();
        if (batch.isEmpty) {
          if (offline.value) await _probe();
          break;
        }
        final results =
            await repo.syncOffline(batch.map((s) => s.payload).toList());
        offline.value = false;
        var progressed = false;
        for (final result in results) {
          final ref = '${result['client_ref']}';
          final sale = queue.firstWhereOrNull((s) => s.clientRef == ref);
          if (sale == null) continue;
          switch (result['status']) {
            case 'synced' || 'duplicate':
              queue.remove(sale);
              progressed = true;
            case 'failed':
              sale.error = '${result['message'] ?? l10n.posOfflineNotSynced}';
              progressed = true;
          }
        }
        queue.refresh();
        await _saveQueue();
        if (!progressed) break; // server errors only: try again later
      }
    } catch (e) {
      if (isNetworkError(e)) offline.value = true;
    } finally {
      syncing.value = false;
      if (waitingCount == 0 && !offline.value) {
        _sync?.cancel();
        _sync = null;
      }
    }
  }

  /// A manager clears a sale the server refused (its till or shift is
  /// gone); it's still in the store's records on paper.
  Future<void> dropFailed(PosOfflineSale sale) async {
    if (!sale.failed || !(staff.value?.isManager ?? false)) return;
    queue.remove(sale);
    await _saveQueue();
  }

  /// Nothing to send, but are we back? A cheap call that also refreshes
  /// the setup and the price list.
  Future<void> _probe() async {
    try {
      final data = await repo.bootstrap();
      offline.value = false;
      boot.value = data;
      unawaited(refreshCatalog());
    } catch (_) {}
  }

  void _scheduleSync({bool now = false}) {
    _sync ??= Timer.periodic(_syncEvery, (_) => syncNow());
    if (now) unawaited(syncNow());
  }

  String _nextReceiptNumber(PosRegisterInfo till, DateTime at) {
    final day =
        '${at.month.toString().padLeft(2, '0')}${at.day.toString().padLeft(2, '0')}';
    final next = ((_receiptSeq[day] as num?)?.toInt() ?? 0) + 1;
    _receiptSeq = {day: next}; // only today's count is worth keeping
    return '${till.receiptPrefix}-$day-X${next.toString().padLeft(4, '0')}';
  }

  // ── Offline PIN check ──────────────────────────────────────────────
  //
  // No PIN or hash ever comes from the server. When a cashier unlocks the
  // till online, the device keeps a salted, stretched hash of the PIN they
  // typed; with no internet it lets them in again for a day.

  String _pinHash(String salt, int staffId, String pin) {
    List<int> bytes = utf8.encode('$salt:$staffId:$pin');
    for (var i = 0; i < _pinRounds; i++) {
      bytes = sha256.convert(bytes).bytes;
    }
    return base64Encode(bytes);
  }

  void _rememberPin(PosStaffMember member, String pin) {
    final random = Random.secure();
    final salt =
        base64Encode(List<int>.generate(16, (_) => random.nextInt(256)));
    _verifiers['${member.id}'] = {
      'salt': salt,
      'hash': _pinHash(salt, member.id, pin),
      'at': DateTime.now().toUtc().toIso8601String(),
      'staff': member.toJson(),
    };
    unawaited(_saveCache());
  }

  PosStaffMember _checkOfflinePin(PosStaffMember member, String pin) {
    final tries = _wrongPins[member.id];
    if (tries != null &&
        tries.count >= 5 &&
        DateTime.now().difference(tries.at) < const Duration(minutes: 5)) {
      throw PosOfflineBlocked(l10n.posOfflineTooManyTries);
    }

    final saved = _verifiers['${member.id}'];
    final at = saved is Map ? DateTime.tryParse('${saved['at']}') : null;
    if (saved is! Map ||
        at == null ||
        DateTime.now().difference(at) > offlinePinValid) {
      throw PosOfflineBlocked(l10n.posOfflinePinUnknown);
    }
    if (_pinHash('${saved['salt']}', member.id, pin) != saved['hash']) {
      final count = (tries?.count ?? 0) + 1;
      _wrongPins[member.id] = (count: count, at: DateTime.now());
      throw PosOfflineBlocked(l10n.posOfflineWrongPin);
    }
    _wrongPins.remove(member.id);
    return PosStaffMember.fromJson(
        Map<String, dynamic>.from(saved['staff'] as Map));
  }

  // ── The device's copy ──────────────────────────────────────────────

  /// Reads the device's copy. With [keepServerSetup] (we're online) only
  /// what the server doesn't send again is taken: the PIN checks, the
  /// receipt count, and the price list until a fresh one arrives.
  Future<bool> _readCache({bool keepServerSetup = false}) async {
    final cache = await _store.read('cache');
    if (cache == null) return false;
    _verifiers = Map<String, dynamic>.from((cache['verifiers'] as Map?) ?? {});
    _receiptSeq = Map<String, dynamic>.from((cache['receipts'] as Map?) ?? {});
    if (cache['pack'] is Map && pack.value == null) {
      final cached = PosOfflinePack.fromJson(
          Map<String, dynamic>.from(cache['pack'] as Map));
      if (cached.id != 0) pack.value = cached;
    }
    if (cache['catalog'] is Map && catalog.value.products.isEmpty) {
      catalog.value = PosCatalog.fromJson(
          Map<String, dynamic>.from(cache['catalog'] as Map),
          etag: keepServerSetup ? null : cache['catalog_etag'] as String?);
    }
    if (keepServerSetup) return true;

    if (cache['bootstrap'] is! Map) return false;
    boot.value = PosBootstrap.fromJson(
        Map<String, dynamic>.from(cache['bootstrap'] as Map));
    final registerId = (cache['register_id'] as num?)?.toInt();
    register.value =
        boot.value!.registers.firstWhereOrNull((r) => r.id == registerId);
    shiftId.value = (cache['shift_id'] as num?)?.toInt();
    return register.value != null;
  }

  Future<void> _saveCache() async {
    final data = boot.value;
    if (data == null) return;
    try {
      await _store.write('cache', {
        'bootstrap': data.raw,
        'register_id': register.value?.id,
        'shift_id': shiftId.value,
        'catalog': catalog.value.raw,
        'catalog_etag': catalog.value.etag,
        if (pack.value != null) 'pack': pack.value!.raw,
        'verifiers': _verifiers,
        'receipts': _receiptSeq,
      });
    } catch (_) {
      // A full or read-only disk: the till still sells online.
    }
  }

  Future<void> _loadQueue() async {
    final saved = await _store.read('queue');
    final list = saved?['sales'];
    if (list is List) {
      queue.assignAll(list
          .whereType<Map>()
          .map((e) => PosOfflineSale.fromJson(Map<String, dynamic>.from(e))));
    }
  }

  Future<void> _saveQueue() =>
      _store.write('queue', {'sales': queue.map((s) => s.toJson()).toList()});
}
