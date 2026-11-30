/// The till's view of the API (docs/POS_PLAN.md §11). Plain value types,
/// parsed leniently: a missing field never crashes the counter.
library;

import '../../../core/network/media_url.dart';

double _d(Object? v) => v is num ? v.toDouble() : double.tryParse('$v') ?? 0;
int _i(Object? v) => v is num ? v.toInt() : int.tryParse('$v') ?? 0;
int? _iOrNull(Object? v) =>
    v == null ? null : (v is num ? v.toInt() : int.tryParse('$v'));
String? _s(Object? v) => v == null ? null : '$v';
List<Map<String, dynamic>> _list(Object? v) => v is List
    ? v.whereType<Map>().map((e) => Map<String, dynamic>.from(e)).toList()
    : const [];

/// The server sends storage paths (`/storage/...`); images need the host.
String? _media(Object? v) => mediaUrl(_s(v));

Map<String, dynamic> _map(Object? v) =>
    v is Map ? Map<String, dynamic>.from(v) : const {};

class PosStaffMember {
  const PosStaffMember({
    required this.id,
    required this.name,
    required this.role,
    required this.permissions,
    required this.maxDiscountPercent,
    this.locked = false,
  });

  factory PosStaffMember.fromJson(Map<String, dynamic> j) => PosStaffMember(
        id: _i(j['id']),
        name: _s(j['name']) ?? '',
        role: _s(j['role']) ?? 'cashier',
        permissions:
            (j['permissions'] as List?)?.map((e) => '$e').toSet() ?? {},
        maxDiscountPercent: _d(j['max_discount_percent']),
        locked: j['locked'] == true,
      );

  final int id;
  final String name;
  final String role;
  final Set<String> permissions;
  final double maxDiscountPercent;
  final bool locked;

  bool get isManager => role == 'manager';
  bool can(String permission) => isManager || permissions.contains(permission);

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'role': role,
        'permissions': permissions.toList(),
        'max_discount_percent': maxDiscountPercent,
      };
}

class PosPrinterConfig {
  const PosPrinterConfig(
      {required this.type, this.address, this.name, this.paperMm = 58});

  factory PosPrinterConfig.fromJson(Map<String, dynamic> j) => PosPrinterConfig(
        type: _s(j['type']) ?? 'bluetooth',
        address: _s(j['address']),
        name: _s(j['name']),
        paperMm: _iOrNull(j['paper_mm']) ?? 58,
      );

  final String type;
  final String? address;
  final String? name;
  final int paperMm;

  Map<String, dynamic> toJson() => {
        'type': type,
        if (address != null) 'address': address,
        if (name != null) 'name': name,
        'paper_mm': paperMm,
      };
}

class PosOpenShift {
  const PosOpenShift(
      {required this.id, this.openedAt, this.openedBy, this.openingFloat = 0});

  factory PosOpenShift.fromJson(Map<String, dynamic> j) => PosOpenShift(
        id: _i(j['id']),
        openedAt: DateTime.tryParse('${j['opened_at']}'),
        openedBy: _s(j['opened_by']),
        openingFloat: _d(j['opening_float']),
      );

  final int id;
  final DateTime? openedAt;
  final String? openedBy;
  final double openingFloat;
}

class PosRegisterInfo {
  const PosRegisterInfo({
    required this.id,
    required this.name,
    required this.receiptPrefix,
    this.deviceId,
    this.printer,
    this.openShift,
    this.kitchenPrinters = const [],
  });

  factory PosRegisterInfo.fromJson(Map<String, dynamic> j) => PosRegisterInfo(
        id: _i(j['id']),
        name: _s(j['name']) ?? '',
        receiptPrefix: _s(j['receipt_prefix']) ?? '',
        deviceId: _s(j['device_id']),
        printer: j['printer'] is Map
            ? PosPrinterConfig.fromJson(_map(j['printer']))
            : null,
        openShift: j['open_shift'] is Map
            ? PosOpenShift.fromJson(_map(j['open_shift']))
            : null,
        kitchenPrinters: _list(j['kitchen_printers'])
            .map(PosKitchenStation.fromJson)
            .toList(),
      );

  final int id;
  final String name;
  final String receiptPrefix;
  final String? deviceId;
  final PosPrinterConfig? printer;
  final PosOpenShift? openShift;

  /// Kitchen ticket printers (docs/POS_PLAN.md §20).
  final List<PosKitchenStation> kitchenPrinters;
}

/// A kitchen printer and the categories it cooks (none = everything).
class PosKitchenStation {
  const PosKitchenStation(
      {required this.name, required this.printer, this.categoryIds = const []});

  factory PosKitchenStation.fromJson(Map<String, dynamic> j) =>
      PosKitchenStation(
        name: _s(j['name']) ?? '',
        printer: PosPrinterConfig.fromJson(_map(j['printer'])),
        categoryIds: (j['category_ids'] as List?)?.map(_i).toList() ?? const [],
      );

  final String name;
  final PosPrinterConfig printer;
  final List<int> categoryIds;

  bool takes(PosProduct product) =>
      categoryIds.isEmpty || categoryIds.contains(product.categoryId);

  Map<String, dynamic> toJson() => {
        'name': name,
        'printer': printer.toJson(),
        'category_ids': categoryIds,
      };
}

/// A dine-in table's open tab (docs/POS_PLAN.md §20). [lines] are cart
/// lines as saved, each with `sent`: how much the kitchen already has.
class PosTab {
  const PosTab({
    required this.id,
    required this.table,
    required this.lines,
    required this.version,
    this.guests,
    this.staff,
    this.openedAt,
  });

  factory PosTab.fromJson(Map<String, dynamic> j) => PosTab(
        id: _i(j['id']),
        table: _s(j['table']) ?? '',
        guests: _iOrNull(j['guests']),
        lines: _list(j['lines']),
        version: _i(j['version']),
        staff: _s(j['staff']),
        openedAt: DateTime.tryParse('${j['opened_at']}')?.toLocal(),
      );

  final int id;
  final String table;
  final int? guests;
  final List<Map<String, dynamic>> lines;
  final int version;
  final String? staff;
  final DateTime? openedAt;

  int get itemCount =>
      lines.fold(0, (sum, l) => sum + ((l['qty'] as num?)?.toInt() ?? 0));
}

class PosBootstrap {
  const PosBootstrap({
    required this.storeName,
    required this.storeAddress,
    required this.taxNumber,
    required this.receiptFooter,
    required this.requireCustomer,
    required this.cashStep,
    required this.needsSetup,
    required this.staff,
    required this.registers,
    required this.refundDays,
    required this.pricesIncludeTax,
    this.scaleBarcodes = 'off',
    this.dineIn = false,
    this.raw = const {},
  });

  factory PosBootstrap.fromJson(Map<String, dynamic> j) {
    final store = _map(j['store']);
    final currency = _map(j['currency']);
    final tax = _map(j['tax']);
    return PosBootstrap(
      storeName: _s(store['name']) ?? '',
      storeAddress: _s(store['address']),
      taxNumber: _s(store['tax_registration_number']),
      receiptFooter: _s(store['receipt_footer']),
      requireCustomer: store['require_customer'] == true,
      cashStep:
          currency['cash_step'] == null ? null : _d(currency['cash_step']),
      needsSetup: j['needs_setup'] == true,
      staff: _list(j['staff']).map(PosStaffMember.fromJson).toList(),
      registers: _list(j['registers']).map(PosRegisterInfo.fromJson).toList(),
      refundDays: _i(j['refund_days']),
      pricesIncludeTax: tax['enabled'] == true && tax['inclusive'] == true,
      scaleBarcodes: _s(store['scale_barcodes']) ?? 'off',
      dineIn: store['dine_in'] == true,
      raw: j,
    );
  }

  final String storeName;
  final String? storeAddress;
  final String? taxNumber;
  final String? receiptFooter;
  final bool requireCustomer;
  final double? cashStep;
  final bool needsSetup;
  final List<PosStaffMember> staff;
  final List<PosRegisterInfo> registers;
  final int refundDays;
  final bool pricesIncludeTax;

  /// What a scale label's last five digits are: off, weight (grams) or
  /// price (in the currency's smallest unit).
  final String scaleBarcodes;

  /// A restaurant: tables, tabs and kitchen tickets.
  final bool dineIn;

  /// As downloaded, for the device's offline copy.
  final Map<String, dynamic> raw;
}

class PosOption {
  const PosOption(
      {required this.id,
      required this.name,
      required this.priceDelta,
      this.barcode,
      this.available = true});

  factory PosOption.fromJson(Map<String, dynamic> j) => PosOption(
        id: _i(j['id']),
        name: _s(j['name']) ?? '',
        priceDelta: _d(j['price_delta']),
        barcode: _s(j['barcode']),
        available: j['is_available'] != false,
      );

  final int id;
  final String name;
  final double priceDelta;
  final String? barcode;
  final bool available;
}

class PosOptionGroup {
  const PosOptionGroup({
    required this.id,
    required this.name,
    required this.required,
    required this.minSelect,
    required this.maxSelect,
    required this.options,
  });

  factory PosOptionGroup.fromJson(Map<String, dynamic> j) {
    final multi = j['selection_type'] == 'multiple';
    return PosOptionGroup(
      id: _i(j['id']),
      name: _s(j['name']) ?? '',
      required: j['is_required'] == true || _i(j['min_select']) > 0,
      minSelect: _i(j['min_select']),
      maxSelect: _iOrNull(j['max_select']) ?? (multi ? 99 : 1),
      options: _list(j['options']).map(PosOption.fromJson).toList(),
    );
  }

  final int id;
  final String name;
  final bool required;
  final int minSelect;
  final int maxSelect;
  final List<PosOption> options;

  bool get single => maxSelect <= 1;
}

class PosProduct {
  const PosProduct({
    required this.id,
    required this.title,
    required this.price,
    required this.categoryId,
    required this.optionGroups,
    this.imageUrl,
    this.barcode,
    this.sku,
    this.stockQty,
    this.outOfStock = false,
    this.soldByWeight = false,
    this.scaleCode,
  });

  factory PosProduct.fromJson(Map<String, dynamic> j) => PosProduct(
        id: _i(j['id']),
        title: _s(j['title']) ?? '',
        price: _d(j['price']),
        imageUrl: _media(j['image_url']),
        barcode: _s(j['barcode']),
        sku: _s(j['sku']),
        categoryId: _iOrNull(j['category_id']),
        stockQty: _iOrNull(j['stock_qty']),
        outOfStock: j['out_of_stock'] == true,
        soldByWeight: j['sold_by_weight'] == true,
        scaleCode: _s(j['scale_code']),
        optionGroups:
            _list(j['option_groups']).map(PosOptionGroup.fromJson).toList(),
      );

  final int id;
  final String title;
  final double price;
  final String? imageUrl;
  final String? barcode;
  final String? sku;
  final int? categoryId;
  final int? stockQty;
  final bool outOfStock;
  final List<PosOptionGroup> optionGroups;

  /// [price] is per kilogram; each weighing is its own line.
  final bool soldByWeight;

  /// The PLU a scale prints in its label barcode (5 digits).
  final String? scaleCode;

  bool get hasOptions => optionGroups.isNotEmpty;

  /// Search across the name and both codes, case-insensitively.
  bool matches(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return true;
    return title.toLowerCase().contains(q) ||
        (barcode?.contains(q) ?? false) ||
        (sku?.toLowerCase().contains(q) ?? false);
  }
}

class PosCategory {
  const PosCategory(this.id, this.name);
  final int id;
  final String name;
}

class PosCatalog {
  const PosCatalog(
      {required this.categories,
      required this.products,
      this.etag,
      this.raw = const {}});

  factory PosCatalog.fromJson(Map<String, dynamic> j, {String? etag}) {
    final data = _map(j['data']);
    return PosCatalog(
      categories: _list(data['categories'])
          .map((c) => PosCategory(_i(c['id']), _s(c['name']) ?? ''))
          .toList(),
      products: _list(data['products']).map(PosProduct.fromJson).toList(),
      etag: etag,
      raw: {'data': data},
    );
  }

  static const empty = PosCatalog(categories: [], products: []);

  final List<PosCategory> categories;
  final List<PosProduct> products;
  final String? etag;

  /// As downloaded, for the device's offline copy.
  final Map<String, dynamic> raw;

  PosProduct? byId(int id) {
    for (final p in products) {
      if (p.id == id) return p;
    }
    return null;
  }
}

/// A cashier's discount: a percentage or an amount.
class PosDiscount {
  const PosDiscount({required this.percent, required this.value, this.reason});

  final bool percent;
  final double value;
  final String? reason;

  Map<String, dynamic> toJson() => {
        'type': percent ? 'percent' : 'amount',
        'value': value,
        if (reason != null && reason!.isNotEmpty) 'reason': reason,
      };
}

/// One line of the till's cart, as the cashier built it.
class PosCartLine {
  PosCartLine({
    required this.key,
    required this.product,
    required this.optionIds,
    this.qty = 1,
    this.notes,
    this.discount,
    this.priceOverride,
    this.overrideReason,
    this.weight,
    this.labelPrice,
    this.sent = 0,
  });

  final String key;
  final PosProduct product;
  final List<int> optionIds;
  int qty;

  /// Kilograms, for a product sold by weight (qty stays 1).
  double? weight;

  /// The price a scale printed on the label, when it did: what the
  /// customer pays for this line.
  double? labelPrice;

  /// On a dine-in tab: how many of [qty] the kitchen already has.
  int sent;

  int get unsent => qty > sent ? qty - sent : 0;
  String? notes;
  PosDiscount? discount;
  double? priceOverride;
  String? overrideReason;

  /// What the till shows before the server's quote lands.
  double get estimate {
    final options = product.optionGroups
        .expand((g) => g.options)
        .where((o) => optionIds.contains(o.id))
        .fold<double>(0, (sum, o) => sum + o.priceDelta);
    if (weight != null) {
      return labelPrice ??
          ((priceOverride ?? product.price) + options) * weight!;
    }
    return ((priceOverride ?? product.price) + options) * qty;
  }

  List<String> get optionNames => product.optionGroups
      .expand((g) => g.options)
      .where((o) => optionIds.contains(o.id))
      .map((o) => o.name)
      .toList();

  Map<String, dynamic> toJson() => {
        'product_id': product.id,
        'qty': qty,
        if (optionIds.isNotEmpty) 'option_ids': optionIds,
        if (notes != null && notes!.isNotEmpty) 'notes': notes,
        if (discount != null) 'discount': discount!.toJson(),
        if (priceOverride != null) 'unit_price_override': priceOverride,
        if (overrideReason != null) 'override_reason': overrideReason,
        if (weight != null) 'weight': weight,
        if (labelPrice != null) 'label_price': labelPrice,
      };
}

class PosQuoteLine {
  const PosQuoteLine({required this.lineTotal, required this.manualDiscount});
  final double lineTotal;
  final double manualDiscount;
}

class PosQuote {
  const PosQuote({
    required this.lines,
    required this.subtotal,
    required this.discount,
    required this.manualDiscount,
    required this.promotions,
    required this.taxTotal,
    required this.taxAdded,
    required this.pricesIncludeTax,
    required this.cashRounding,
    required this.total,
    required this.cashDue,
  });

  factory PosQuote.fromJson(Map<String, dynamic> j) => PosQuote(
        lines: _list(j['items'])
            .map((i) => PosQuoteLine(
                lineTotal: _d(i['line_total']),
                manualDiscount: _d(i['manual_discount'])))
            .toList(),
        subtotal: _d(j['subtotal']),
        discount: _d(j['discount']),
        manualDiscount: _d(j['manual_discount']),
        promotions: _list(j['promotions'])
            .map((p) => (name: _s(p['name']) ?? '', amount: _d(p['amount'])))
            .toList(),
        taxTotal: _d(j['tax_total']),
        taxAdded: _d(j['tax_added']),
        pricesIncludeTax: j['prices_include_tax'] == true,
        cashRounding: _d(j['cash_rounding']),
        total: _d(j['total']),
        cashDue: _d(j['cash_due']),
      );

  final List<PosQuoteLine> lines;
  final double subtotal;
  final double discount;
  final double manualDiscount;
  final List<({String name, double amount})> promotions;
  final double taxTotal;
  final double taxAdded;
  final bool pricesIncludeTax;
  final double cashRounding;
  final double total;
  final double cashDue;
}

/// The customer attached to a sale: found by phone, or by the pass they
/// showed (which also lets the till take from their wallet).
class PosCustomer {
  const PosCustomer(
      {required this.name,
      required this.token,
      this.pass,
      this.walletAvailable = 0});

  final String name;
  final String token;

  /// The Taste Track pass they showed; null when found by phone.
  final String? pass;

  /// What the till may take from their wallet (pass only).
  final double walletAvailable;

  bool get canPayFromWallet => pass != null && walletAvailable > 0;
}

/// A tender as the till sends it.
class PosTender {
  const PosTender.cash({this.tendered})
      : method = 'cash',
        amount = null,
        reference = null,
        pass = null;
  const PosTender.card({required double this.amount, this.reference})
      : method = 'card_terminal',
        tendered = null,
        pass = null;
  const PosTender.wallet(
      {required double this.amount, required String this.pass})
      : method = 'wallet',
        tendered = null,
        reference = null;

  final String method;
  final double? amount;
  final double? tendered;
  final String? reference;
  final String? pass;

  bool get isCash => method == 'cash';

  Map<String, dynamic> toJson() => {
        'method': method,
        if (amount != null) 'amount': amount,
        if (tendered != null) 'tendered': tendered,
        if (reference != null && reference!.isNotEmpty) 'reference': reference,
        if (pass != null) 'pass': pass,
      };
}

class PosSaleItem {
  const PosSaleItem({
    required this.id,
    required this.title,
    required this.qty,
    required this.refundedQty,
    required this.unitPrice,
    required this.lineTotal,
    required this.manualDiscount,
    required this.options,
    required this.priceOverridden,
    this.weight,
  });

  factory PosSaleItem.fromJson(Map<String, dynamic> j) => PosSaleItem(
        id: _i(j['id']),
        title: _s(j['title']) ?? '',
        qty: _i(j['qty']),
        refundedQty: _i(j['refunded_qty']),
        unitPrice: _d(j['unit_price']),
        lineTotal: _d(j['line_total']),
        manualDiscount: _d(j['manual_discount']),
        options: _list(j['options']).map((o) => _s(o['name']) ?? '').toList(),
        priceOverridden: j['price_overridden'] == true,
        weight: j['weight'] == null ? null : _d(j['weight']),
      );

  final int id;
  final String title;
  final int qty;
  final int refundedQty;
  final double unitPrice;
  final double lineTotal;
  final double manualDiscount;
  final List<String> options;
  final bool priceOverridden;

  /// Kilograms, for a weighed line.
  final double? weight;

  int get returnable => qty - refundedQty;
}

class PosSalePayment {
  const PosSalePayment(
      {required this.method,
      required this.label,
      required this.amount,
      this.tendered,
      this.change,
      this.reference});

  factory PosSalePayment.fromJson(Map<String, dynamic> j) => PosSalePayment(
        method: _s(j['method']) ?? '',
        label: _s(j['label']) ?? '',
        amount: _d(j['amount']),
        tendered: j['tendered'] == null ? null : _d(j['tendered']),
        change: j['change_given'] == null ? null : _d(j['change_given']),
        reference: _s(j['reference']),
      );

  final String method;
  final String label;
  final double amount;
  final double? tendered;
  final double? change;
  final String? reference;
}

class PosSale {
  const PosSale({
    required this.id,
    required this.number,
    required this.receiptNumber,
    required this.placedAt,
    required this.staff,
    required this.register,
    required this.customer,
    required this.items,
    required this.subtotal,
    required this.discount,
    required this.taxTotal,
    required this.pricesIncludeTax,
    required this.cashRounding,
    required this.total,
    required this.refundedTotal,
    required this.paymentStatus,
    required this.payments,
    required this.refundCount,
    required this.receiptUrl,
    this.offline = false,
    this.offlineNotes = const [],
    this.pendingSync = false,
    this.table,
  });

  factory PosSale.fromJson(Map<String, dynamic> j) => PosSale(
        id: _i(j['id']),
        number: _s(j['number']) ?? '',
        receiptNumber: _s(j['receipt_number']) ?? _s(j['number']) ?? '',
        placedAt: DateTime.tryParse('${j['placed_at']}')?.toLocal(),
        staff: _s(j['staff']),
        register: _s(j['register']),
        customer: _s(j['customer']),
        items: _list(j['items']).map(PosSaleItem.fromJson).toList(),
        subtotal: _d(j['subtotal']),
        discount: _d(j['discount']),
        taxTotal: _d(j['tax_total']),
        pricesIncludeTax: j['prices_include_tax'] == true,
        cashRounding: _d(j['cash_rounding']),
        total: _d(j['total']),
        refundedTotal: _d(j['refunded_total']),
        paymentStatus: _s(j['payment_status']) ?? 'paid',
        payments: _list(j['payments']).map(PosSalePayment.fromJson).toList(),
        refundCount: _list(j['refunds']).length,
        receiptUrl: _s(j['receipt_url']),
        offline: j['offline'] == true,
        offlineNotes:
            (j['offline_notes'] as List?)?.map((e) => '$e').toList() ??
                const [],
        pendingSync: j['pending_sync'] == true,
        table: _s(j['table']),
      );

  final int id;
  final String number;
  final String receiptNumber;
  final DateTime? placedAt;
  final String? staff;
  final String? register;
  final String? customer;
  final List<PosSaleItem> items;
  final double subtotal;
  final double discount;
  final double taxTotal;
  final bool pricesIncludeTax;
  final double cashRounding;
  final double total;
  final double refundedTotal;
  final String paymentStatus;
  final List<PosSalePayment> payments;
  final int refundCount;
  final String? receiptUrl;

  /// Rung up with no internet (docs/POS_PLAN.md §9).
  final bool offline;

  /// What the owner should check on an offline sale, from the server.
  final List<String> offlineNotes;

  /// Still in this till's queue: no refunds or link until it syncs.
  final bool pendingSync;

  /// The dine-in table it was paid for.
  final String? table;

  double get change => payments.fold(0, (sum, p) => sum + (p.change ?? 0));
  bool get fullyRefunded => paymentStatus == 'refunded';
  bool get anyReturnable => items.any((i) => i.returnable > 0);
}

class PosShiftReport {
  const PosShiftReport({
    required this.shiftId,
    required this.register,
    required this.openedAt,
    required this.closedAt,
    required this.openedBy,
    required this.closedBy,
    required this.salesCount,
    required this.grossSales,
    required this.discounts,
    required this.tax,
    required this.refundCount,
    required this.refundAmount,
    required this.byTender,
    required this.byStaff,
    required this.openingFloat,
    required this.cashSales,
    required this.movements,
    required this.expected,
    required this.counted,
    required this.variance,
  });

  factory PosShiftReport.fromJson(Map<String, dynamic> j) {
    final cash = _map(j['cash']);
    final refunds = _map(j['refunds']);
    return PosShiftReport(
      shiftId: _i(j['shift_id']),
      register: _s(j['register']),
      openedAt: DateTime.tryParse('${j['opened_at']}')?.toLocal(),
      closedAt: DateTime.tryParse('${j['closed_at']}')?.toLocal(),
      openedBy: _s(j['opened_by']),
      closedBy: _s(j['closed_by']),
      salesCount: _i(j['sales_count']),
      grossSales: _d(j['gross_sales']),
      discounts: _d(j['discounts']),
      tax: _d(j['tax']),
      refundCount: _i(refunds['count']),
      refundAmount: _d(refunds['amount']),
      byTender: _list(j['by_tender'])
          .map((t) => (
                label: _s(t['label']) ?? '',
                count: _i(t['count']),
                amount: _d(t['amount'])
              ))
          .toList(),
      byStaff: _list(j['by_staff'])
          .map((s) => (
                name: _s(s['name']) ?? '—',
                count: _i(s['sales']),
                amount: _d(s['amount'])
              ))
          .toList(),
      openingFloat: _d(cash['opening_float']),
      cashSales: _d(cash['cash_sales']),
      movements: _map(cash['movements']).map((k, v) => MapEntry(k, _d(v))),
      expected: _d(cash['expected']),
      counted: cash['counted'] == null ? null : _d(cash['counted']),
      variance: cash['variance'] == null ? null : _d(cash['variance']),
    );
  }

  final int shiftId;
  final String? register;
  final DateTime? openedAt;
  final DateTime? closedAt;
  final String? openedBy;
  final String? closedBy;
  final int salesCount;
  final double grossSales;
  final double discounts;
  final double tax;
  final int refundCount;
  final double refundAmount;
  final List<({String label, int count, double amount})> byTender;
  final List<({String name, int count, double amount})> byStaff;
  final double openingFloat;
  final double cashSales;
  final Map<String, double> movements;
  final double expected;
  final double? counted;
  final double? variance;

  bool get isClosed => closedAt != null;
}

class PosHeldCart {
  const PosHeldCart(
      {required this.id,
      required this.label,
      required this.lines,
      this.staff,
      this.heldAt});

  factory PosHeldCart.fromJson(Map<String, dynamic> j) => PosHeldCart(
        id: _i(j['id']),
        label: _s(j['label']),
        lines: _list(j['lines']),
        staff: _s(j['staff']),
        heldAt: DateTime.tryParse('${j['held_at']}')?.toLocal(),
      );

  final int id;
  final String? label;
  final List<Map<String, dynamic>> lines;
  final String? staff;
  final DateTime? heldAt;
}
