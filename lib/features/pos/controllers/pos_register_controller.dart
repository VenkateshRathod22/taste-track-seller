import 'dart:async';

import 'package:get/get.dart';
import 'package:rapidmart_ui/rapidmart_ui.dart';
import 'package:uuid/uuid.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/network/api_exception.dart';
import '../data/pos_models.dart';
import '../data/pos_offline.dart';
import '../printing/pos_kitchen_ticket.dart';
import '../printing/receipt_printer.dart';
import 'pos_session_controller.dart';

/// The sale being rung up (docs/POS_PLAN.md §6.3): the cart, the cashier's
/// discounts, the customer, and the server's quote — re-asked a moment after
/// each change, only the newest answer kept. Charging sends the cart with a
/// client_ref fixed for the whole sale, so a retried checkout can't sell twice.
///
/// With no internet (docs/POS_PLAN.md §9) the cart is priced from the till's
/// snapshot and the sale is saved on the device, under that same client_ref:
/// a checkout whose answer was lost and then saved offline still syncs as
/// one sale.
class PosRegisterController extends GetxController {
  PosRegisterController({PosSessionController? session})
      : session = session ?? Get.find<PosSessionController>();

  final PosSessionController session;

  final lines = <PosCartLine>[].obs;
  final orderDiscount = Rxn<PosDiscount>();
  final customer = Rxn<PosCustomer>();
  final quote = Rxn<PosQuote>();
  final quoting = false.obs;
  final quoteError = RxnString();
  final charging = false.obs;
  final query = ''.obs;
  final categoryId = RxnInt();

  /// The dine-in table being served (docs/POS_PLAN.md §20), if any.
  final tab = Rxn<PosTab>();
  final tabBusy = false.obs;

  /// One id per sale, kept across retries of the same checkout.
  String _clientRef = const Uuid().v4();
  int _quoteSeq = 0;
  Timer? _debounce;

  @override
  void onClose() {
    _debounce?.cancel();
    super.onClose();
  }

  // ── Catalogue view ─────────────────────────────────────────────────

  List<PosProduct> get visibleProducts {
    final q = query.value;
    final cat = categoryId.value;
    return session.catalog.value.products
        .where((p) => (cat == null || p.categoryId == cat) && p.matches(q))
        .toList();
  }

  // ── Cart ───────────────────────────────────────────────────────────

  int get itemCount => lines.fold(0, (sum, l) => sum + l.qty);

  void add(PosProduct product,
      {List<int> optionIds = const [], double? weight, double? labelPrice}) {
    // Each weighing is its own line (docs/POS_PLAN.md §19).
    if (product.soldByWeight) {
      lines.add(PosCartLine(
        key: '${product.id}:w${++_weighings}',
        product: product,
        optionIds: optionIds,
        weight: weight,
        labelPrice: labelPrice,
      ));
      _changed();
      return;
    }
    final key = '${product.id}:${(List<int>.of(optionIds)..sort()).join(',')}';
    final existing = lines.firstWhereOrNull(
        (l) => l.key == key && l.priceOverride == null && l.discount == null);
    if (existing != null) {
      existing.qty++;
      lines.refresh();
    } else {
      lines.add(PosCartLine(key: key, product: product, optionIds: optionIds));
    }
    _changed();
  }

  int _weighings = 0;

  /// The cashier weighed it again: the label's price no longer applies.
  void setWeight(PosCartLine line, double weight) {
    line.weight = weight;
    line.labelPrice = null;
    lines.refresh();
    _changed();
  }

  void setQty(PosCartLine line, int qty) {
    if (qty <= 0) {
      lines.remove(line);
    } else {
      line.qty = qty;
      lines.refresh();
    }
    _changed();
  }

  void updateLine(PosCartLine line,
      {PosDiscount? discount,
      bool clearDiscount = false,
      double? priceOverride,
      bool clearOverride = false,
      String? reason,
      String? notes}) {
    if (clearDiscount) line.discount = null;
    if (discount != null) line.discount = discount;
    if (clearOverride) {
      line.priceOverride = null;
      line.overrideReason = null;
    }
    if (priceOverride != null) {
      line.priceOverride = priceOverride;
      line.overrideReason = reason;
    }
    if (notes != null) line.notes = notes;
    lines.refresh();
    _changed();
  }

  void setOrderDiscount(PosDiscount? discount) {
    orderDiscount.value = discount;
    _changed();
  }

  void setCustomer(PosCustomer? found) {
    customer.value = found;
    _changed();
  }

  void clear() {
    lines.clear();
    orderDiscount.value = null;
    customer.value = null;
    quote.value = null;
    quoteError.value = null;
    tab.value = null;
    _clientRef = const Uuid().v4();
  }

  /// Lines rebuilt from a parked cart (only products still in the catalogue).
  void restore(List<Map<String, dynamic>> saved) {
    clear();
    for (final raw in saved) {
      final product = session.catalog.value
          .byId((raw['product_id'] as num?)?.toInt() ?? -1);
      if (product == null) continue;
      final options = ((raw['option_ids'] as List?) ?? const [])
          .map((e) => (e as num).toInt())
          .toList();
      lines.add(PosCartLine(
        key: product.soldByWeight
            ? '${product.id}:w${++_weighings}'
            : '${product.id}:${(List<int>.of(options)..sort()).join(',')}',
        product: product,
        optionIds: options,
        qty: (raw['qty'] as num?)?.toInt() ?? 1,
        notes: raw['notes'] as String?,
        weight: (raw['weight'] as num?)?.toDouble(),
        labelPrice: (raw['label_price'] as num?)?.toDouble(),
        sent: (raw['sent'] as num?)?.toInt() ?? 0,
      ));
    }
    _changed();
  }

  // ── Quote ──────────────────────────────────────────────────────────

  void _changed() {
    session.touch();
    _debounce?.cancel();
    if (lines.isEmpty) {
      quote.value = null;
      quoteError.value = null;
      return;
    }
    _debounce = Timer(const Duration(milliseconds: 300), requote);
  }

  Future<void> requote() async {
    if (lines.isEmpty) return;
    final seq = ++_quoteSeq;
    if (session.sellsOffline) return _priceOffline();
    quoting.value = true;
    try {
      final result = await session.repo.quote(
        lines: lines,
        discount: orderDiscount.value,
        tenders: const [PosTender.cash()],
        customerToken: customer.value?.token,
      );
      if (seq != _quoteSeq) return; // a newer change is already on its way
      quote.value = result;
      quoteError.value = null;
    } catch (e) {
      if (seq != _quoteSeq) return;
      if (session.handleLocked(e)) return;
      if (isNetworkError(e)) {
        session.markOffline();
        return _priceOffline();
      }
      quoteError.value = friendlyError(e);
    } finally {
      if (seq == _quoteSeq) quoting.value = false;
    }
  }

  void _priceOffline() {
    quoting.value = false;
    try {
      quote.value = session.priceOffline(lines, discount: orderDiscount.value);
      quoteError.value = null;
    } on PosOfflineBlocked catch (e) {
      quote.value = null;
      quoteError.value = e.message;
    }
  }

  /// The quote matches the cart on screen (no change waiting to be priced).
  bool get quoteFresh =>
      quote.value != null && !quoting.value && !(_debounce?.isActive ?? false);

  /// Totals for split tenders: cash rounding applies to the cash part only.
  Future<PosQuote> quoteFor(List<PosTender> tenders) async {
    if (!session.sellsOffline) {
      try {
        return await session.repo.quote(
          lines: lines,
          discount: orderDiscount.value,
          tenders: tenders,
          customerToken: customer.value?.token,
        );
      } catch (e) {
        if (!isNetworkError(e)) rethrow;
        session.markOffline();
      }
    }
    return session.priceOffline(lines,
        discount: orderDiscount.value, tenders: tenders);
  }

  // ── Checkout ───────────────────────────────────────────────────────

  Future<PosSale> charge(List<PosTender> tenders,
      {String? approverToken}) async {
    final till = session.register.value!;
    charging.value = true;
    try {
      if (!session.sellsOffline) {
        try {
          final sale = await session.repo.completeSale(
            clientRef: _clientRef,
            registerId: till.id,
            lines: lines,
            tenders: tenders,
            discount: orderDiscount.value,
            customerToken: customer.value?.token,
            approverToken: approverToken,
            tabId: tab.value?.id,
          );
          final kitchen = _unsentForKitchen();
          final table = tab.value?.table;
          clear();
          unawaited(_printQuietly(kitchen,
              table: table, reference: sale.receiptNumber));
          // Stock moved: the next catalogue check picks it up.
          unawaited(session.refreshCatalog());
          return sale;
        } catch (e) {
          if (!isNetworkError(e)) rethrow;
          session.markOffline();
        }
      }

      if (tab.value != null) throw PosOfflineBlocked(l10n.posTabsNeedInternet);
      _assertOfflineSellable(tenders);
      final kitchen = _unsentForKitchen();
      final sale = await session.saveOfflineSale(
        clientRef: _clientRef,
        lines: lines,
        discount: orderDiscount.value,
        tenders: tenders,
      );
      clear();
      unawaited(_printQuietly(kitchen, reference: sale.receiptNumber));
      return sale;
    } finally {
      charging.value = false;
    }
  }

  // ── Dine-in tables and the kitchen (docs/POS_PLAN.md §20) ───────────

  List<Map<String, dynamic>> get _tabLines =>
      lines.map((l) => {...l.toJson(), 'sent': l.sent}).toList();

  /// Seats a table: what's in the cart becomes its first order.
  Future<void> openTable(String table, {int? guests}) async {
    if (session.sellsOffline) throw PosOfflineBlocked(l10n.posTabsNeedInternet);
    tabBusy.value = true;
    try {
      tab.value = await session.repo.openTab(
        registerId: session.register.value?.id,
        table: table,
        guests: guests,
        lines: _tabLines,
      );
    } finally {
      tabBusy.value = false;
    }
  }

  /// Picks up a table's tab to add to it, send it or take payment.
  void loadTab(PosTab open) {
    restore(open.lines);
    tab.value = open;
  }

  /// Saves the table's order. If another till saved first, its version is
  /// loaded instead and the error says so.
  Future<void> saveTab() async {
    final open = tab.value;
    if (open == null) return;
    tabBusy.value = true;
    try {
      tab.value = await session.repo
          .saveTab(open.id, version: open.version, lines: _tabLines);
    } on ApiException catch (e) {
      final current = e.data['data'];
      if (e.statusCode == 409 && current is Map) {
        loadTab(PosTab.fromJson(Map<String, dynamic>.from(current)));
      }
      rethrow;
    } finally {
      tabBusy.value = false;
    }
  }

  /// Sends what the kitchen doesn't have yet; returns how many lines went.
  Future<int> sendToKitchen() async {
    final fresh = _unsentForKitchen();
    if (fresh.isEmpty) return 0;
    final addition = lines.any((l) => l.sent > 0);
    await printKitchen(fresh, table: tab.value?.table, addition: addition);
    for (final line in lines) {
      line.sent = line.qty;
    }
    lines.refresh();
    await saveTab();
    return fresh.length;
  }

  /// Leaves the table without a sale (a manager approves once the kitchen
  /// has cooked for it).
  Future<void> closeTab({String? approverToken}) async {
    final open = tab.value;
    if (open == null) return;
    await session.repo.closeTab(open.id, approverToken: approverToken);
    clear();
  }

  List<({PosCartLine line, int qty})> _unsentForKitchen() => [
        for (final line in lines)
          if (line.unsent > 0) (line: line, qty: line.unsent)
      ];

  /// One ticket per kitchen station with its categories' lines: sent to the
  /// kitchen display (docs/VENDOR_PANEL_PLAN.md §6) and printed on the
  /// station's printer (a `screen` station only shows on the display).
  /// Throws a StateError naming the printers that couldn't be reached.
  Future<void> printKitchen(List<({PosCartLine line, int qty})> items,
      {String? table, String? reference, bool addition = false}) async {
    final stations = session.register.value?.kitchenPrinters ?? const [];
    List<PosKitchenItem> itemsFor(List<({PosCartLine line, int qty})> mine) => [
          for (final i in mine)
            PosKitchenItem(
              qty: i.qty,
              title: i.line.product.title,
              options: i.line.optionNames,
              notes: i.line.notes,
              weight: i.line.weight,
            )
        ];
    Map<String, dynamic> ticket(String? station, List<PosKitchenItem> items) =>
        {
          'station': station,
          if (table != null) 'table': table,
          if (reference != null) 'reference': reference,
          'staff': session.staff.value?.name,
          'addition': addition,
          'items': [
            for (final i in items)
              {
                'qty': i.qty,
                'title': i.title,
                if (i.weight != null) 'weight': i.weight,
                'options': i.options,
                if (i.notes != null && i.notes!.isNotEmpty) 'notes': i.notes,
              }
          ],
        };

    final tickets = <Map<String, dynamic>>[];
    final failed = <String>[];
    if (stations.isEmpty) {
      tickets.add(ticket(null, itemsFor(items)));
    }
    for (final station in stations) {
      final mine = items.where((i) => station.takes(i.line.product)).toList();
      if (mine.isEmpty) continue;
      final lines = itemsFor(mine);
      tickets.add(ticket(station.name, lines));
      if (station.printer.type == 'screen') continue;
      try {
        await const ReceiptPrinter().printKitchen(
          station.printer,
          station: station.name,
          table: table,
          reference: reference,
          staff: session.staff.value?.name,
          addition: addition,
          items: lines,
        );
      } catch (_) {
        failed.add(station.name);
      }
    }
    if (tickets.isNotEmpty && !session.sellsOffline) {
      unawaited(session.repo
          .postKitchenTickets(
              registerId: session.register.value?.id, tickets: tickets)
          .then((_) {}, onError: (_) {}));
    }
    if (failed.isNotEmpty) {
      throw StateError(l10n.posKitchenUnreachable(failed.join(', ')));
    }
  }

  /// After a sale: the kitchen gets what it hasn't seen. Never holds up
  /// the counter; a printer that's off just says so.
  Future<void> _printQuietly(List<({PosCartLine line, int qty})> items,
      {String? table, String? reference}) async {
    if (items.isEmpty || !(session.boot.value?.dineIn ?? false)) return;
    try {
      await printKitchen(items, table: table, reference: reference);
    } on StateError catch (e) {
      RapidToast.error(e.message);
    }
  }

  /// Offline the till can't reach a customer's wallet or a manager's
  /// approval: only what the cashier may do alone, in cash or by card.
  void _assertOfflineSellable(List<PosTender> tenders) {
    if (tenders.any((t) => t.method == 'wallet')) {
      throw PosOfflineBlocked(l10n.posOfflineNoWallet);
    }
    final cashier = session.staff.value;
    if (cashier == null || cashier.isManager) return;

    final overrides = lines.any((l) => l.priceOverride != null);
    if (overrides && !cashier.can('price_override')) {
      throw PosOfflineBlocked(l10n.posOfflineNeedsManager);
    }
    final q = session.priceOffline(lines,
        discount: orderDiscount.value, tenders: tenders);
    final manual = q.manualDiscount +
        q.lines.fold<double>(0, (s, l) => s + l.manualDiscount);
    if (manual <= 0) return;
    final gross =
        q.lines.fold<double>(0, (s, l) => s + l.lineTotal + l.manualDiscount);
    final percent = gross > 0 ? manual / gross * 100 : 100;
    if (percent > cashier.maxDiscountPercent + 0.001) {
      throw PosOfflineBlocked(l10n.posOfflineNeedsManager);
    }
  }

  Future<void> hold(String? label) async {
    if (session.sellsOffline) throw PosOfflineBlocked(l10n.common2Offline);
    await session.repo.holdCart(session.register.value!.id, label, lines);
    clear();
  }
}
