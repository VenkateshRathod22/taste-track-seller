import 'package:intl/intl.dart';

import '../i18n/l10n.dart';
import '../money/money.dart';
import 'seller_prescription.dart';

/// The seller's order tabs. Each maps to the server-side status group the
/// list endpoint filters by, so tab contents and badge counts always agree.
enum SellerOrderStatus { neu, preparing, ready, done, cancelled }

extension SellerOrderStatusLabel on SellerOrderStatus {
  String labelOf(AppLocalizations t) => switch (this) {
        SellerOrderStatus.neu => t.ordStatusNew,
        SellerOrderStatus.preparing => t.ordStatusPreparing,
        SellerOrderStatus.ready => t.ordStatusReady,
        SellerOrderStatus.done => t.ordStatusDone,
        SellerOrderStatus.cancelled => t.ordStatusCancelled,
      };

  /// Server tab group sent as `?group=` (same keys as `/orders/counts`).
  String get groupKey => switch (this) {
        SellerOrderStatus.neu => 'new',
        SellerOrderStatus.preparing => 'preparing',
        SellerOrderStatus.ready => 'ready',
        SellerOrderStatus.done => 'done',
        SellerOrderStatus.cancelled => 'cancelled',
      };

  /// The raw statuses in this tab, as a comma list.
  String get statusQuery => switch (this) {
        SellerOrderStatus.neu => 'pending',
        SellerOrderStatus.preparing => 'accepted,preparing',
        SellerOrderStatus.ready => 'ready,picked_up,on_the_way',
        SellerOrderStatus.done => 'delivered',
        SellerOrderStatus.cancelled => 'cancelled,rejected',
      };
}

/// Localized "x ago" label shared by orders and notifications.
String sellerTimeAgo(DateTime? at, {AppLocalizations? strings}) {
  if (at == null) return '';
  final t = strings ?? l10n;
  final diff = DateTime.now().difference(at);
  if (diff.inMinutes < 1) return t.ordTimeJustNow;
  if (diff.inMinutes < 60) return t.ordTimeMinutesAgo(diff.inMinutes);
  if (diff.inHours < 24) return t.ordTimeHoursAgo(diff.inHours);
  return t.ordTimeDaysAgo(diff.inDays);
}

/// "5m ago" for today's orders, a locale-formatted date and time after that.
String sellerOrderTime(DateTime? at, {AppLocalizations? strings}) {
  if (at == null) return '';
  final t = strings ?? l10n;
  if (DateTime.now().difference(at).inHours < 24) {
    return sellerTimeAgo(at, strings: t);
  }
  return DateFormat.MMMd(t.localeName).add_jm().format(at.toLocal());
}

/// A timeline time: "2:05 PM" today, "Oct 4, 2:05 PM" otherwise.
String sellerClock(DateTime at, {AppLocalizations? strings}) {
  final t = strings ?? l10n;
  final local = at.toLocal();
  final now = DateTime.now();
  final time = DateFormat.jm(t.localeName).format(local);
  if (local.year == now.year &&
      local.month == now.month &&
      local.day == now.day) {
    return time;
  }
  return '${DateFormat.MMMd(t.localeName).format(local)}, $time';
}

String? _str(dynamic value) {
  if (value == null) return null;
  final s = value.toString().trim();
  return s.isEmpty ? null : s;
}

double? _num(dynamic value) {
  if (value is num) return value.toDouble();
  if (value is String) return double.tryParse(value);
  return null;
}

DateTime? _date(dynamic value) =>
    value is String && value.isNotEmpty ? DateTime.tryParse(value) : null;

int? _int(dynamic value) {
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value);
  return null;
}

class SellerOrderItemOption {
  const SellerOrderItemOption({this.group, required this.name, this.qty = 1});

  final String? group;
  final String name;
  final int qty;

  /// Accepts `{group, name}`, `{group_name, option_name}`, `{label, value}`
  /// or a bare string, since the payload shape is still settling.
  static SellerOrderItemOption? tryParse(dynamic json) {
    if (json is String) {
      final s = json.trim();
      return s.isEmpty ? null : SellerOrderItemOption(name: s);
    }
    if (json is! Map) return null;
    final name = _str(json['name']) ??
        _str(json['option_name']) ??
        _str(json['value']) ??
        _str(json['title']) ??
        _str(json['label']);
    if (name == null) return null;
    final group = _str(json['group']) ??
        _str(json['group_name']) ??
        _str(json['group_title']) ??
        (json['value'] != null ? _str(json['label']) : null);
    return SellerOrderItemOption(
      group: group,
      name: name,
      qty: _int(json['qty']) ?? 1,
    );
  }

  String get display {
    final base = group == null ? name : '$group: $name';
    return qty > 1 ? '$base ×$qty' : base;
  }
}

class SellerOrderItem {
  const SellerOrderItem({
    required this.id,
    required this.title,
    required this.qty,
    required this.unitPrice,
    this.lineTotal,
    this.options = const [],
    this.optionsSummary,
    this.notes,
    this.imageUrl,
  });

  final int id;
  final String title;
  final int qty;
  final double unitPrice;
  final double? lineTotal;
  final List<SellerOrderItemOption> options;
  final String? optionsSummary;
  final String? notes;
  final String? imageUrl;

  double get computedLineTotal => lineTotal ?? (qty * unitPrice);

  /// One line describing the chosen options ("Size: Large · Extra cheese").
  String? get optionsText {
    if (options.isNotEmpty) {
      return options.map((o) => o.display).join(' · ');
    }
    return optionsSummary;
  }

  factory SellerOrderItem.fromJson(Map<String, dynamic> json) {
    final rawOptions = json['options'];
    final product = json['product'];
    return SellerOrderItem(
      id: _int(json['id']) ?? 0,
      title: json['title'] as String? ?? '',
      qty: _int(json['qty']) ?? 0,
      unitPrice: _num(json['unit_price']) ?? 0,
      lineTotal: _num(json['line_total']),
      options: rawOptions is List
          ? rawOptions
              .map(SellerOrderItemOption.tryParse)
              .whereType<SellerOrderItemOption>()
              .toList(growable: false)
          : const [],
      optionsSummary: _str(json['options_summary']),
      notes: _str(json['notes']),
      imageUrl: _str(json['image_url']) ??
          _str(json['image']) ??
          _str(json['thumbnail_url']) ??
          (product is Map
              ? _str(product['image_url']) ?? _str(product['hero_image_url'])
              : null),
    );
  }
}

/// One promotion applied to an order, with who paid for it.
class SellerOrderPromotion {
  const SellerOrderPromotion({
    this.name,
    this.code,
    required this.amount,
    this.funding,
    this.fundingLabel,
    this.sellerShare = 0,
    this.platformShare = 0,
  });

  final String? name;
  final String? code;
  final double amount;

  /// `seller`, `platform` or `cofunded`.
  final String? funding;
  final String? fundingLabel;
  final double sellerShare;
  final double platformShare;

  factory SellerOrderPromotion.fromJson(Map<String, dynamic> json) {
    return SellerOrderPromotion(
      name: _str(json['name']),
      code: _str(json['code']),
      amount: _num(json['amount']) ?? 0,
      funding: _str(json['funding']),
      fundingLabel: _str(json['funding_label']),
      sellerShare: _num(json['seller_share']) ?? 0,
      platformShare: _num(json['platform_share']) ?? 0,
    );
  }
}

/// The two money blocks on an order: what the customer paid and what the
/// shop gets. The payout is items − the shop-funded part of the discount −
/// commission; the delivery fee and platform-funded discounts never touch it.
class OrderMoney {
  const OrderMoney({
    required this.items,
    required this.delivery,
    required this.discount,
    required this.customerTotal,
    required this.shopDiscount,
    required this.platformDiscount,
    required this.commission,
    required this.payout,
    required this.isVoid,
    required this.hasSplit,
    this.commissionRate,
    this.refunded = 0,
    this.refundShopShare = 0,
    this.tax = 0,
  });

  final double items;
  final double delivery;
  final double discount;
  final double customerTotal;

  /// Discount the shop paid for (comes off its payout).
  final double shopDiscount;

  /// Discount the platform paid for (costs the shop nothing).
  final double platformDiscount;
  final double commission;
  final double? commissionRate;

  /// What the shop is credited for this order; 0 when [isVoid].
  final double payout;

  /// Cancelled or rejected: nothing was earned.
  final bool isVoid;

  /// The order carries a real commission split (legacy orders don't).
  final bool hasSplit;
  final double refunded;
  final double refundShopShare;

  /// Tax that moves the payout away from items − discount − commission
  /// (docs/TAX_FEES_REPORTS.md): positive = tax added on top of the prices
  /// that the shop collects and remits; negative = tax inside the prices
  /// that the platform keeps to remit. 0 when the market charges no tax.
  final double tax;

  /// The payout after the shop's part of any refunds.
  double get payoutAfterRefunds =>
      isVoid ? 0 : _round(payout - refundShopShare);

  static double _round(double v) => (v * 100).roundToDouble() / 100;

  factory OrderMoney.of(SellerOrder order) {
    final discount = order.promo;
    final double shop = order.discountSellerShare ??
        (order.commissionBase != null && order.commissionBase! > 0
            ? (order.subtotal - order.commissionBase!)
                .clamp(0.0, discount)
                .toDouble()
            : discount);
    final double platform = order.discountPlatformShare ??
        (discount - shop).clamp(0.0, discount).toDouble();
    final commission = order.commissionAmount ?? 0;
    final hasSplit = order.hasEarningSplit;
    final isVoid = order.isEarningVoid;
    final payout = isVoid
        ? 0.0
        : hasSplit
            ? (order.sellerEarning ??
                _round(order.subtotal - shop - commission))
            : _round(order.subtotal - shop);
    // Whatever tax makes the rows add up to the payout (taxed orders only).
    final taxGap = _round(payout - (order.subtotal - shop - commission));
    final tax =
        !isVoid && hasSplit && order.taxTotal > 0 && taxGap.abs() >= 0.01
            ? taxGap
            : 0.0;
    return OrderMoney(
      items: order.subtotal,
      delivery: order.delivery,
      discount: discount,
      customerTotal: order.total,
      shopDiscount: _round(shop),
      platformDiscount: _round(platform),
      commission: commission,
      commissionRate: order.commissionRate,
      payout: payout,
      isVoid: isVoid,
      hasSplit: hasSplit,
      refunded: order.refundedAmount,
      refundShopShare: order.refundShopShare,
      tax: tax,
    );
  }
}

class SellerOrder {
  const SellerOrder({
    required this.id,
    required this.number,
    required this.address,
    required this.status,
    required this.rawStatus,
    required this.items,
    required this.subtotal,
    required this.delivery,
    required this.promo,
    required this.total,
    this.customerName,
    this.customerPhone,
    this.deliveryNotes,
    this.deliveryInstructions = const [],
    this.paymentMethod,
    this.isCod = false,
    this.isPickup = false,
    this.riderName,
    this.riderPhone,
    this.riderStatus,
    this.placedAt,
    this.etaMinutes,
    this.scheduledLabel,
    this.prepTimeMinutes,
    this.sellerEarning,
    this.commissionAmount,
    this.rejectionReason,
    this.cancellationReason,
    this.reasonCode,
    this.currency,
    this.paymentStatus,
    this.acceptedAt,
    this.readyAt,
    this.pickedUpAt,
    this.deliveredAt,
    this.cancelledAt,
    this.commissionBase,
    this.commissionRate,
    this.discountSellerShare,
    this.discountPlatformShare,
    this.promotions = const [],
    this.refundedAmount = 0,
    this.refundShopShare = 0,
    this.taxTotal = 0,
    this.earningVoid,
    this.rxStatus,
    this.rxReviewNote,
    this.prescriptions = const [],
    this.serverCanCancel,
  });

  final int id;
  final String number;
  final String? customerName;
  final String? customerPhone;
  final String address;
  final SellerOrderStatus status;
  final String rawStatus;
  final List<SellerOrderItem> items;
  final double subtotal;
  final double delivery;
  final double promo;
  final double total;
  final String? deliveryNotes;

  /// Doorstep preferences the customer ticked, labelled by the server in the
  /// seller's language ("Leave at my door").
  final List<String> deliveryInstructions;
  final String? paymentMethod;
  final bool isCod;

  /// The customer collects it at the counter (docs/POS_PLAN.md §8): no rider
  /// comes, and the store hands it over itself.
  final bool isPickup;
  final String? riderName;
  final String? riderPhone;
  final String? riderStatus;
  final DateTime? placedAt;
  final int? etaMinutes;

  /// "Tomorrow, 7:30 – 8:00 PM" for a scheduled order; null = as soon as
  /// possible.
  final String? scheduledLabel;

  /// The store's usual prep time, when the payload carries it.
  final int? prepTimeMinutes;

  /// What the seller keeps after commission (null on older payloads).
  final double? sellerEarning;
  final double? commissionAmount;
  final String? rejectionReason;
  final String? cancellationReason;

  /// SellerRejectReason / CustomerCancelReason code, when coded.
  final String? reasonCode;

  /// ISO code the order was priced in (may differ from today's market).
  final String? currency;

  /// pending, paid, failed, refunded…
  final String? paymentStatus;
  final DateTime? acceptedAt;
  final DateTime? readyAt;
  final DateTime? pickedUpAt;
  final DateTime? deliveredAt;
  final DateTime? cancelledAt;

  /// Items − the shop-funded part of the discount: what commission is on.
  final double? commissionBase;
  final double? commissionRate;
  final double? discountSellerShare;
  final double? discountPlatformShare;
  final List<SellerOrderPromotion> promotions;

  /// Money given back to the customer (wallet + card).
  final double refundedAmount;

  /// Tax on the order (0 when its market charges none).
  final double taxTotal;

  /// How much of [refundedAmount] came out of the shop's earnings.
  final double refundShopShare;
  final bool? earningVoid;

  /// docs/PRESCRIPTIONS.md: `pending_review` blocks Accept until the
  /// pharmacy verifies the attached prescriptions; null = no Rx items.
  final String? rxStatus;
  final String? rxReviewNote;
  final List<OrderPrescription> prescriptions;

  bool get awaitsPrescriptionReview => rxStatus == 'pending_review';

  String get routeId => '$id';

  /// Legacy orders carry a zero split; only show earnings when it's real.
  bool get hasEarningSplit =>
      (sellerEarning ?? 0) > 0 || (commissionAmount ?? 0) > 0;

  /// Cancelled/rejected orders earn the shop nothing, whatever split was
  /// frozen at placement.
  bool get isEarningVoid =>
      earningVoid ?? (rawStatus == 'cancelled' || rawStatus == 'rejected');

  bool get isRefunded => paymentStatus == 'refunded' || refundedAmount > 0;

  bool get isFullyRefunded => paymentStatus == 'refunded';

  OrderMoney get money => OrderMoney.of(this);

  /// Formats an amount of this order in the currency it was priced in.
  String formatMoney(num amount, {bool signed = false}) =>
      Money.formatIn(amount, currency, signed: signed);

  int get itemCount => items.fold(0, (sum, item) => sum + item.qty);

  /// `can_cancel` from the server, when it says.
  final bool? serverCanCancel;

  /// The shop may still cancel this accepted order (item ran out, kitchen
  /// problem…): the server's word when given, else until a rider has it.
  bool get canSellerCancel =>
      serverCanCancel ??
      ((rawStatus == 'accepted' ||
              rawStatus == 'preparing' ||
              rawStatus == 'ready') &&
          pickedUpAt == null);

  bool get isPending => rawStatus == 'pending';
  bool get isAccepted => rawStatus == 'accepted';
  bool get isPreparing => rawStatus == 'preparing';
  bool get isReadyForCollection => isPickup && rawStatus == 'ready';
  bool get isClosed =>
      status == SellerOrderStatus.done || status == SellerOrderStatus.cancelled;

  String customerNameOf(AppLocalizations t) =>
      customerName ?? t.ordCustomerFallback;

  String? get closedReason => rawStatus == 'rejected'
      ? (rejectionReason ?? cancellationReason)
      : rawStatus == 'cancelled'
          ? (cancellationReason ?? rejectionReason)
          : null;

  String itemsSummaryOf(AppLocalizations t) {
    if (items.isEmpty) return t.ordNoItems;
    if (items.length == 1) return items.first.title;
    return t.ordFirstItemAndMore(items.first.title, items.length - 1);
  }

  String get ago => sellerOrderTime(placedAt);

  /// Badge text for the exact status, finer than the tab it sits in.
  String statusLabelOf(AppLocalizations t) => switch (rawStatus) {
        'pending' => t.ordStatusNew,
        'accepted' => t.ordStatusAccepted,
        'preparing' => t.ordStatusPreparing,
        'ready' => t.ordStatusReady,
        'picked_up' => t.ordStatusPickedUp,
        'on_the_way' => t.ordStatusOnTheWay,
        'delivered' => t.ordStatusDelivered,
        'rejected' => t.ordStatusRejected,
        'cancelled' => t.ordStatusCancelled,
        _ => status.labelOf(t),
      };

  String? riderStatusLabelOf(AppLocalizations t) => switch (riderStatus) {
        'assigned' => t.ordRiderStatusAssigned,
        'heading_to_pickup' => t.ordRiderStatusHeadingToPickup,
        'at_pickup' => t.ordRiderStatusAtPickup,
        'heading_to_dropoff' => t.ordRiderStatusHeadingToDropoff,
        'at_dropoff' => t.ordRiderStatusAtDropoff,
        // A failed delivery: the rider is bringing the goods back.
        'returning_to_store' => t.ordRiderStatusReturning,
        'returned' => t.ordRiderStatusReturned,
        'delivered' => t.ordStatusDelivered,
        _ => null,
      };

  String paymentLabelOf(AppLocalizations t) {
    return switch (paymentMethod) {
      'cash' || 'cod' => t.ordPaymentCash,
      'card' => t.ordPaymentCard,
      'wallet' => t.ordPaymentWallet,
      'apple_pay' => 'Apple Pay',
      'google_pay' => 'Google Pay',
      _ => isCod ? t.ordPaymentCash : t.ordPaymentPrepaid,
    };
  }

  static SellerOrderStatus tabFor(String raw) {
    return switch (raw) {
      'pending' => SellerOrderStatus.neu,
      'accepted' || 'preparing' => SellerOrderStatus.preparing,
      'ready' || 'picked_up' || 'on_the_way' => SellerOrderStatus.ready,
      'delivered' => SellerOrderStatus.done,
      'cancelled' || 'rejected' => SellerOrderStatus.cancelled,
      _ => SellerOrderStatus.done,
    };
  }

  factory SellerOrder.fromJson(Map<String, dynamic> json) {
    final raw = json['status'] as String? ?? 'pending';
    final itemsJson = json['items'];
    final items = itemsJson is List
        ? itemsJson
            .whereType<Map>()
            .map((e) => SellerOrderItem.fromJson(Map<String, dynamic>.from(e)))
            .toList(growable: false)
        : const <SellerOrderItem>[];

    final paymentMethod = json['payment_method'] as String?;
    final rider = json['rider'];
    final customer = json['customer'];
    final placedRaw = json['placed_at'] ?? json['created_at'];

    return SellerOrder(
      id: _int(json['id']) ?? 0,
      number: json['number']?.toString() ?? '${json['id']}',
      customerName: _str(json['customer_name']) ??
          (customer is Map ? _str(customer['name']) : null),
      customerPhone: _str(json['customer_phone']) ??
          (customer is Map ? _str(customer['phone']) : null),
      address: json['address'] as String? ?? '',
      status: tabFor(raw),
      rawStatus: raw,
      items: items,
      subtotal: _num(json['subtotal']) ?? 0,
      delivery: _num(json['delivery_fee']) ?? 0,
      promo: _num(json['discount']) ?? 0,
      total: _num(json['total']) ?? 0,
      deliveryNotes: _str(json['delivery_notes']),
      deliveryInstructions: [
        for (final e in json['delivery_instructions'] as List? ?? const [])
          if (e is Map && (e['label'] as String? ?? '').isNotEmpty)
            e['label'] as String,
      ],
      paymentMethod: paymentMethod,
      isCod: json['is_cod'] as bool? ?? paymentMethod == 'cash',
      isPickup: json['is_pickup'] == true,
      riderName: rider is Map ? _str(rider['name']) : null,
      riderPhone: rider is Map ? _str(rider['phone']) : null,
      riderStatus:
          rider is Map ? _str(rider['status']) : _str(json['rider_status']),
      placedAt: placedRaw is String ? DateTime.tryParse(placedRaw) : null,
      etaMinutes: _int(json['eta_minutes']),
      scheduledLabel:
          (json['scheduled_label'] as String?)?.trim().isEmpty ?? true
              ? null
              : (json['scheduled_label'] as String).trim(),
      prepTimeMinutes: _int(json['prep_time_minutes']),
      sellerEarning: _num(json['seller_earning']),
      commissionAmount: _num(json['commission_amount']),
      rejectionReason: _str(json['rejection_reason']),
      cancellationReason: _str(json['cancellation_reason']),
      reasonCode: _str(json['reason_code']),
      currency: _str(json['currency']),
      paymentStatus: _str(json['payment_status']),
      acceptedAt: _date(json['accepted_at']),
      readyAt: _date(json['ready_at']),
      pickedUpAt: _date(json['picked_up_at']),
      deliveredAt: _date(json['delivered_at']),
      cancelledAt: _date(json['cancelled_at']),
      commissionBase: _num(json['commission_base']),
      commissionRate: _num(json['commission_rate']),
      discountSellerShare: _num(json['discount_seller_share']),
      discountPlatformShare: _num(json['discount_platform_share']),
      taxTotal: _num(json['tax_total']) ?? 0,
      promotions: json['promotions'] is List
          ? (json['promotions'] as List)
              .whereType<Map>()
              .map((e) =>
                  SellerOrderPromotion.fromJson(Map<String, dynamic>.from(e)))
              .toList(growable: false)
          : const [],
      refundedAmount: _num(json['refunded_amount']) ?? 0,
      refundShopShare: _num(json['refund_shop_share']) ?? 0,
      earningVoid: json['is_earning_void'] is bool
          ? json['is_earning_void'] as bool
          : null,
      rxStatus: _str(json['rx_status']),
      rxReviewNote: _str(json['rx_review_note']),
      prescriptions: json['prescriptions'] is List
          ? (json['prescriptions'] as List)
              .whereType<Map>()
              .map((e) =>
                  OrderPrescription.fromJson(Map<String, dynamic>.from(e)))
              .toList(growable: false)
          : const [],
      serverCanCancel:
          json['can_cancel'] is bool ? json['can_cancel'] as bool : null,
    );
  }
}

/// One page of `GET /api/seller/orders`.
class SellerOrderPage {
  const SellerOrderPage({
    required this.orders,
    required this.page,
    required this.lastPage,
  });

  final List<SellerOrder> orders;
  final int page;
  final int lastPage;

  bool get hasMore => page < lastPage;
}

class SellerOrderCounts {
  const SellerOrderCounts({
    this.neu = 0,
    this.preparing = 0,
    this.ready = 0,
    this.done = 0,
    this.cancelled = 0,
  });

  final int neu;
  final int preparing;
  final int ready;
  final int done;
  final int cancelled;

  factory SellerOrderCounts.fromJson(Map<String, dynamic> json) {
    return SellerOrderCounts(
      neu: _int(json['new']) ?? 0,
      preparing: _int(json['preparing']) ?? 0,
      ready: _int(json['ready']) ?? 0,
      done: _int(json['done']) ?? _int(json['completed']) ?? 0,
      cancelled: _int(json['cancelled']) ?? 0,
    );
  }

  int forStatus(SellerOrderStatus status) => switch (status) {
        SellerOrderStatus.neu => neu,
        SellerOrderStatus.preparing => preparing,
        SellerOrderStatus.ready => ready,
        SellerOrderStatus.done => done,
        SellerOrderStatus.cancelled => cancelled,
      };

  @override
  bool operator ==(Object other) =>
      other is SellerOrderCounts &&
      other.neu == neu &&
      other.preparing == preparing &&
      other.ready == ready &&
      other.done == done &&
      other.cancelled == cancelled;

  @override
  int get hashCode => Object.hash(neu, preparing, ready, done, cancelled);
}
