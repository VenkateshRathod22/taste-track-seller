import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';

import '../alarm/background_alarm.dart';
import '../alarm/order_alarm_service.dart';
import '../auth/session_store.dart';
import '../config/app_config_controller.dart';
import '../i18n/l10n.dart';
import '../i18n/locale_controller.dart';
import '../money/money.dart';
import '../navigation/shell_presence.dart';
import '../network/api_client.dart';
import '../routes/app_routes.dart';
import 'seller_notification_target.dart';

export 'seller_notification_target.dart';

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // The system tray shows the server's notification. On Android a new order
  // also starts the insistent alarm notification, and "order taken / closed"
  // pushes stop it (BackgroundOrderAlarm).
  try {
    await BackgroundOrderAlarm.handleBackgroundPush(
        Map<String, dynamic>.from(message.data));
  } catch (_) {}
}

/// In-app signals that order data changed somewhere, so open screens refresh.
class SellerRealtimeBus extends GetxService {
  /// A new order arrived (push).
  final newOrderTick = 0.obs;

  /// An existing order changed outside this device (push: cancelled, picked
  /// up, delivered…).
  final orderUpdateTick = 0.obs;

  /// The seller changed an order from this app (accept, reject, ready…).
  final localOrderChangeTick = 0.obs;

  /// A product changed outside the app (admin took it off sale, low stock).
  final productsTick = 0.obs;

  /// Money moved outside the app (payout paid / failed, refund clawback).
  final earningsTick = 0.obs;

  /// Support answered or closed a ticket.
  final supportTick = 0.obs;

  /// A prescription arrived at (or left) the pharmacy desk.
  final prescriptionsTick = 0.obs;

  void notifyNewOrder() => newOrderTick.value++;
  void notifyOrderUpdate() => orderUpdateTick.value++;
  void notifyLocalOrderChange() => localOrderChangeTick.value++;
  void notifyProductsChanged() => productsTick.value++;
  void notifySupportChanged() => supportTick.value++;
  void notifyPrescriptionsChanged() => prescriptionsTick.value++;
  void notifyEarningsChanged() => earningsTick.value++;
}

class NotificationService extends GetxService {
  final FlutterLocalNotificationsPlugin _local =
      FlutterLocalNotificationsPlugin();
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  final ApiClient _api = ApiClient();

  static const _orderChannelId = 'order_notifications';
  static const _updatesChannelId = 'seller_updates';

  /// Android channel for the loud new-order alarm.
  static const orderAlarmChannelId = 'order_alarm';

  /// A tap that arrived before the main shell existed (cold start, or while
  /// signed out); opened by [consumePendingNotification].
  Map<String, dynamic>? _pending;
  int _idSeq = 0;

  /// Strings for the OS notification. This can run before the widget tree
  /// exists, so resolve the saved app locale directly.
  AppLocalizations _strings() {
    final locale = Get.isRegistered<LocaleController>()
        ? Get.find<LocaleController>().locale
        : (Get.locale ?? PlatformDispatcher.instance.locale);
    try {
      return lookupAppLocalizations(locale);
    } catch (_) {
      return l10n;
    }
  }

  final Completer<void> _ready = Completer<void>();

  /// Completes once [init] has finished (or failed).
  Future<void> get ready => _ready.future;

  /// Runs un-awaited after runApp (AppBinding.startPush) so FCM / APNs never
  /// hold the first frame. The OS permission prompt is not shown here; the
  /// main shell asks behind an explainer (PushPermissionPrompt).
  Future<NotificationService> init() async {
    try {
      await _init();
    } finally {
      if (!_ready.isCompleted) _ready.complete();
    }
    // The shell may already be up by the time a cold-start push is read.
    consumePendingNotification();
    return this;
  }

  /// Whether the OS hasn't been asked yet (iOS, Android 13+).
  Future<bool> get permissionUndecided async {
    try {
      final settings = await _messaging.getNotificationSettings();
      return settings.authorizationStatus == AuthorizationStatus.notDetermined;
    } catch (_) {
      return false;
    }
  }

  /// Shows the OS prompt; true when notifications are allowed.
  Future<bool> requestPermission() async {
    try {
      final settings = await _messaging.requestPermission(
          alert: true, badge: true, sound: true);
      return settings.authorizationStatus == AuthorizationStatus.authorized ||
          settings.authorizationStatus == AuthorizationStatus.provisional;
    } catch (_) {
      return false;
    }
  }

  Future<void> _init() async {
    const androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    // Asked later, with context, not at launch.
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );
    await _local.initialize(
      settings: const InitializationSettings(
          android: androidSettings, iOS: iosSettings),
      onDidReceiveNotificationResponse: _onNotificationTap,
    );
    // The app is in front: a background alarm notification (Android) stops
    // and the in-app alarm takes over.
    if (Get.isRegistered<OrderAlarmService>()) {
      unawaited(Get.find<OrderAlarmService>().takeOverBackground());
    }

    final strings = _strings();
    final android = _local.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    await android?.createNotificationChannel(AndroidNotificationChannel(
      _orderChannelId,
      strings.notifChannelName,
      description: strings.notifChannelDescription,
      importance: Importance.high,
      playSound: true,
      sound: const RawResourceAndroidNotificationSound('new_order'),
    ));
    // Loud new-order alarm channel (max importance, alarm audio usage, long
    // vibration, full-screen intent allowed). Server pushes for new orders
    // should target it; `order_notifications` stays for older payloads.
    await android?.createNotificationChannel(AndroidNotificationChannel(
      orderAlarmChannelId,
      strings.alarmChannelName,
      description: strings.alarmChannelDescription,
      importance: Importance.max,
      playSound: true,
      sound: const RawResourceAndroidNotificationSound('new_order'),
      enableVibration: true,
      vibrationPattern: Int64List.fromList([0, 800, 400, 800, 400, 800]),
      audioAttributesUsage: AudioAttributesUsage.alarm,
    ));
    await android?.createNotificationChannel(AndroidNotificationChannel(
      _updatesChannelId,
      strings.notifUpdatesChannelName,
      description: strings.notifUpdatesChannelDescription,
      importance: Importance.defaultImportance,
    ));

    FirebaseMessaging.onMessage.listen(_onForegroundMessage);
    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      _tickFor(message.data);
      _open(message.data);
    });

    // Cold start from a push or a local notification: the navigator isn't
    // ready yet, so keep the target until the main shell asks for it.
    try {
      final initial = await _messaging.getInitialMessage();
      if (initial != null) _pending = Map<String, dynamic>.from(initial.data);
    } catch (_) {}
    try {
      final launch = await _local.getNotificationAppLaunchDetails();
      final payload = launch?.notificationResponse?.payload;
      if ((launch?.didNotificationLaunchApp ?? false) && payload != null) {
        _pending ??= _decodePayload(payload);
      }
    } catch (_) {}

    _messaging.onTokenRefresh.listen((token) {
      if (_loggedIn) registerToken(token);
    });
  }

  bool get _loggedIn =>
      Get.isRegistered<SessionStore>() &&
      Get.find<SessionStore>().accessToken != null;

  void _syncToken() {
    if (Get.isRegistered<SessionStore>()) {
      _api.setToken(Get.find<SessionStore>().accessToken);
    }
  }

  Future<void> registerCurrentToken() async {
    try {
      final token = await _messaging.getToken();
      if (token != null) await registerToken(token);
    } catch (_) {}
  }

  Future<void> registerToken(String token) async {
    try {
      _syncToken();
      await _api.post('/api/devices/fcm-token',
          auth: true,
          body: deviceRegistrationBody(token, locale: _localeCode()));
    } catch (_) {}
  }

  /// Unregisters this device only; the seller's other devices keep ringing.
  Future<void> clearToken() async {
    try {
      _syncToken();
      String? token;
      try {
        token = await _messaging.getToken().timeout(const Duration(seconds: 6));
      } catch (_) {}
      await _api.delete('/api/devices/fcm-token',
          auth: true, body: {if (token != null) 'fcm_token': token});
    } catch (_) {}
  }

  /// What this device tells the server: token, app, platform and language
  /// (pushes are written in it; docs/NOTIFICATIONS.md).
  @visibleForTesting
  static Map<String, dynamic> deviceRegistrationBody(String token,
          {String? locale, TargetPlatform? platform}) =>
      {
        'fcm_token': token,
        'app': 'seller',
        'platform': switch (platform ?? defaultTargetPlatform) {
          TargetPlatform.iOS || TargetPlatform.macOS => 'ios',
          _ => 'android',
        },
        if (locale != null && locale.isNotEmpty) 'locale': locale,
      };

  String? _localeCode() => Get.isRegistered<LocaleController>()
      ? Get.find<LocaleController>().locale.languageCode
      : Get.locale?.languageCode;

  // ---------------------------------------------------------------------------
  // Foreground display

  static String _type(Map<String, dynamic> data) =>
      (data['type'] ?? data['kind'] ?? '').toString();

  static bool _isNewOrder(Map<String, dynamic> data) =>
      SellerNotificationTarget.fromData(data).isNewOrder;

  /// Foreground pushes about orders refresh the dashboard / orders / an open
  /// order (SellerRealtimeBus listeners).
  void _tickFor(Map<String, dynamic> data) {
    if (!Get.isRegistered<SellerRealtimeBus>()) return;
    final bus = Get.find<SellerRealtimeBus>();
    final target = SellerNotificationTarget.fromData(data);
    if (target.isNewOrder) {
      bus.notifyNewOrder();
    } else if (target.isOrderUpdate) {
      bus.notifyOrderUpdate();
    }
    if (target.touchesProducts) bus.notifyProductsChanged();
    if (target.touchesEarnings) bus.notifyEarningsChanged();
    if (target.action == 'ticket' || target.kind.startsWith('support_ticket')) {
      bus.notifySupportChanged();
    }
    if (target.action == 'prescription' ||
        target.kind.startsWith('seller_prescription')) {
      bus.notifyPrescriptionsChanged();
    }
  }

  /// Title/body in the seller's language, rebuilt from structured data the
  /// same way the inbox does; the server's English text is the fallback.
  ({String title, String body}) _textFor(RemoteMessage message) {
    final t = _strings();
    final data = message.data;
    final number = data['order_number']?.toString();
    final amount = double.tryParse('${data['amount'] ?? data['total'] ?? ''}');
    final serverTitle = message.notification?.title;
    final serverBody = message.notification?.body ?? '';
    final type = _type(data);

    if (_isNewOrder(data)) {
      // The amount is in the order's currency: the push's own, else the
      // order's if the app has it. Without either, the server's text (it
      // formats the total itself) beats guessing the market's currency.
      final currency = _str(data['currency']) ?? _knownOrderCurrency(data);
      return (
        title: t.notifNewOrderTitle,
        body: number == null
            ? serverBody
            : amount != null && currency != null
                ? t.notifNewOrderBody(number, Money.formatIn(amount, currency))
                : _str(data['amount_label']) != null
                    ? t.notifNewOrderBody(number, _str(data['amount_label'])!)
                    : serverBody.isNotEmpty
                        ? serverBody
                        : t.notifNewOrderBodyNumber(number),
      );
    }
    final fallbackTitle =
        switch (SellerNotificationTarget.fromData(data).action) {
      'order' when type.contains('cancel') => t.notifOrderCancelledTitle,
      'order' => t.notifOrderUpdateTitle,
      'payout' => t.notifPayoutTitle,
      'review' => t.notifReviewTitle,
      _ => null,
    };
    return (
      title: serverTitle ?? fallbackTitle ?? AppConfigController.siteTitle,
      body: serverBody.isNotEmpty
          ? serverBody
          : (number != null ? t.notifNewOrderBodyNumber(number) : ''),
    );
  }

  static String? _str(Object? value) {
    final s = value?.toString().trim() ?? '';
    return s.isEmpty ? null : s;
  }

  /// The currency of an order the alarm already knows (New tab).
  static String? _knownOrderCurrency(Map<String, dynamic> data) {
    final id = int.tryParse('${data['order_id'] ?? ''}');
    if (id == null || !Get.isRegistered<OrderAlarmService>()) return null;
    return Get.find<OrderAlarmService>().orderDetails[id]?.currency;
  }

  int _nextId(RemoteMessage message) {
    final key = message.messageId;
    if (key != null && key.isNotEmpty) return key.hashCode & 0x7fffffff;
    _idSeq = (_idSeq + 1) % 1000;
    return ((DateTime.now().millisecondsSinceEpoch ~/ 1000) * 1000 + _idSeq) &
        0x7fffffff;
  }

  Future<void> _onForegroundMessage(RemoteMessage message) async {
    final data = Map<String, dynamic>.from(message.data);
    _tickFor(data);

    // Approved / rejected while waiting on the review or suspended screen:
    // re-route now instead of waiting for the next manual refresh.
    if (SellerNotificationTarget.fromData(data).isAccountChange &&
        !ShellPresence.isUp &&
        Get.currentRoute.startsWith('/onboarding')) {
      const AppSellerNotificationNavigator().toAccountStatus();
    }

    final newOrder = _isNewOrder(data);

    // Taken on another device, timed out or cancelled: stop its alarm here.
    if (isOrderClosedKind(_type(data)) &&
        Get.isRegistered<OrderAlarmService>()) {
      final orderId = int.tryParse('${data['order_id'] ?? ''}');
      if (orderId != null) Get.find<OrderAlarmService>().onOrderTaken(orderId);
    }

    // A new order that already expired (delivered late) doesn't ring.
    if (newOrder && BackgroundOrderAlarm.isExpired(data['expires_at'])) return;

    // The in-app alarm (looping sound + full-screen card) replaces the
    // one-shot banner while the app is open, unless the seller turned it off.
    if (newOrder && Get.isRegistered<OrderAlarmService>()) {
      final alarm = Get.find<OrderAlarmService>();
      final orderId = int.tryParse('${data['order_id'] ?? ''}');
      if (alarm.settings.value.enabled && orderId != null) {
        alarm.onPushedOrder(orderId);
        return;
      }
    }

    // Data-only new-order pushes still deserve an alert; other data-only
    // messages are silent refresh signals.
    if (message.notification == null && !newOrder) return;

    final text = _textFor(message);
    final strings = _strings();
    final payload =
        jsonEncode(SellerNotificationTarget.fromData(data).toPayload());

    try {
      await _local.show(
        id: _nextId(message),
        title: text.title,
        body: text.body,
        notificationDetails: newOrder
            ? NotificationDetails(
                android: AndroidNotificationDetails(
                  _orderChannelId,
                  strings.notifChannelName,
                  channelDescription: strings.notifChannelDescription,
                  importance: Importance.high,
                  priority: Priority.high,
                  sound: const RawResourceAndroidNotificationSound('new_order'),
                  playSound: true,
                ),
                iOS: const DarwinNotificationDetails(
                  sound: 'new_order.wav',
                  interruptionLevel: InterruptionLevel.timeSensitive,
                ),
              )
            : NotificationDetails(
                android: AndroidNotificationDetails(
                  _updatesChannelId,
                  strings.notifUpdatesChannelName,
                  channelDescription: strings.notifUpdatesChannelDescription,
                ),
                iOS: const DarwinNotificationDetails(),
              ),
        payload: payload,
      );
    } catch (_) {}
  }

  // ---------------------------------------------------------------------------
  // Taps

  static Map<String, dynamic>? _decodePayload(String? payload) {
    if (payload == null || payload.isEmpty) return null;
    try {
      final decoded = jsonDecode(payload);
      if (decoded is Map) return Map<String, dynamic>.from(decoded);
      if (decoded is num) return {'order_id': '$decoded'};
    } catch (_) {
      // Older payloads were the bare order id.
      if (int.tryParse(payload) != null) return {'order_id': payload};
    }
    return null;
  }

  void _onNotificationTap(NotificationResponse response) {
    final data = _decodePayload(response.payload);
    if (data != null) _open(data);
  }

  /// True once the seller is signed in and sitting in (or above) the main
  /// shell, i.e. it's safe to push a detail page.
  /// The shell may be under another page, including Profile → Documents
  /// (an `/onboarding` route), so ask the shell rather than the route name.
  bool get _shellReady {
    if (!_loggedIn) return false;
    if (!ShellPresence.isUp) return false;
    final route = Get.currentRoute;
    if (route == AppRoutes.splash || route.startsWith('/auth')) return false;
    return Get.key.currentState != null;
  }

  void _open(Map<String, dynamic> data) {
    if (!_shellReady) {
      _pending = data;
      return;
    }
    _navigate(data);
  }

  /// Opens a notification tapped before the shell was ready. Called by the
  /// main shell after its first frame.
  void consumePendingNotification() {
    final data = _pending;
    if (data == null || !_shellReady) return;
    _pending = null;
    _navigate(data);
  }

  /// A tapped push: its inbox copy is marked read, then it opens what it is
  /// about (the inbox when this build doesn't know the target).
  void _navigate(Map<String, dynamic> data) {
    final target = SellerNotificationTarget.fromData(data);
    final id = target.notificationId;
    if (id != null) {
      _syncToken();
      _api.post('/api/notifications/$id/read', auth: true).ignore();
    }
    // Campaign pushes: report the open (fire-and-forget, idempotent server-side).
    final opened = target.openedReport;
    if (opened != null) {
      _syncToken();
      _api.post('/api/notifications/opened', auth: true, body: opened).ignore();
    }
    SellerNotificationRouter(const AppSellerNotificationNavigator())
        .route(target, fallbackToInbox: true);
  }
}
