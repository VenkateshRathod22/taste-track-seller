import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'package:rapidmart_ui/rapidmart_ui.dart';

import 'core/auth/firebase_auth_bootstrap.dart';
import 'core/bindings/app_binding.dart';
import 'core/config/app_config_controller.dart';
import 'core/i18n/l10n.dart';
import 'core/i18n/locale_controller.dart';
import 'core/notifications/notification_service.dart';
import 'core/routes/app_pages.dart';
import 'core/theme/theme_controller.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
  await FirebaseAuthBootstrap.configure();
  // Also applies the saved appearance (RapidBrand brightness + status bar)
  // before the first frame.
  await AppBinding.init();
  // Set before runApp so the first frame already renders in the saved
  // language and direction.
  Get.locale = Get.find<LocaleController>().locale;
  runApp(RapidMartSellerApp(
    initialThemeMode: Get.find<ThemeController>().themeMode,
  ));
  unawaited(AppBinding.startPush());
}

class RapidMartSellerApp extends StatelessWidget {
  const RapidMartSellerApp({super.key, required this.initialThemeMode});

  final ThemeMode initialThemeMode;

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      // The operator's brand from /api/bootstrap, not a compiled-in name.
      onGenerateTitle: (context) =>
          context.l10n.uiAppTitle(AppConfigController.siteTitle),
      debugShowCheckedModeBanner: false,
      theme: RapidTheme.light(),
      darkTheme: RapidTheme.dark(),
      themeMode: initialThemeMode,
      locale: Get.locale,
      fallbackLocale: RapidLanguages.fallback.locale,
      supportedLocales: RapidLanguages.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      initialRoute: AppPages.initial,
      getPages: AppPages.routes,
    );
  }
}
