import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/auth_user.dart';

class SessionStore {
  SessionStore(this._prefs);

  final SharedPreferences _prefs;

  static const _onboardingKey = 'onboarding_complete';
  static const _tokenKey = 'access_token';
  static const _userKey = 'auth_user';
  static const _deliveryLabelKey = 'delivery_label';
  static const _zoneKey = 'delivery_zone';
  static const _languageKey = 'language_code';
  static const _themeKey = 'theme_mode';

  /// The saved access token / language straight from [prefs], for code
  /// that runs without the app's services (the FCM background isolate).
  static String? tokenIn(SharedPreferences prefs) => prefs.getString(_tokenKey);

  static String? languageIn(SharedPreferences prefs) =>
      prefs.getString(_languageKey);

  /// Device preference, so it survives sign-out.
  String? get languageCode => _prefs.getString(_languageKey);

  Future<void> setLanguageCode(String code) async {
    await _prefs.setString(_languageKey, code);
  }

  /// 'system' | 'light' | 'dark'. Device preference, survives sign-out.
  String? get themeMode => _prefs.getString(_themeKey);

  Future<void> setThemeMode(String value) async {
    await _prefs.setString(_themeKey, value);
  }

  bool get onboardingComplete => _prefs.getBool(_onboardingKey) ?? false;

  Future<void> setOnboardingComplete(bool value) async {
    await _prefs.setBool(_onboardingKey, value);
  }

  String? get accessToken => _prefs.getString(_tokenKey);

  AuthUser? get user {
    final raw = _prefs.getString(_userKey);
    if (raw == null) return null;
    try {
      return AuthUser.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  String? get deliveryLabel => _prefs.getString(_deliveryLabelKey);

  Map<String, dynamic>? get zoneJson {
    final raw = _prefs.getString(_zoneKey);
    if (raw == null) return null;
    return jsonDecode(raw) as Map<String, dynamic>;
  }

  Future<void> saveSession(
      {required String token, required AuthUser user}) async {
    await _prefs.setString(_tokenKey, token);
    await _prefs.setString(_userKey, jsonEncode(user.toJson()));
  }

  Future<void> saveUser(AuthUser user) async {
    await _prefs.setString(_userKey, jsonEncode(user.toJson()));
  }

  /// Everything tied to the signed-in seller. Language and theme stay.
  Future<void> clearSession() async {
    await _prefs.remove(_tokenKey);
    await _prefs.remove(_onboardingKey);
    await _prefs.remove(_userKey);
    await _prefs.remove(_deliveryLabelKey);
    await _prefs.remove(_zoneKey);
  }

  Future<void> saveDeliveryLabel(String label) async {
    await _prefs.setString(_deliveryLabelKey, label);
  }

  Future<void> saveZone(Map<String, dynamic>? zone) async {
    if (zone == null) {
      await _prefs.remove(_zoneKey);
      return;
    }
    await _prefs.setString(_zoneKey, jsonEncode(zone));
  }
}
