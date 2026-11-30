import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../alarm/order_alarm_service.dart';
import '../auth/auth_repository.dart';
import '../auth/session_guard.dart';
import '../auth/session_store.dart';
import '../config/app_config_controller.dart';
import '../i18n/locale_controller.dart';
import '../notifications/notification_service.dart';
import '../realtime/seller_realtime_service.dart';
import '../theme/theme_controller.dart';

class AppBinding {
  const AppBinding._();

  static Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final sessionStore = SessionStore(prefs);

    Get.put<SessionStore>(sessionStore, permanent: true);
    Get.put<LocaleController>(
      LocaleController(session: sessionStore, prefs: prefs),
      permanent: true,
    );
    Get.put<ThemeController>(
      ThemeController(session: sessionStore),
      permanent: true,
    );
    Get.put<AppConfigController>(AppConfigController(prefs), permanent: true)
        .refresh();
    Get.put<AuthRepository>(
      AuthRepository(sessionStore: sessionStore),
      permanent: true,
    );
    SessionGuard.install();
    Get.put<SellerRealtimeBus>(SellerRealtimeBus(), permanent: true);
    // Before notifications, so a new-order push can start the alarm.
    Get.put<OrderAlarmService>(OrderAlarmService(prefs), permanent: true);
    // Live order feed (docs/REALTIME.md); opened by the main shell.
    Get.put<SellerRealtimeService>(
        SellerRealtimeService(sessionStore: sessionStore),
        permanent: true);
    // Registered now, started by [startPush] after runApp so FCM / APNs
    // never hold the first frame.
    Get.put<NotificationService>(NotificationService(), permanent: true);
  }

  /// Called un-awaited right after runApp. The permission prompt comes
  /// later, from the main shell (PushPermissionPrompt).
  static Future<void> startPush() async {
    try {
      final notifications = Get.find<NotificationService>();
      await notifications.init();
      if (Get.find<SessionStore>().accessToken != null) {
        await notifications.registerCurrentToken();
      }
    } catch (_) {
      // Push is optional: a simulator without APNs must still run the app.
    }
  }
}
