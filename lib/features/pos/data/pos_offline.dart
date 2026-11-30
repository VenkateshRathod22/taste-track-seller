/// Selling with no internet (docs/POS_PLAN.md §9): the price snapshot the
/// till sells from, the pricing maths ported from the server, and the sales
/// waiting to sync.
///
/// The maths mirrors `OrderPricingService` in in-store mode with no
/// promotions, `TaxCalculator` and `MoneyRounder`. Both sides are tested
/// against the same cases (`test/fixtures/pos/offline_pricing.json`, a copy of
/// the backend's), so they can't drift apart.
library;

import 'dart:math' as math;

import '../../../core/network/api_exception.dart';
import 'pos_models.dart';

double _d(Object? v) => v is num ? v.toDouble() : double.tryParse('$v') ?? 0;

/// The market's money rules, as the snapshot carries them.
class PosMoney {
  const PosMoney({
    required this.decimals,
    this.mode = halfUp,
    this.cashStep,
  });

  factory PosMoney.fromJson(Map<String, dynamic> j) => PosMoney(
        decimals: (j['decimals'] as num?)?.toInt() ?? 2,
        mode: '${j['mode'] ?? halfUp}',
        cashStep: j['cash_step'] == null ? null : _d(j['cash_step']),
      );

  static const halfUp = 'half_up';
  static const halfEven = 'half_even';
  static const down = 'down';
  static const up = 'up';

  final int decimals;
  final String mode;
  final double? cashStep;

  bool get hasCashStep => (cashStep ?? 0) > 0;
  double get step => math.pow(10, -decimals).toDouble();

  double round(num amount) => roundTo(amount.toDouble(), decimals, mode);

  /// Sum of amounts already on the grid, without float noise.
  double sum(Iterable<num> amounts) =>
      roundTo(amounts.fold<double>(0, (s, a) => s + a), decimals, halfUp);

  double sub(num a, num b) => roundTo(a - b.toDouble(), decimals, halfUp);

  bool equals(num a, num b) => (a - b).abs() < step / 2;

  /// A cash amount rounded to the market's cash step (5 PKR, 0.05 CHF).
  double roundCash(num amount) {
    final rounded = round(amount);
    if (!hasCashStep) return rounded;
    final steps = roundTo(rounded / cashStep!, 0, mode);
    return round(steps * cashStep!);
  }

  double cashAdjustment(num amount) => round(roundCash(amount) - round(amount));

  /// `MoneyRounder::roundTo`: normalised at 1e-6 of a unit first so binary
  /// noise never decides a tie; the mode applies to the magnitude.
  static double roundTo(double value, int decimals, [String mode = halfUp]) {
    final factor = math.pow(10, decimals).toDouble();
    final scaled = _phpRound(value * factor, 6);
    final negative = scaled < 0;
    final magnitude = scaled.abs();

    final double units;
    switch (mode) {
      case down:
        units = magnitude.floorToDouble();
      case up:
        units = magnitude.ceilToDouble();
      case halfEven:
        final floor = magnitude.floorToDouble();
        final diff = magnitude - floor;
        if ((diff - 0.5).abs() < 1e-9) {
          units = floor % 2 == 0 ? floor : floor + 1;
        } else {
          units = diff > 0.5 ? floor + 1 : floor;
        }
      default:
        units = magnitude.roundToDouble(); // half away from zero
    }

    final result = _phpRound((negative ? -units : units) / factor, decimals);
    return result == 0 ? 0.0 : result;
  }

  /// PHP's round(): half away from zero at [places].
  static double _phpRound(double value, int places) {
    final factor = math.pow(10, places).toDouble();
    return (value * factor).roundToDouble() / factor;
  }
}

class PosOfflineProduct {
  const PosOfflineProduct(this.price, this.taxRate, this.discountable);
  final double price;
  final double taxRate;
  final bool discountable;
}

/// The till's price list for offline selling, kept fresh while online.
class PosOfflinePack {
  const PosOfflinePack({
    required this.id,
    required this.version,
    required this.expiresAt,
    required this.money,
    required this.taxEnabled,
    required this.taxInclusive,
    required this.products,
    required this.options,
    required this.raw,
  });

  factory PosOfflinePack.fromJson(Map<String, dynamic> j) {
    final rules = j['rules'] is Map
        ? Map<String, dynamic>.from(j['rules'] as Map)
        : const <String, dynamic>{};
    final products = <int, PosOfflineProduct>{};
    if (j['products'] is Map) {
      (j['products'] as Map).forEach((key, value) {
        final id = int.tryParse('$key');
        if (id == null || value is! List || value.length < 2) return;
        products[id] = PosOfflineProduct(
            _d(value[0]), _d(value[1]), value.length < 3 || _d(value[2]) != 0);
      });
    }
    final options = <int, double>{};
    if (j['options'] is Map) {
      (j['options'] as Map).forEach((key, value) {
        final id = int.tryParse('$key');
        if (id != null) options[id] = _d(value);
      });
    }
    return PosOfflinePack(
      id: (j['id'] as num?)?.toInt() ?? 0,
      version: '${j['version'] ?? ''}',
      expiresAt: DateTime.tryParse('${j['expires_at']}') ?? DateTime(2000),
      money: PosMoney.fromJson(rules),
      taxEnabled: rules['tax_enabled'] == true,
      taxInclusive: rules['tax_inclusive'] == true,
      products: products,
      options: options,
      raw: j,
    );
  }

  final int id;
  final String version;
  final DateTime expiresAt;
  final PosMoney money;
  final bool taxEnabled;
  final bool taxInclusive;
  final Map<int, PosOfflineProduct> products;
  final Map<int, double> options;

  /// As downloaded, for the device's cache.
  final Map<String, dynamic> raw;

  bool get isFresh => expiresAt.isAfter(DateTime.now());
}

/// The cart can't be sold offline as it is; the message says why. An
/// [ApiException] so every error line at the till shows it as it is.
class PosOfflineBlocked extends ApiException {
  const PosOfflineBlocked(super.message) : super(code: 'pos_offline');
}

/// A line as the offline pricer sees it (the till's cart, or a test case).
class PosPricedLine {
  const PosPricedLine({
    required this.productId,
    required this.qty,
    this.optionIds = const [],
    this.discount,
    this.priceOverride,
    this.weight,
    this.labelPrice,
  });

  factory PosPricedLine.ofCart(PosCartLine line) => PosPricedLine(
        productId: line.product.id,
        qty: line.qty,
        optionIds: line.optionIds,
        discount: line.discount,
        priceOverride: line.priceOverride,
        weight: line.weight,
        labelPrice: line.labelPrice,
      );

  final int productId;
  final int qty;
  final List<int> optionIds;
  final PosDiscount? discount;
  final double? priceOverride;

  /// Kilograms (a product sold by weight) and the scale label's price.
  final double? weight;
  final double? labelPrice;
}

/// Prices a sale with no server, the way the server will when it syncs.
class PosOfflinePricer {
  const PosOfflinePricer(this.pack);
  final PosOfflinePack pack;

  PosMoney get _m => pack.money;

  /// Throws [PosOfflineBlocked] for a product the snapshot doesn't have
  /// (added after the till last went online).
  PosQuote price(
    List<PosPricedLine> lines, {
    PosDiscount? discount,
    List<PosTender> tenders = const [],
    String Function()? notInPriceList,
  }) {
    final m = _m;
    final totals = <double>[];
    final manuals = <double>[];
    final rows = <PosOfflineProduct>[];

    for (final line in lines) {
      final row = pack.products[line.productId];
      if (row == null) {
        throw PosOfflineBlocked(notInPriceList?.call() ?? 'not in price list');
      }
      rows.add(row);
      final unit = line.priceOverride != null
          ? m.round(math.max(0, line.priceOverride!))
          : m.round(row.price);
      final optionsTotal = math.max(
          -unit, m.sum(line.optionIds.map((id) => pack.options[id] ?? 0)));
      // Weighed: per kilogram, or the scale label's own price.
      final weight = line.weight == null
          ? null
          : (line.weight! * 1000).roundToDouble() / 1000;
      final gross = weight != null && line.labelPrice != null
          ? m.round(math.max(0, line.labelPrice!))
          : m.round((unit + optionsTotal) * (weight ?? math.max(1, line.qty)));
      final lineDiscount =
          line.discount != null ? _manualAmount(line.discount!, gross) : 0.0;
      totals.add(m.sub(gross, lineDiscount));
      manuals.add(lineDiscount);
    }

    final subtotal = m.sum(totals);
    final manual =
        discount != null ? _manualAmount(discount, m.sub(subtotal, 0)) : 0.0;
    final discountTotal = m.sum([0, manual]);

    var taxTotal = 0.0;
    if (pack.taxEnabled) {
      final weights = [
        for (var i = 0; i < totals.length; i++)
          rows[i].discountable ? math.max(0.0, totals[i]) : 0.0
      ];
      final shares = _allocate(discountTotal, weights);
      final taxes = <double>[];
      for (var i = 0; i < totals.length; i++) {
        final paid = math.max(0.0, m.sub(totals[i], shares[i]));
        taxes.add(_taxOn(paid, rows[i].taxRate));
      }
      taxTotal = m.sum(taxes);
    }
    final taxAdded = pack.taxEnabled && !pack.taxInclusive ? taxTotal : 0.0;

    var total = math.max(0.0, m.sum([subtotal, -discountTotal, taxAdded]));

    // PosSaleService::withCashRounding: only the cash part rounds.
    final nonCash =
        m.sum(tenders.where((t) => !t.isCash).map((t) => t.amount ?? 0));
    var cashDue = math.max(0.0, m.sub(total, nonCash));
    var rounding = 0.0;
    final paysCash = tenders.isEmpty || tenders.any((t) => t.isCash);
    if (paysCash && cashDue > 0 && m.hasCashStep) {
      rounding = m.cashAdjustment(cashDue);
      total = m.sum([total, rounding]);
      cashDue = m.sum([cashDue, rounding]);
    }

    return PosQuote(
      lines: [
        for (var i = 0; i < totals.length; i++)
          PosQuoteLine(lineTotal: totals[i], manualDiscount: manuals[i])
      ],
      subtotal: subtotal,
      discount: discountTotal,
      manualDiscount: manual,
      promotions: const [],
      taxTotal: taxTotal,
      taxAdded: taxAdded,
      pricesIncludeTax: pack.taxEnabled && pack.taxInclusive,
      cashRounding: rounding,
      total: total,
      cashDue: cashDue,
    );
  }

  double _manualAmount(PosDiscount discount, double base) {
    final value = math.max(0.0, discount.value);
    final amount =
        discount.percent ? base * math.min(100.0, value) / 100 : value;
    return _m.round(math.min(base, amount));
  }

  double _taxOn(double amount, double rate) {
    if (amount <= 0 || rate <= 0) return 0;
    final tax =
        pack.taxInclusive ? amount * rate / (100 + rate) : amount * rate / 100;
    return _m.round(tax);
  }

  /// `TaxCalculator::allocate`: the discount spread over discountable lines
  /// by value, the last one taking the rounding remainder.
  List<double> _allocate(double discount, List<double> weights) {
    final out = List<double>.filled(weights.length, 0);
    final total = weights.fold<double>(0, (s, w) => s + w);
    if (discount <= 0 || total <= 0) return out;

    final capped = math.min(discount, total);
    final keys = [
      for (var i = 0; i < weights.length; i++)
        if (weights[i] > 0) i
    ];
    var running = 0.0;
    for (final key in keys) {
      if (key == keys.last) {
        out[key] = _m.sub(capped, running);
        break;
      }
      final share = _m.round(capped * weights[key] / total);
      out[key] = share;
      running = _m.sum([running, share]);
    }
    return out;
  }
}

/// A sale made offline, waiting in the device's queue until it syncs.
class PosOfflineSale {
  PosOfflineSale({
    required this.clientRef,
    required this.receiptNumber,
    required this.createdAt,
    required this.total,
    required this.payload,
    required this.receipt,
    this.error,
  });

  factory PosOfflineSale.fromJson(Map<String, dynamic> j) => PosOfflineSale(
        clientRef: '${j['client_ref']}',
        receiptNumber: '${j['receipt_number'] ?? ''}',
        createdAt: DateTime.tryParse('${j['created_at']}')?.toLocal() ??
            DateTime.now(),
        total: _d(j['total']),
        payload: j['payload'] is Map
            ? Map<String, dynamic>.from(j['payload'] as Map)
            : const {},
        receipt: j['receipt'] is Map
            ? Map<String, dynamic>.from(j['receipt'] as Map)
            : const {},
        error: j['error'] as String?,
      );

  final String clientRef;
  final String receiptNumber;
  final DateTime createdAt;
  final double total;

  /// What `POST /api/seller/pos/offline-sales` takes for this sale.
  final Map<String, dynamic> payload;

  /// The sale as a receipt shows it (`PosSale.fromJson` shape).
  final Map<String, dynamic> receipt;

  /// The server refused it (a till or shift the store no longer has);
  /// it stays for the owner to look at.
  String? error;

  bool get failed => error != null;

  PosSale toSale() => PosSale.fromJson(receipt);

  Map<String, dynamic> toJson() => {
        'client_ref': clientRef,
        'receipt_number': receiptNumber,
        'created_at': createdAt.toUtc().toIso8601String(),
        'total': total,
        'payload': payload,
        'receipt': receipt,
        if (error != null) 'error': error,
      };
}
