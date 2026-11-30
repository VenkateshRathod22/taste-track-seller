import 'dart:async';
import 'dart:ui' show Locale;

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../l10n/generated/app_localizations.dart';
import '../auth/session_store.dart';
import 'alarm_settings.dart';

/// Push kinds that mean "this order no longer waits for the shop": taken on
/// another device (accepted / rejected), closed by the server (timed out,
/// cancelled), or cancelled by the customer. They stop the alarm for it.
const orderClosedKinds = {
  'order_taken',
  'order_closed',
  'seller_order_taken',
  'seller_order_closed',
  'seller_order_cancelled',
};

bool isOrderClosedKind(String kind) => orderClosedKinds.contains(kind);

/// The new-order alarm while the app is not in front (Android).
///
/// The in-app alarm (looping sound + card) stops when the app goes to the
/// background. Instead, one *insistent* notification on the `order_alarm`
/// channel repeats the alarm sound until the seller opens it, swipes it,
/// taps Silence, or [timeout] passes. It carries a full-screen intent, so a
/// locked phone lights up with it (where Android allows full-screen intents).
///
/// Lock-screen safe: the text is generic ("New order — open the app"), never
/// the order number, amount or customer. The app's activity doesn't show
/// over the lock screen; the seller unlocks to see the order.
///
/// Posted from the FCM background isolate for a new-order push, or by the
/// app itself when it goes to the background with orders still ringing.
/// Cancelled when the app comes back to the front (the in-app alarm takes
/// over), and when an "order taken / closed" push leaves nothing ringing.
///
/// iOS has no equivalent: an app can't loop a sound in the background
/// without the `audio` background mode. There the server's push plays the
/// alarm sound once as a time-sensitive notification (docs/NOTIFICATIONS.md).
abstract final class BackgroundOrderAlarm {
  /// One notification for all waiting orders.
  static const notificationId = 731001;
  static const channelId = 'order_alarm';

  /// The ringing stops on its own after this long (the order is still in
  /// the New tab and the server may time it out anyway).
  static const timeout = Duration(minutes: 3);

  static const _kRinging = 'bg_alarm_ringing_ids';
  static const _kClosed = 'bg_alarm_closed_ids';

  /// FLAG_INSISTENT: the sound repeats until the notification is handled.
  static const _flagInsistent = 4;

  static bool get supported =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  // ------------------------------------------------------------- isolate

  /// Entry from the FCM background handler. Returns quickly for pushes that
  /// aren't about the alarm.
  static Future<void> handleBackgroundPush(Map<String, dynamic> data) async {
    if (!supported) return;
    final kind = (data['type'] ?? data['kind'] ?? '').toString();
    final orderId = int.tryParse('${data['order_id'] ?? ''}');
    if (orderId == null) return;
    final isNew = kind == 'seller_new_order' || kind == 'new_order';
    if (!isNew && !isOrderClosedKind(kind)) return;

    final prefs = await SharedPreferences.getInstance();
    await prefs.reload();
    final plugin = FlutterLocalNotificationsPlugin();
    await _initPlugin(plugin);

    if (isNew) {
      if (SessionStore.tokenIn(prefs) == null) return;
      if (!AlarmSettings.read(prefs).enabled) return;
      if (isExpired(data['expires_at'])) return;
      final closed = _ids(prefs, _kClosed);
      if (closed.contains(orderId)) return;
      final ringing = _ids(prefs, _kRinging)..add(orderId);
      await _saveIds(prefs, _kRinging, ringing);
      await _post(plugin, prefs, newest: orderId);
      // The server's own (one-shot) notification for the same order shows
      // the order number on the lock screen; ours replaces it.
      await _removeServerCopies(plugin);
      unawaited(Future.delayed(const Duration(milliseconds: 1500),
          () => _removeServerCopies(plugin)));
      await Future.delayed(const Duration(milliseconds: 1600));
    } else {
      final ringing = _ids(prefs, _kRinging)..remove(orderId);
      await _saveIds(prefs, _kRinging, ringing);
      final closed = _ids(prefs, _kClosed)..add(orderId);
      await _saveIds(
          prefs,
          _kClosed,
          closed.length > 50
              ? closed.toList().sublist(closed.length - 50).toSet()
              : closed);
      if (ringing.isEmpty) await _cancel(plugin);
    }
  }

  /// True when an `expires_at` (ISO 8601) is in the past: the push arrived
  /// too late to still be worth an alarm.
  static bool isExpired(Object? expiresAt, {DateTime? now}) {
    final raw = expiresAt?.toString() ?? '';
    if (raw.isEmpty) return false;
    final at = DateTime.tryParse(raw);
    if (at == null) return false;
    return at.isBefore(now ?? DateTime.now());
  }

  // ----------------------------------------------------------- main app

  /// The app went to the background with [orderIds] still ringing in it.
  static Future<void> handOver(
      FlutterLocalNotificationsPlugin plugin, Iterable<int> orderIds) async {
    if (!supported) return;
    final ids = orderIds.toSet();
    if (ids.isEmpty) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.reload();
      await _saveIds(prefs, _kRinging, _ids(prefs, _kRinging)..addAll(ids));
      await _post(plugin, prefs, newest: ids.reduce((a, b) => a > b ? a : b));
    } catch (_) {}
  }

  /// The app is in front again (or started): stop the notification and
  /// return what happened meanwhile. `closed` are orders taken or cancelled
  /// elsewhere while the app was away; they must not ring in the app.
  static Future<({Set<int> ringing, Set<int> closed})> takeOver(
      FlutterLocalNotificationsPlugin plugin) async {
    if (!supported) return (ringing: <int>{}, closed: <int>{});
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.reload();
      final ringing = _ids(prefs, _kRinging);
      final closed = _ids(prefs, _kClosed);
      await prefs.remove(_kRinging);
      await prefs.remove(_kClosed);
      await _cancel(plugin);
      return (ringing: ringing, closed: closed);
    } catch (_) {
      return (ringing: <int>{}, closed: <int>{});
    }
  }

  /// Signed out / alarm turned off: stop and forget.
  static Future<void> clear(FlutterLocalNotificationsPlugin plugin) async {
    if (!supported) return;
    await takeOver(plugin);
  }

  // ------------------------------------------------------------ helpers

  static Future<void> _initPlugin(
      FlutterLocalNotificationsPlugin plugin) async {
    try {
      await plugin.initialize(
        settings: const InitializationSettings(
          android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        ),
      );
    } catch (_) {}
  }

  static AppLocalizations _strings(SharedPreferences prefs) {
    final code = SessionStore.languageIn(prefs) ??
        PlatformDispatcher.instance.locale.languageCode;
    try {
      return lookupAppLocalizations(Locale(code));
    } catch (_) {
      return lookupAppLocalizations(const Locale('en'));
    }
  }

  static Future<void> _post(
      FlutterLocalNotificationsPlugin plugin, SharedPreferences prefs,
      {required int newest}) async {
    final t = _strings(prefs);
    try {
      await plugin.show(
        id: notificationId,
        title: t.alarmBgTitle,
        body: t.alarmBgBody,
        notificationDetails: NotificationDetails(
          android: AndroidNotificationDetails(
            channelId,
            t.alarmChannelName,
            channelDescription: t.alarmChannelDescription,
            importance: Importance.max,
            priority: Priority.max,
            category: AndroidNotificationCategory.alarm,
            fullScreenIntent: true,
            // Generic text only, so showing it on the lock screen is safe.
            visibility: NotificationVisibility.public,
            audioAttributesUsage: AudioAttributesUsage.alarm,
            sound: const RawResourceAndroidNotificationSound('new_order'),
            playSound: true,
            enableVibration: true,
            vibrationPattern: Int64List.fromList([0, 800, 400, 800, 400, 800]),
            additionalFlags: Int32List.fromList([_flagInsistent]),
            timeoutAfter: timeout.inMilliseconds,
            autoCancel: true,
            actions: [
              AndroidNotificationAction('open', t.alarmOpenOrder,
                  showsUserInterface: true),
              AndroidNotificationAction('silence', t.alarmSilence),
            ],
          ),
        ),
        // Opens the newest order; the in-app card lists any others.
        payload:
            '{"type":"seller_new_order","order_id":"$newest","target":{"action":"order","ref":"$newest"}}',
      );
    } catch (_) {}
  }

  /// Removes the server-rendered new-order notification(s) FCM posted on
  /// the alarm channel (they carry order details and ring only once).
  static Future<void> _removeServerCopies(
      FlutterLocalNotificationsPlugin plugin) async {
    try {
      final android = plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();
      final active = await android?.getActiveNotifications() ?? const [];
      for (final n in active) {
        if (n.channelId != channelId || n.id == notificationId) continue;
        if (n.id != null) await android?.cancel(id: n.id!, tag: n.tag);
      }
    } catch (_) {}
  }

  static Future<void> _cancel(FlutterLocalNotificationsPlugin plugin) async {
    try {
      await plugin.cancel(id: notificationId);
    } catch (_) {}
  }

  static Set<int> _ids(SharedPreferences prefs, String key) =>
      (prefs.getStringList(key) ?? const [])
          .map(int.tryParse)
          .whereType<int>()
          .toSet();

  static Future<void> _saveIds(
          SharedPreferences prefs, String key, Set<int> ids) =>
      prefs.setStringList(key, ids.map((id) => '$id').toList());
}
