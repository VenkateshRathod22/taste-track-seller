import 'dart:convert';
import 'dart:ui';

import 'package:get/get.dart';
import 'package:rapidmart_ui/rapidmart_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../auth/session_store.dart';
import '../config/app_config_controller.dart';

/// The seller's language. A device preference, so signing out keeps it.
class LocaleController extends GetxController {
  LocaleController({required SessionStore session, SharedPreferences? prefs})
      : _session = session,
        _prefs = prefs;

  final SessionStore _session;

  /// Only used to read a cached `/api/bootstrap` for the operator's default
  /// language before [AppConfigController] exists (see `AppBinding.init`).
  final SharedPreferences? _prefs;

  late final Rx<RapidLanguage> _language = _initial().obs;

  RapidLanguage get language => _language.value;
  Locale get locale => _language.value.locale;

  /// Priority: the seller's own saved choice; then the device locale, if
  /// it's one we ship; then the operator's default language from a cached
  /// bootstrap (set before this runs on a prior launch); then English.
  RapidLanguage _initial() {
    final saved = _session.languageCode;
    if (saved != null) return RapidLanguages.byCode(saved);

    final deviceCode = PlatformDispatcher.instance.locale.languageCode;
    for (final language in RapidLanguages.supported) {
      if (language.code == deviceCode) return language;
    }

    final backendDefault = _cachedBackendDefaultCode();
    if (backendDefault != null) {
      for (final language in RapidLanguages.supported) {
        if (language.code == backendDefault) return language;
      }
    }

    return RapidLanguages.fallback;
  }

  /// Reads the `is_default` language straight out of the last cached
  /// bootstrap JSON — [AppConfigController] hasn't been created yet when
  /// this runs (see `AppBinding.init`), so this avoids depending on it.
  String? _cachedBackendDefaultCode() {
    final raw = _prefs?.getString(AppConfigController.cacheKey);
    if (raw == null) return null;
    try {
      final cached = jsonDecode(raw) as Map<String, dynamic>;
      final languages = cached['languages'];
      if (languages is! List) return null;
      for (final entry in languages) {
        if (entry is Map && entry['is_default'] == true) {
          final code = entry['code'];
          if (code is String && code.isNotEmpty) return code;
        }
      }
    } catch (_) {
      // Malformed cache — fall through to the default.
    }
    return null;
  }

  Future<void> setLanguage(RapidLanguage next) async {
    if (next.code == _language.value.code) return;
    _language.value = next;
    await _session.setLanguageCode(next.code);
    // Awaited so callers can show feedback already in the new language.
    await Get.updateLocale(next.locale);
    // Server copy (branding, categories) follows Accept-Language.
    if (Get.isRegistered<AppConfigController>()) {
      Get.find<AppConfigController>().refresh();
    }
  }
}
