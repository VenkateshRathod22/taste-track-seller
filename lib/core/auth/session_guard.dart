import 'package:get/get.dart';
import 'package:rapidmart_ui/rapidmart_ui.dart';

import '../bindings/main_binding.dart';
import '../i18n/l10n.dart';
import '../navigation/app_nav.dart';
import '../network/api_client.dart';
import '../network/token_renewal.dart';
import '../routes/app_routes.dart';
import 'auth_repository.dart';

/// App-wide reactions to the session going away or the seller account
/// changing state, wired into [ApiClient] at boot.
///
/// - 401 on any authenticated call → silent token renewal + one retry; if
///   renewal fails, clear the session and every seller-scoped controller,
///   back to phone sign-in.
/// - 403 `seller_not_approved` → back into onboarding / Under review.
/// - 403 `seller_suspended` → the Suspended screen.
/// - 403 `account_banned` / `wrong_role` → signed out with a reason.
abstract final class SessionGuard {
  static bool _signingOut = false;
  static bool _routingGate = false;

  static const _onboardingRoutes = {
    AppRoutes.splash,
    AppRoutes.phoneAuth,
    AppRoutes.createAccount,
    AppRoutes.businessDetails,
    AppRoutes.documents,
    AppRoutes.underReview,
    AppRoutes.suspended,
  };

  static void install() {
    ApiClient.onUnauthorized = () => handleUnauthorized();
    ApiClient.onAccountGate = (code) => handleAccountGate(code);
    // An expired token is first renewed silently through Firebase and the
    // request retried once; only a failed renewal reaches onUnauthorized.
    ApiClient.tokenRenewal = TokenRenewal(
      renew: (stale) async => await _auth?.renewSession(stale),
      currentToken: () => _auth?.accessToken,
    );
  }

  static AuthRepository? get _auth =>
      Get.isRegistered<AuthRepository>() ? Get.find<AuthRepository>() : null;

  /// The seller tapped "Sign out" (or the account was banned).
  static Future<void> signOut({String? message}) async {
    if (_signingOut) return;
    _signingOut = true;
    try {
      await _auth?.logout();
      _leaveToPhoneAuth(message);
    } finally {
      _signingOut = false;
    }
  }

  /// The server no longer accepts our token.
  static Future<void> handleUnauthorized() async {
    final auth = _auth;
    if (_signingOut || auth == null || auth.accessToken == null) return;
    _signingOut = true;
    try {
      await auth.clearStaleSession();
      _leaveToPhoneAuth(l10n.authSessionExpired);
    } finally {
      _signingOut = false;
    }
  }

  static Future<void> handleAccountGate(String code) async {
    switch (code) {
      case 'account_banned' || 'wrong_role':
        final auth = _auth;
        if (_signingOut || auth == null || auth.accessToken == null) return;
        _signingOut = true;
        try {
          // The token is useless now; don't call logout endpoints that will
          // be refused again.
          await auth.clearStaleSession();
          _leaveToPhoneAuth(code == 'account_banned'
              ? l10n.authAccountBanned
              : l10n.authPhoneDifferentAccountType);
        } finally {
          _signingOut = false;
        }
      case 'seller_suspended':
        if (Get.currentRoute == AppRoutes.suspended) return;
        AppNav.toSuspended();
        MainBinding.reset();
      case 'seller_not_approved':
        if (_routingGate || _onboardingRoutes.contains(Get.currentRoute)) {
          return;
        }
        _routingGate = true;
        try {
          await AppNav.routeFromOnboarding(clearStack: true);
          MainBinding.reset();
        } finally {
          _routingGate = false;
        }
    }
  }

  static void _leaveToPhoneAuth(String? message) {
    Get.offAllNamed(AppRoutes.phoneAuth);
    MainBinding.reset();
    if (message != null && message.isNotEmpty) {
      RapidToast.info(message);
    }
  }
}
