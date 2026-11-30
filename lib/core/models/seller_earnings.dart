import 'package:intl/intl.dart';

import '../i18n/l10n.dart';
import '../money/money.dart';

double _num(Object? v) => v is num ? v.toDouble() : double.tryParse('$v') ?? 0;

double? _numOrNull(Object? v) =>
    v == null ? null : (v is num ? v.toDouble() : double.tryParse('$v'));

DateTime? _date(Object? v) =>
    v is String && v.isNotEmpty ? DateTime.tryParse(v)?.toLocal() : null;

String? _text(Object? v) {
  final s = v?.toString().trim();
  return s == null || s.isEmpty ? null : s;
}

/// Locale-aware date ("3 Oct 2026" / "٣ أكتوبر ٢٠٢٦").
String earningsDate(DateTime? at) =>
    at == null ? '' : DateFormat.yMMMd(l10n.localeName).format(at);

/// Locale-aware date and time, for ledger rows.
String earningsDateTime(DateTime? at) =>
    at == null ? '' : DateFormat.yMMMd(l10n.localeName).add_jm().format(at);

/// One page of a paginated list endpoint (`data` + Laravel `meta`).
class Paged<T> {
  const Paged({
    required this.items,
    required this.currentPage,
    required this.lastPage,
  });

  final List<T> items;
  final int currentPage;
  final int lastPage;

  bool get hasMore => currentPage < lastPage;

  static Paged<T> fromResponse<T>(
    Map<String, dynamic> response,
    T Function(Map<String, dynamic>) parse,
  ) {
    final data = response['data'];
    final meta = response['meta'];
    final items = data is List
        ? data
            .whereType<Map>()
            .map((e) => parse(Map<String, dynamic>.from(e)))
            .toList(growable: false)
        : <T>[];
    final current =
        meta is Map ? (meta['current_page'] as num?)?.toInt() : null;
    final last = meta is Map ? (meta['last_page'] as num?)?.toInt() : null;
    return Paged(
      items: items,
      currentPage: current ?? 1,
      lastPage: last ?? current ?? 1,
    );
  }
}

class PayoutRow {
  const PayoutRow({
    required this.id,
    required this.reference,
    required this.amount,
    required this.status,
    required this.bank,
    this.requestedAt,
    this.paidAt,
    this.rejectionReason,
  });

  final int id;
  final String? reference;
  final double amount;

  /// Raw server status code (pending, approved, paid, rejected, cancelled).
  final String status;
  final String bank;
  final DateTime? requestedAt;
  final DateTime? paidAt;
  final String? rejectionReason;

  bool get isPaid => status == 'paid';
  bool get isHolding => status == 'pending' || status == 'approved';
  bool get isClosed => status == 'rejected' || status == 'cancelled';

  String get label => reference ?? l10n.earnPayoutFallback;
  String get amountLabel => Money.format(amount);
  String get requestedLabel => earningsDate(requestedAt);
  String get paidLabel => earningsDate(paidAt);

  /// Localized, user-facing status label.
  String get statusLabel => switch (status) {
        'pending' => l10n.earnStatusPending,
        'approved' => l10n.earnStatusApproved,
        'paid' => l10n.earnStatusPaid,
        'rejected' => l10n.earnStatusRejected,
        'cancelled' => l10n.earnStatusCancelled,
        _ => status,
      };

  factory PayoutRow.fromJson(Map<String, dynamic> json) {
    final bankName = json['bank_name'] as String? ?? '';
    final masked = json['bank_account_masked'] as String? ?? '';
    return PayoutRow(
      id: (json['id'] as num?)?.toInt() ?? 0,
      reference: _text(json['reference']),
      amount: _num(json['amount']),
      status: json['status'] as String? ?? '',
      bank: [bankName, masked].where((e) => e.isNotEmpty).join(' · '),
      requestedAt: _date(json['requested_at'] ?? json['created_at']),
      paidAt: _date(json['paid_at']),
      rejectionReason: _text(json['rejection_reason']),
    );
  }
}

class SellerEarnings {
  const SellerEarnings({
    required this.balance,
    required this.held,
    required this.clearing,
    required this.available,
    required this.minimumPayout,
    required this.holdDays,
    required this.payoutCycle,
    required this.last30DaysNet,
    this.last30DaysRefunds = 0,
    this.bankStatus,
    this.bankLabel,
  });

  /// Customer refunds taken back from the shop over the last 30 days.
  final double last30DaysRefunds;

  /// `pending`, `verified`, `rejected`; null when no bank account is on file.
  final String? bankStatus;

  /// "First Bank · ****1234".
  final String? bankLabel;

  bool get hasBankAccount => bankStatus != null;
  bool get bankVerified => bankStatus == 'verified';
  String get last30DaysRefundsLabel => Money.format(last30DaysRefunds);

  /// Everything the shop is owed on the ledger.
  final double balance;

  /// Tied up in payout requests that are pending or approved.
  final double held;

  /// Credited recently and still inside the hold period.
  final double clearing;

  /// What can be requested right now.
  final double available;

  /// Server-configured minimum; null when the server doesn't send one (the
  /// server still validates the request).
  final double? minimumPayout;
  final int holdDays;

  /// manual / weekly / biweekly / monthly, or empty when unknown.
  final String payoutCycle;

  /// Ledger movement from orders over the last 30 days, net of reversals.
  final double last30DaysNet;

  String get availableLabel => Money.format(available);
  String get heldLabel => Money.format(held);
  String get clearingLabel => Money.format(clearing);
  String get last30DaysNetLabel => Money.format(last30DaysNet);
  String? get minimumLabel =>
      minimumPayout == null ? null : Money.format(minimumPayout!);

  /// Whether the available balance meets the minimum, so a request can pass.
  bool get meetsMinimum =>
      available > 0 && (minimumPayout == null || available >= minimumPayout!);

  /// A request can pass: enough money and a verified bank account.
  bool get canWithdraw => meetsMinimum && bankVerified;

  String? get payoutCycleLabel => switch (payoutCycle) {
        'manual' => l10n.earnCycleManual,
        'weekly' => l10n.earnCycleWeekly,
        'biweekly' => l10n.earnCycleBiweekly,
        'monthly' => l10n.earnCycleMonthly,
        _ => null,
      };

  factory SellerEarnings.fromJson(Map<String, dynamic> json) {
    return SellerEarnings(
      balance: _num(json['balance']),
      held: _num(json['held']),
      clearing: _num(json['clearing']),
      available: _num(json['available']),
      minimumPayout: _numOrNull(json['minimum_payout']),
      holdDays: (json['hold_days'] as num?)?.toInt() ?? 0,
      payoutCycle: json['payout_cycle']?.toString() ?? '',
      last30DaysNet: _num(json['last_30_days_net'] ??
          json['last_30_days'] ??
          json['last_30_days_credits']),
      last30DaysRefunds: _num(json['last_30_days_refunds']),
      bankStatus: json['bank_account'] is Map
          ? _text((json['bank_account'] as Map)['status']) ?? 'pending'
          : null,
      bankLabel: json['bank_account'] is Map
          ? [
              _text((json['bank_account'] as Map)['bank_name']),
              _text((json['bank_account'] as Map)['account_number_masked']),
            ].whereType<String>().join(' · ')
          : null,
    );
  }
}

/// One movement on the shop's earnings ledger.
class LedgerEntry {
  const LedgerEntry({
    required this.id,
    required this.type,
    required this.amount,
    this.serverLabel,
    this.balanceAfter,
    this.orderNumber,
    this.orderId,
    this.refundAmount,
    this.createdAt,
  });

  /// The order this movement belongs to; tapping the row opens it.
  final int? orderId;

  final int id;

  /// sale, sale_reversal, refund_clawback, adjustment, payout,
  /// payout_reversal.
  final String type;
  final double amount;
  final String? serverLabel;
  final double? balanceAfter;
  final String? orderNumber;

  /// refund_clawback only: the whole refund the customer got, of which
  /// [amount] was the shop's part.
  final double? refundAmount;
  final DateTime? createdAt;

  bool get isRefundClawback => type == 'refund_clawback';

  bool get isCredit => amount >= 0;

  /// Known types are labelled in the app's language; unknown ones fall back
  /// to what the server sent.
  String get label => switch (type) {
        'sale' => l10n.ledgerTypeSale,
        'sale_reversal' => l10n.ledgerTypeSaleReversal,
        'adjustment' => l10n.ledgerTypeAdjustment,
        'payout' => l10n.ledgerTypePayout,
        'payout_reversal' => l10n.ledgerTypePayoutReversal,
        'refund_clawback' => l10n.ledgerTypeRefundClawback,
        _ => serverLabel ?? type,
      };

  /// "Your share of a Rs 1,000 refund" for refund rows, else null.
  String? get refundNote {
    final refund = refundAmount;
    if (!isRefundClawback || refund == null || refund <= 0) return null;
    return l10n.ledgerRefundOf(Money.format(refund));
  }

  String get amountLabel => Money.format(amount, signed: true);
  String get dateLabel => earningsDateTime(createdAt);

  factory LedgerEntry.fromJson(Map<String, dynamic> json) {
    final order = json['order'];
    final orderNumber = _text(json['order_number']) ??
        (order is Map ? _text(order['order_number'] ?? order['number']) : null);
    return LedgerEntry(
      id: (json['id'] as num?)?.toInt() ?? 0,
      type: json['type']?.toString() ?? '',
      amount: _num(json['amount']),
      serverLabel: _text(json['label']) ?? _text(json['description']),
      balanceAfter: _numOrNull(json['balance_after']),
      orderNumber: orderNumber,
      orderId: (json['order_id'] as num?)?.toInt() ??
          (order is Map ? (order['id'] as num?)?.toInt() : null),
      refundAmount: _numOrNull(json['refund_amount']),
      createdAt: _date(json['created_at']),
    );
  }
}
