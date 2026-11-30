import 'dart:convert';

import 'package:get/get.dart';

import '../../features/support/screens/support_screens.dart';
import '../navigation/app_nav.dart';
import '../routes/app_routes.dart';

/// Where a seller notification goes (docs/NOTIFICATIONS.md "Payload
/// contract"). Built from an FCM data payload or an inbox row; every
/// notification carries a generic `target` `{action, ref, params}`, and
/// rows from before targets existed fall back to `order_id` and the kind.
class SellerNotificationTarget {
  const SellerNotificationTarget({
    required this.kind,
    this.action,
    this.ref = '',
    this.params = const {},
    this.notificationId,
    this.campaignId,
  });

  final String kind;
  final String? action;
  final String ref;
  final Map<String, dynamic> params;
  final String? notificationId;

  /// Set on notification campaign pushes (docs/NOTIFICATION_CAMPAIGNS.md).
  final int? campaignId;

  factory SellerNotificationTarget.fromData(Map<String, dynamic> data) {
    String? text(Object? value) {
      final s = value?.toString().trim() ?? '';
      return s.isEmpty ? null : s;
    }

    final kind = text(data['type']) ?? text(data['kind']) ?? '';
    var raw = data['target'];
    if (raw is String && raw.trim().isNotEmpty) {
      try {
        raw = jsonDecode(raw);
      } catch (_) {
        raw = null;
      }
    }

    String? action;
    var ref = '';
    var params = const <String, dynamic>{};
    if (raw is Map && text(raw['action']) != null) {
      action = text(raw['action']);
      ref = text(raw['ref']) ?? '';
      if (raw['params'] is Map) {
        params = Map<String, dynamic>.from(raw['params'] as Map);
      }
    } else if (text(data['target_action']) != null) {
      action = text(data['target_action']);
      ref = text(data['target_ref']) ?? '';
    } else if (kind.contains('payout') || kind.contains('withdraw')) {
      action = 'payout';
      ref = text(data['payout_id']) ?? '';
    } else if (kind.contains('review')) {
      action = 'review';
    } else if (text(data['order_id']) != null) {
      action = 'order';
      ref = text(data['order_id'])!;
    }

    return SellerNotificationTarget(
      kind: kind,
      action: action,
      ref: ref,
      params: params,
      notificationId: text(data['notification_id']),
      campaignId: int.tryParse(text(data['campaign_id']) ?? ''),
    );
  }

  /// Body for `POST /api/notifications/opened` when this is a campaign push;
  /// null for every other notification.
  Map<String, dynamic>? get openedReport => campaignId == null
      ? null
      : {
          'campaign_id': campaignId,
          if (notificationId != null) 'notification_id': notificationId,
        };

  bool get isNewOrder => kind == 'seller_new_order' || kind == 'new_order';

  /// Something about an existing order changed (cancelled, rider assigned /
  /// arrived, refund…): open order screens refresh.
  bool get isOrderUpdate => !isNewOrder && action == 'order';

  /// Approved / rejected / suspended / reinstated.
  bool get isAccountChange => action == 'account';

  /// A product changed outside the app (taken off sale by an admin, low
  /// stock): the Products tab is stale.
  bool get touchesProducts =>
      action == 'product' ||
      action == 'products' ||
      kind.startsWith('product_') ||
      kind == 'seller_low_stock';

  /// Money moved outside the app (payout paid / failed, refund clawback):
  /// the Earnings tab is stale.
  bool get touchesEarnings =>
      action == 'payout' ||
      action == 'earnings' ||
      kind.contains('payout') ||
      kind.contains('clawback');

  Map<String, dynamic> toPayload() => {
        'type': kind,
        if (action != null)
          'target': {
            'action': action,
            'ref': ref,
            if (params.isNotEmpty) 'params': params,
          },
        if (notificationId != null) 'notification_id': notificationId,
        if (action == 'order') 'order_id': ref,
        if (campaignId != null) 'campaign_id': '$campaignId',
      };
}

/// Seller app destinations a notification can open.
abstract class SellerNotificationNavigator {
  void toOrder(String id);
  void toPayouts();
  void toEarningsLedger();
  void toReviews();
  void toProduct(String id);
  void toProducts();
  void toAccountStatus();
  void toNotifications();

  /// A pharmacy's prescription quote request; false when this build has
  /// no such screen.
  bool toPrescriptionRequest(String id);

  /// A support ticket's conversation (target `ticket`, ref = ticket id).
  void toTicket(int id);
}

/// | action    | destination |
/// |-----------|-------------|
/// | order     | order detail |
/// | payout    | Earnings tab |
/// | earnings  | earnings ledger |
/// | review    | reviews |
/// | product   | product editor |
/// | products  | Products tab |
/// | account   | splash → routed by account status |
/// | prescription | quote request screen (when the build has it) |
/// | ticket    | that support ticket's conversation |
/// | other     | nothing (the inbox when tapped from a push) |
class SellerNotificationRouter {
  SellerNotificationRouter(this.navigator);

  final SellerNotificationNavigator navigator;

  bool route(SellerNotificationTarget target, {bool fallbackToInbox = false}) {
    final routed = _route(target);
    if (!routed && fallbackToInbox) navigator.toNotifications();
    return routed;
  }

  bool _route(SellerNotificationTarget target) {
    final ref = target.ref;
    switch (target.action) {
      case 'order':
        if (int.tryParse(ref) == null) return false;
        navigator.toOrder(ref);
        return true;
      case 'payout':
        navigator.toPayouts();
        return true;
      case 'earnings':
        navigator.toEarningsLedger();
        return true;
      case 'review':
        navigator.toReviews();
        return true;
      case 'product':
        if (int.tryParse(ref) == null) return false;
        navigator.toProduct(ref);
        return true;
      case 'products':
        navigator.toProducts();
        return true;
      case 'account':
        navigator.toAccountStatus();
        return true;
      case 'notifications':
        navigator.toNotifications();
        return true;
      case 'prescription':
        return ref.isNotEmpty && navigator.toPrescriptionRequest(ref);
      case 'ticket':
        final id = int.tryParse(ref);
        if (id == null) return false;
        navigator.toTicket(id);
        return true;
    }
    return false;
  }
}

/// [SellerNotificationNavigator] on the app's routes.
class AppSellerNotificationNavigator implements SellerNotificationNavigator {
  const AppSellerNotificationNavigator();

  static const _earningsTab = 3;
  static const _productsTab = 1;

  void _backToShell() => Get.until(
      (route) => route.settings.name == AppRoutes.main || route.isFirst);

  @override
  void toOrder(String id) {
    if (Get.currentRoute == AppRoutes.orderDetailWithId(id)) return;
    AppNav.toOrderDetail(id);
  }

  @override
  void toPayouts() {
    _backToShell();
    AppNav.toTab(_earningsTab);
  }

  @override
  void toEarningsLedger() => AppNav.toLedger();

  @override
  void toReviews() {
    if (Get.currentRoute == AppRoutes.reviews) return;
    AppNav.toReviews();
  }

  @override
  void toProduct(String id) => AppNav.toNamed(AppRoutes.productEditWithId(id));

  @override
  void toProducts() {
    _backToShell();
    AppNav.toTab(_productsTab);
  }

  /// The splash re-reads the profile and lands on main, under review or
  /// suspended as the account now is.
  @override
  void toAccountStatus() => AppNav.offAllNamed(AppRoutes.splash);

  @override
  void toNotifications() {
    if (Get.currentRoute == AppRoutes.notifications) return;
    AppNav.toNotifications();
  }

  @override
  void toTicket(int id) => Get.to(() => TicketDetailScreen(ticketId: id));

  @override
  bool toPrescriptionRequest(String id) {
    final route = '/prescriptions/requests/$id';
    try {
      if (Get.routeTree.matchRoute(route).route == null) return false;
    } catch (_) {
      return false;
    }
    AppNav.toNamed(route);
    return true;
  }
}
