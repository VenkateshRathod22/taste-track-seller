import 'package:intl/intl.dart';

import '../i18n/l10n.dart';
import '../notifications/seller_notification_target.dart';
import 'seller_order.dart';

class SellerNotification {
  const SellerNotification({
    required this.id,
    required this.kind,
    required this.title,
    required this.body,
    required this.isRead,
    this.orderId,
    this.orderNumber,
    this.amount,
    this.currency,
    this.target,
    this.createdAt,
  });

  final String id;
  final String kind;
  final String title;
  final String body;
  final bool isRead;
  final int? orderId;
  final String? orderNumber;
  final double? amount;

  /// The order's currency for [amount], when the server sends it.
  final String? currency;

  /// Generic `{action, ref, params}` the row opens (docs/NOTIFICATIONS.md).
  final Map<String, dynamic>? target;
  final DateTime? createdAt;

  /// Where tapping the row goes (same routing as the push).
  SellerNotificationTarget toTarget() => SellerNotificationTarget.fromData({
        'kind': kind,
        if (target != null) 'target': target,
        if (orderId != null) 'order_id': '$orderId',
      });

  SellerNotification asRead() => SellerNotification(
        id: id,
        kind: kind,
        title: title,
        body: body,
        isRead: true,
        orderId: orderId,
        orderNumber: orderNumber,
        amount: amount,
        currency: currency,
        target: target,
        createdAt: createdAt,
      );

  bool get isPayout => kind.contains('payout') || kind.contains('withdraw');
  bool get isReview => kind.contains('review');
  bool get isNewOrder => kind == 'new_order' || kind == 'seller_new_order';

  String get ago {
    final at = createdAt;
    if (at == null) return '';
    final t = l10n;
    if (DateTime.now().difference(at).inDays < 7) {
      return sellerTimeAgo(at, strings: t);
    }
    return DateFormat.MMMd(t.localeName).format(at.toLocal());
  }

  factory SellerNotification.fromJson(Map<String, dynamic> json) {
    return SellerNotification(
      id: json['id']?.toString() ?? '',
      kind: json['kind'] as String? ?? 'notification',
      title: json['title'] as String? ?? l10n.notifFallbackTitle,
      body: json['body'] as String? ?? '',
      isRead: json['is_read'] as bool? ?? json['read_at'] != null,
      orderId: json['order_id'] is num
          ? (json['order_id'] as num).toInt()
          : int.tryParse('${json['order_id'] ?? ''}'),
      orderNumber: json['order_number']?.toString(),
      amount: json['amount'] is num
          ? (json['amount'] as num).toDouble()
          : double.tryParse('${json['amount'] ?? ''}'),
      currency: _currency(json),
      target: json['target'] is Map
          ? Map<String, dynamic>.from(json['target'] as Map)
          : null,
      createdAt: DateTime.tryParse(json['created_at'] as String? ?? ''),
    );
  }

  static String? _currency(Map<String, dynamic> json) {
    final data = json['data'];
    final raw = json['currency'] ?? (data is Map ? data['currency'] : null);
    final text = raw?.toString().trim() ?? '';
    return text.isEmpty ? null : text;
  }
}
