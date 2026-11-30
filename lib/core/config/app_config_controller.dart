import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../auth/session_store.dart';
import '../network/seller_api.dart';
import 'app_bootstrap.dart';

/// Owns the seller's market (currency format, country) and the operator's
/// branding (name, support contacts). Hydrated from cache before the first
/// frame, refreshed in the background and after sign-in so prices follow
/// the market the store belongs to.
class AppConfigController extends GetxService {
  AppConfigController(this._prefs) {
    final raw = _prefs.getString(cacheKey);
    if (raw != null) {
      try {
        _apply(jsonDecode(raw) as Map<String, dynamic>);
      } catch (_) {}
    }
  }

  final SharedPreferences _prefs;

  /// Public so [LocaleController] can read the operator's default language
  /// straight out of the cached bootstrap JSON — it resolves the seller's
  /// starting language before this controller exists (see `AppBinding.init`).
  static const cacheKey = 'app_bootstrap';
  final _market = MarketInfo.fallback.obs;
  final _branding = const AppBranding().obs;
  final _languages = <BootstrapLanguage>[].obs;

  MarketInfo get market => _market.value;
  AppBranding get branding => _branding.value;

  /// Languages the operator enabled, from `/api/bootstrap`'s `languages`
  /// array. Empty until the first bootstrap (or when the backend hasn't set
  /// any up yet) — callers should treat that as "no restriction" and offer
  /// every bundled language rather than none.
  List<BootstrapLanguage> get enabledLanguages => _languages;

  /// Operator name for copy like "{app} Seller", safe before DI is ready.
  static String get siteTitle => Get.isRegistered<AppConfigController>()
      ? Get.find<AppConfigController>().branding.siteTitle
      : AppBranding.defaultSiteTitle;

  static MarketInfo get currentMarket => Get.isRegistered<AppConfigController>()
      ? Get.find<AppConfigController>().market
      : MarketInfo.fallback;

  void _apply(Map<String, dynamic> data) {
    _market.value = MarketInfo.fromBootstrap(data);
    _branding.value = AppBranding.fromBootstrap(data);
    _languages.value = BootstrapLanguage.listFromBootstrap(data);
  }

  Future<void> refresh() async {
    try {
      final signedIn = Get.isRegistered<SessionStore>() &&
          Get.find<SessionStore>().accessToken != null;
      final response =
          await SellerApi.client.get('/api/bootstrap', auth: signedIn);
      final data = Map<String, dynamic>.from(response['data'] as Map);
      _apply(data);
      await _prefs.setString(cacheKey, jsonEncode(data));
    } catch (error) {
      debugPrint('bootstrap refresh failed: $error');
    }
  }
}
