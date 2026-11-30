import 'dart:ui' show PlatformDispatcher;

/// One entry of `GET /api/bootstrap`'s `languages` array — the languages the
/// operator has enabled for this market. Absent/empty means the backend
/// hasn't opted in yet, so callers should fall back to every bundled
/// language rather than showing none.
class BootstrapLanguage {
  const BootstrapLanguage({
    required this.code,
    required this.name,
    required this.native,
    required this.isRtl,
    required this.isDefault,
  });

  final String code;
  final String name;
  final String native;
  final bool isRtl;
  final bool isDefault;

  factory BootstrapLanguage.fromJson(Map<String, dynamic> json) {
    return BootstrapLanguage(
      code: (json['code'] as String? ?? '').trim(),
      name: (json['name'] as String? ?? '').trim(),
      native: (json['native'] as String? ?? '').trim(),
      isRtl: json['dir'] == 'rtl',
      isDefault: json['is_default'] == true,
    );
  }

  /// Parses `data['languages']`, skipping entries without a code. Returns an
  /// empty list (not a throw) for a missing/malformed field.
  static List<BootstrapLanguage> listFromBootstrap(Map<String, dynamic> data) {
    final raw = data['languages'];
    if (raw is! List) return const [];
    return raw
        .whereType<Map>()
        .map((e) => BootstrapLanguage.fromJson(Map<String, dynamic>.from(e)))
        .where((l) => l.code.isNotEmpty)
        .toList(growable: false);
  }
}

/// The market the seller's store belongs to, from `GET /api/bootstrap`:
/// currency format, phone rules and country.
class MarketInfo {
  const MarketInfo({
    required this.currencySymbol,
    this.currencyCode = 'USD',
    this.symbolSuffix = false,
    this.decimals = 2,
    this.thousandsSeparator = ',',
    this.decimalSeparator = '.',
    this.phonePrefix,
    this.phoneDigits,
    this.marketCountryCode,
    this.distanceUnit = 'km',
    this.supportEmail,
    this.supportPhone,
  });

  static const fallback = MarketInfo(currencySymbol: r'$');

  final String currencySymbol;
  final String currencyCode;
  final bool symbolSuffix;
  final int decimals;
  final String thousandsSeparator;
  final String decimalSeparator;
  final String? phonePrefix;
  final int? phoneDigits;

  /// ISO 3166-1 alpha-2 from the server; null until bootstrap has loaded.
  final String? marketCountryCode;
  final String distanceUnit;
  final String? supportEmail;
  final String? supportPhone;

  /// The market's country, else the device region — the default for phone
  /// pickers and address search before the seller has chosen anything.
  String get countryCode {
    final market = marketCountryCode?.trim().toUpperCase();
    if (market != null && market.length == 2) return market;
    final device = PlatformDispatcher.instance.locale.countryCode;
    if (device != null && device.length == 2) return device.toUpperCase();
    return 'US';
  }

  factory MarketInfo.fromBootstrap(Map<String, dynamic> data) {
    final market =
        Map<String, dynamic>.from(data['market'] as Map? ?? const {});
    final currency =
        Map<String, dynamic>.from(market['currency'] as Map? ?? const {});
    final phone =
        Map<String, dynamic>.from(market['phone'] as Map? ?? const {});
    final branding = AppBranding.fromBootstrap(data);
    return MarketInfo(
      currencySymbol: currency['symbol'] as String? ?? r'$',
      currencyCode: currency['code'] as String? ?? 'USD',
      symbolSuffix: currency['position'] == 'suffix',
      decimals: (currency['decimals'] as num?)?.toInt() ?? 2,
      thousandsSeparator: currency['thousands_separator'] as String? ?? ',',
      decimalSeparator: currency['decimal_separator'] as String? ?? '.',
      phonePrefix: phone['prefix'] as String?,
      phoneDigits: (phone['digits'] as num?)?.toInt(),
      marketCountryCode: market['country_code'] as String?,
      distanceUnit: market['distance_unit'] as String? ?? 'km',
      supportEmail: branding.supportEmail,
      supportPhone: branding.supportPhone,
    );
  }
}

/// The operator's brand from `GET /api/bootstrap` → `branding`. The app
/// shows this name instead of a compiled-in one.
class AppBranding {
  const AppBranding({
    this.siteTitle = defaultSiteTitle,
    this.supportEmail,
    this.supportPhone,
    this.logoUrl,
    this.logoDarkUrl,
    this.logoMarkUrl,
    this.faviconUrl,
  });

  /// Only until the first bootstrap response is cached.
  static const defaultSiteTitle = 'Taste Track';

  final String siteTitle;
  final String? supportEmail;
  final String? supportPhone;

  /// Operator's uploaded logos (absolute URLs), null when none uploaded.
  /// [logoUrl] is for light backgrounds; [logoDarkUrl] is only set when a
  /// separate dark-background logo exists — use [logoFor] to pick one.
  final String? logoUrl;
  final String? logoDarkUrl;

  /// Square icon/mark.
  final String? logoMarkUrl;

  /// Web only; parsed for completeness.
  final String? faviconUrl;

  /// The logo to draw on a dark ([onDark]) or light background: the dark
  /// variant falls back to the regular logo when none was uploaded.
  String? logoFor({required bool onDark}) =>
      onDark ? (logoDarkUrl ?? logoUrl) : logoUrl;

  factory AppBranding.fromBootstrap(Map<String, dynamic> data) {
    final branding =
        Map<String, dynamic>.from(data['branding'] as Map? ?? const {});
    return AppBranding(
      siteTitle: _blankToNull(branding['site_title']) ?? defaultSiteTitle,
      supportEmail: _blankToNull(branding['support_email']),
      supportPhone: _blankToNull(branding['support_phone']),
      logoUrl: _stringOrNull(branding['logo_url']),
      logoDarkUrl: _stringOrNull(branding['logo_dark_url']),
      logoMarkUrl: _stringOrNull(branding['logo_mark_url']),
      faviconUrl: _stringOrNull(branding['favicon_url']),
    );
  }

  static String? _blankToNull(Object? value) {
    final text = value?.toString().trim() ?? '';
    return text.isEmpty ? null : text;
  }

  /// Only a non-empty string counts — anything else (null, numbers, maps
  /// from a malformed payload) means "not uploaded".
  static String? _stringOrNull(Object? value) {
    if (value is! String) return null;
    final text = value.trim();
    return text.isEmpty ? null : text;
  }
}
