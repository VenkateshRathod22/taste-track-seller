import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

/// Something the phone must allow for the new-order alarm to be heard.
enum AlarmReadinessItem {
  /// Notifications allowed for the app (else no new-order push shows).
  notifications,

  /// The `order_alarm` channel isn't muted or blocked (Android).
  alarmChannel,

  /// Exempt from battery optimisation, so Doze doesn't delay the push
  /// (Android).
  battery,

  /// Full-screen alerts allowed (Android 14+ can revoke them).
  fullScreen,
}

class AlarmReadinessCheck {
  const AlarmReadinessCheck(this.item, {required this.ok});

  final AlarmReadinessItem item;
  final bool ok;
}

/// The phone's readiness for the alarm. Built by [AlarmReadiness.check];
/// the rules live in [evaluate] so they can be tested without a device.
class AlarmReadinessReport {
  const AlarmReadinessReport(this.checks);

  final List<AlarmReadinessCheck> checks;

  List<AlarmReadinessCheck> get problems =>
      checks.where((c) => !c.ok).toList(growable: false);

  bool get allOk => checks.every((c) => c.ok);

  bool isOk(AlarmReadinessItem item) =>
      checks.where((c) => c.item == item).every((c) => c.ok);

  /// Null inputs mean "can't tell" and are left out (no false alarms).
  /// [channelStatus] is `ok`, `muted`, `blocked` or `unknown` (not created
  /// yet: the app creates it on start, so that's not a problem).
  static AlarmReadinessReport evaluate({
    required bool isAndroid,
    bool? notificationsAllowed,
    String? channelStatus,
    bool? batteryExempt,
    bool? fullScreenAllowed,
  }) {
    return AlarmReadinessReport([
      if (notificationsAllowed != null)
        AlarmReadinessCheck(AlarmReadinessItem.notifications,
            ok: notificationsAllowed),
      if (isAndroid &&
          notificationsAllowed != false &&
          (channelStatus == 'muted' ||
              channelStatus == 'blocked' ||
              channelStatus == 'ok'))
        AlarmReadinessCheck(AlarmReadinessItem.alarmChannel,
            ok: channelStatus == 'ok'),
      if (isAndroid && batteryExempt != null)
        AlarmReadinessCheck(AlarmReadinessItem.battery, ok: batteryExempt),
      if (isAndroid && fullScreenAllowed != null)
        AlarmReadinessCheck(AlarmReadinessItem.fullScreen,
            ok: fullScreenAllowed),
    ]);
  }
}

/// Reads and fixes the phone settings in [AlarmReadinessReport]. Never
/// prompts on its own: [fix] runs from a seller tap.
class AlarmReadiness {
  static const _channel = MethodChannel('rapidmart/seller_device');

  static bool get _android =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  Future<AlarmReadinessReport> check() async {
    final notifications = await _notificationsAllowed();
    String? channel;
    bool? battery;
    bool? fullScreen;
    if (_android) {
      channel =
          await _call<String>('channelStatus', {'channel': 'order_alarm'});
      battery = await _call<bool>('isIgnoringBatteryOptimizations');
      fullScreen = await _call<bool>('canUseFullScreenIntent');
    }
    return AlarmReadinessReport.evaluate(
      isAndroid: _android,
      notificationsAllowed: notifications,
      channelStatus: channel,
      batteryExempt: battery,
      fullScreenAllowed: fullScreen,
    );
  }

  /// Whether the battery exemption is still missing (Android only; false
  /// when it can't be told).
  Future<bool> needsBatteryExemption() async {
    if (!_android) return false;
    return await _call<bool>('isIgnoringBatteryOptimizations') == false;
  }

  Future<void> fix(AlarmReadinessItem item) async {
    try {
      switch (item) {
        case AlarmReadinessItem.notifications:
          final settings = await FirebaseMessaging.instance
              .requestPermission(alert: true, badge: true, sound: true);
          if (settings.authorizationStatus == AuthorizationStatus.denied) {
            await _openNotificationSettings();
          }
        case AlarmReadinessItem.alarmChannel:
          if (await _call<bool>(
                  'openChannelSettings', {'channel': 'order_alarm'}) !=
              true) {
            await _openNotificationSettings();
          }
        case AlarmReadinessItem.battery:
          await _call<bool>('requestIgnoreBatteryOptimizations');
        case AlarmReadinessItem.fullScreen:
          await _call<bool>('openFullScreenIntentSettings');
      }
    } catch (error) {
      debugPrint('alarm readiness fix $item: $error');
    }
  }

  Future<bool?> _notificationsAllowed() async {
    try {
      final settings =
          await FirebaseMessaging.instance.getNotificationSettings();
      return switch (settings.authorizationStatus) {
        AuthorizationStatus.authorized ||
        AuthorizationStatus.provisional =>
          true,
        AuthorizationStatus.denied => false,
        // Not asked yet: the shell's explainer asks.
        AuthorizationStatus.notDetermined => null,
      };
    } catch (_) {
      return null;
    }
  }

  Future<void> _openNotificationSettings() async {
    if (_android && await _call<bool>('openNotificationSettings') == true) {
      return;
    }
    try {
      await FlutterLocalNotificationsPlugin()
          .resolvePlatformSpecificImplementation<
              IOSFlutterLocalNotificationsPlugin>()
          ?.openAppNotificationSettings();
    } catch (_) {}
  }

  static Future<T?> _call<T>(String method,
      [Map<String, Object?>? args]) async {
    try {
      return await _channel.invokeMethod<T>(method, args);
    } catch (_) {
      return null;
    }
  }
}
