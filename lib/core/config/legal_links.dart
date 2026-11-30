import 'package:rapidmart_ui/rapidmart_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../i18n/l10n.dart';
import 'api_config.dart';

/// The operator's public legal pages, served by the same backend as the API
/// at `/{slug}` (see `routes/web.php` there).
abstract final class LegalLinks {
  static const terms = 'terms';
  static const privacy = 'privacy';

  /// The public site shares the API's origin; any path prefix on the API
  /// base is not part of the web routes, so only the origin is kept.
  static Uri page(String slug) {
    final base = Uri.parse(ApiConfig.baseUrl);
    return Uri(
      scheme: base.scheme,
      host: base.host,
      port: base.hasPort ? base.port : null,
      path: '/$slug',
    );
  }

  static Future<void> open(String slug) =>
      openUri(page(slug), mode: LaunchMode.inAppBrowserView);

  /// Opens a web page, `mailto:` or `tel:` link; tells the seller when the
  /// device has nothing that can handle it.
  static Future<void> openUri(
    Uri uri, {
    LaunchMode mode = LaunchMode.externalApplication,
  }) async {
    var opened = false;
    try {
      opened = await launchUrl(uri, mode: mode);
    } catch (_) {}
    if (!opened) {
      final shown = uri.scheme == 'mailto' || uri.scheme == 'tel'
          ? uri.path
          : uri.toString();
      RapidToast.error(l10n.common2CannotOpen('\u2066$shown\u2069'));
    }
  }
}
