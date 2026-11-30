import 'dart:async';
import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

import '../config/app_config_controller.dart';
import '../i18n/l10n.dart';
import '../models/auth_user.dart';
import '../models/phone_verification_session.dart';
import '../models/seller_onboarding.dart';
import '../network/api_client.dart';
import '../network/api_exception.dart';
import '../network/token_renewal.dart';
import '../notifications/notification_service.dart';
import '../realtime/seller_realtime_service.dart';
import 'firebase_auth_service.dart';
import 'session_store.dart';

class AuthRepository extends GetxController {
  AuthRepository({
    required SessionStore sessionStore,
    ApiClient? apiClient,
    FirebaseAuthService? firebaseAuth,
  })  : _sessionStore = sessionStore,
        _api = apiClient ?? ApiClient(token: sessionStore.accessToken),
        _firebaseAuth = firebaseAuth ?? FirebaseAuthService();

  final SessionStore _sessionStore;
  final ApiClient _api;
  final FirebaseAuthService _firebaseAuth;

  bool get onboardingComplete => _sessionStore.onboardingComplete;
  String? get accessToken => _sessionStore.accessToken;
  AuthUser? get user => _sessionStore.user;
  bool get isLoggedIn => accessToken != null && user != null;

  Future<void> markOnboardingComplete() async {
    await _sessionStore.setOnboardingComplete(true);
    update();
  }

  /// [onLateSignIn] / [onLateError] report an Android SMS auto-verify that
  /// lands after the code screen is already showing.
  Future<PhoneVerificationResult> startPhoneVerification({
    required String phoneDigits,
    required String countryCode,
    int? forceResendingToken,
    void Function(AuthUser user)? onLateSignIn,
    void Function(Object error)? onLateError,
  }) async {
    final result = await _firebaseAuth.startPhoneVerification(
      phoneDigits: phoneDigits,
      countryCode: countryCode,
      forceResendingToken: forceResendingToken,
      onLateAutoVerified: () async {
        try {
          final user = await _exchangeFirebaseToken();
          onLateSignIn?.call(user);
        } catch (error) {
          onLateError?.call(error);
        }
      },
      onLateAutoVerifyFailed: onLateError,
    );

    if (result.autoVerified) {
      final authUser = await _exchangeFirebaseToken();
      return PhoneVerificationResult.completed(authUser);
    }

    return result;
  }

  Future<AuthUser> confirmPhoneVerification({
    required String verificationId,
    required String smsCode,
  }) async {
    await _firebaseAuth.confirmPhoneCode(
      verificationId: verificationId,
      smsCode: smsCode,
    );
    return _exchangeFirebaseToken();
  }

  Future<AuthUser> signInWithGoogle() async {
    await _firebaseAuth.signInWithGoogle();
    return _exchangeFirebaseToken();
  }

  Future<AuthUser> signInWithApple() async {
    final fullName = await _firebaseAuth.signInWithApple();
    return _exchangeFirebaseToken(displayName: fullName);
  }

  bool get appleSignInAvailable => FirebaseAuthService.appleSignInAvailable;

  /// Re-authentication before deleting the account; see
  /// [FirebaseAuthService.startReauthentication].
  Future<PhoneVerificationSession?> startReauthentication() =>
      _firebaseAuth.startReauthentication();

  Future<void> confirmReauthentication({
    required String verificationId,
    required String smsCode,
  }) =>
      _firebaseAuth.confirmPhoneReauth(
          verificationId: verificationId, smsCode: smsCode);

  Future<String> freshIdToken() => _firebaseAuth.getIdToken(forceRefresh: true);

  /// [displayName]: the name Apple shares once, on the first authorisation.
  Future<AuthUser> _exchangeFirebaseToken({String? displayName}) async {
    try {
      final idToken = await _firebaseAuth.getIdToken(forceRefresh: true);
      final response = await _api.post(
        '/api/auth/firebase',
        body: {
          'id_token': idToken,
          'device_name': _deviceName(),
          'role': 'seller',
          if (displayName != null && displayName.isNotEmpty)
            'display_name': displayName,
        },
      );

      final data = response['data'] as Map<String, dynamic>;
      final token = data['access_token'] as String;
      final userJson =
          Map<String, dynamic>.from(data['user'] as Map<String, dynamic>)
            ..['is_new_user'] = data['is_new_user'] ?? false;
      final authUser = AuthUser.fromJson(userJson);

      _api.setToken(token);
      await _sessionStore.saveSession(token: token, user: authUser);
      update();

      if (Get.isRegistered<AppConfigController>()) {
        await Get.find<AppConfigController>().refresh();
      }

      try {
        if (Get.isRegistered<NotificationService>()) {
          await Get.find<NotificationService>().registerCurrentToken();
        }
      } catch (_) {}

      return authUser;
    } catch (error) {
      // Drop the Firebase session so the user can retry with another number.
      try {
        await _firebaseAuth.signOut();
      } catch (_) {}
      rethrow;
    }
  }

  /// Firebase errors that say "try again later" rather than "this user can't
  /// sign in": renewal is deferred and the session kept.
  static const _transientFirebaseCodes = {
    'network-request-failed',
    'too-many-requests',
    'internal-error',
    'unknown',
  };

  /// True while [logout] runs: its clean-up calls may 401 on a dead token,
  /// and that must not mint a new one behind the sign-out.
  bool _loggingOut = false;

  /// Silent renewal after a 401 (installed as [ApiClient.tokenRenewal] by
  /// `SessionGuard`): trades a fresh Firebase ID token for a new API token
  /// with the same payload sign-in uses. Same account, same role; nothing
  /// else about the session changes, and Firebase stays signed in.
  ///
  /// Returns the new token, or null when the seller has to sign in again (no
  /// Firebase user, Firebase refused, the server refused). Banned / wrong-role
  /// answers are routed through [ApiClient.onAccountGate] first so the seller
  /// sees why. Throws [TokenRenewalDeferred] when it can't tell right now
  /// (offline, 5xx, throttled), so the session survives.
  Future<String?> renewSession(String staleToken) async {
    if (_loggingOut || accessToken == null) return null;

    final String idToken;
    try {
      idToken = await _firebaseAuth.getIdToken(forceRefresh: true);
    } on FirebaseAuthException catch (error) {
      if (_transientFirebaseCodes.contains(error.code)) {
        throw TokenRenewalDeferred(error);
      }
      return null;
    }

    final Map<String, dynamic> response;
    try {
      response = await _api.post(
        '/api/auth/firebase',
        body: {
          'id_token': idToken,
          'device_name': _deviceName(),
          'role': 'seller',
        },
      );
    } on ApiException catch (error) {
      final status = error.statusCode ?? 0;
      if (status == 429 || status >= 500) throw TokenRenewalDeferred(error);
      final code = error.code;
      if (code == 'account_banned' || code == 'wrong_role') {
        ApiClient.onAccountGate?.call(code!);
      }
      return null;
    } catch (error) {
      // No answer at all (offline, timeout).
      throw TokenRenewalDeferred(error);
    }

    final data = response['data'];
    if (data is! Map) return null;
    final token = data['access_token'];
    final userJson = data['user'];
    if (token is! String || token.isEmpty || userJson is! Map) return null;
    final fresh = AuthUser.fromJson(Map<String, dynamic>.from(userJson));

    // Signed out (or into another account) while this was in flight: the
    // new token belongs to nobody — don't resurrect the old session, and
    // don't let the waiting requests retry as someone else.
    if (_loggingOut || accessToken == null) return null;
    if (accessToken != staleToken) {
      throw const TokenRenewalDeferred(StaleSessionToken());
    }
    final previous = user;
    if (previous != null && previous.id != fresh.id) return null;

    _api.setToken(token);
    await _sessionStore.saveSession(
      token: token,
      // `is_new_user` only comes from the first sign-in; keep it.
      user: fresh.copyWith(isNewUser: previous?.isNewUser ?? false),
    );
    update();

    // Same as after a sign-in: tie this device's push token to the session.
    if (Get.isRegistered<NotificationService>()) {
      unawaited(Get.find<NotificationService>().registerCurrentToken());
    }
    return token;
  }

  /// `/auth/me` doesn't carry `is_new_user`, so the flag from sign-in is
  /// kept until the account step saves a profile — a restart right after
  /// OTP still resumes at "create account".
  Future<AuthUser> refreshUser() async {
    final response = await _api.get('/api/auth/me', auth: true);
    final authUser = AuthUser.fromJson(response['data'] as Map<String, dynamic>)
        .copyWith(isNewUser: _sessionStore.user?.isNewUser ?? false);
    await _sessionStore.saveUser(authUser);
    update();
    return authUser;
  }

  Future<AuthUser> updateProfile({
    String? name,
    String? email,
    String? avatar,
  }) async {
    final body = <String, dynamic>{
      if (name != null) 'name': name,
      if (email != null) 'email': email,
      if (avatar != null) 'avatar': avatar,
    };

    final response = await _api.patch('/api/profile', auth: true, body: body);
    final authUser =
        AuthUser.fromJson(response['data'] as Map<String, dynamic>);
    await _sessionStore.saveUser(authUser);
    update();
    return authUser;
  }

  Future<SellerOnboarding> fetchOnboarding() async {
    final response = await _api.get('/api/seller/onboarding', auth: true);
    return SellerOnboarding.fromJson(response['data'] as Map<String, dynamic>);
  }

  Future<SellerOnboarding> updateSellerProfile(
      Map<String, dynamic> body) async {
    final response =
        await _api.patch('/api/seller/profile', auth: true, body: body);
    return SellerOnboarding.fromJson(response['data'] as Map<String, dynamic>);
  }

  Future<SellerOnboarding> uploadDocument({
    required String type,
    required String fileUrl,
  }) async {
    final response = await _api.post(
      '/api/seller/documents',
      auth: true,
      body: {'type': type, 'file_url': fileUrl},
    );
    return SellerOnboarding.fromJson(response['data'] as Map<String, dynamic>);
  }

  Future<SellerOnboarding> saveBankAccount({
    required String accountHolder,
    required String bankName,
    required String accountNumber,
    String? routingNumber,
  }) async {
    final response = await _api.post(
      '/api/seller/bank-account',
      auth: true,
      body: {
        'account_holder': accountHolder,
        'bank_name': bankName,
        'account_number': accountNumber,
        if (routingNumber != null && routingNumber.isNotEmpty)
          'routing_number': routingNumber,
      },
    );
    return SellerOnboarding.fromJson(response['data'] as Map<String, dynamic>);
  }

  Future<SellerOnboarding> submitOnboarding() async {
    final response =
        await _api.post('/api/seller/onboarding/submit', auth: true);
    return SellerOnboarding.fromJson(response['data'] as Map<String, dynamic>);
  }

  /// Store settings (`PATCH /api/seller/store`): only sent keys change, an
  /// explicit null clears.
  Future<SellerOnboarding> updateStore(Map<String, dynamic> body) async {
    final response =
        await _api.patch('/api/seller/store', auth: true, body: body);
    return SellerOnboarding.fromJson(response['data'] as Map<String, dynamic>);
  }

  /// Withdraws the store's open zone change request.
  Future<SellerOnboarding> cancelZoneChange() async {
    final response =
        await _api.delete('/api/seller/store/zone-change', auth: true);
    return SellerOnboarding.fromJson(response['data'] as Map<String, dynamic>);
  }

  /// Categories a seller may pick: active ones in the store's [module].
  Future<List<CatalogCategory>> fetchCategories({String? module}) async {
    final response = await _api.get(
      '/api/categories',
      query: {if (module != null && module.isNotEmpty) 'module': module},
    );
    final data = response['data'];
    if (data is! List) return const [];
    return data
        .map((e) =>
            CatalogCategory.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList(growable: false);
  }

  /// The server already rejected the token (401/banned): drop everything
  /// local without calling it again.
  Future<void> clearStaleSession() async {
    if (Get.isRegistered<SellerRealtimeService>()) {
      unawaited(Get.find<SellerRealtimeService>().stop());
    }
    await _deleteLocalPushToken();
    try {
      await _firebaseAuth.signOut();
    } catch (_) {}
    _api.setToken(null);
    await _sessionStore.clearSession();
    update();
  }

  Future<void> logout() async {
    _loggingOut = true;
    try {
      await _logout();
    } finally {
      _loggingOut = false;
    }
  }

  Future<void> _logout() async {
    // Close the live feed first: its channels were granted to this seller.
    try {
      if (Get.isRegistered<SellerRealtimeService>()) {
        await Get.find<SellerRealtimeService>().stop();
      }
    } catch (_) {}

    try {
      if (Get.isRegistered<NotificationService>()) {
        await Get.find<NotificationService>()
            .clearToken()
            .timeout(const Duration(seconds: 8));
      }
    } catch (_) {}

    try {
      await _api.delete('/api/auth/logout', auth: true);
    } catch (_) {}

    // Even if the server never heard about the logout (offline), retire this
    // device's push token so the next seller on it doesn't get our orders.
    await _deleteLocalPushToken();

    try {
      await _firebaseAuth.signOut();
    } catch (_) {}
    _api.setToken(null);
    await _sessionStore.clearSession();
    update();
  }

  Future<void> _deleteLocalPushToken() async {
    try {
      await FirebaseMessaging.instance
          .deleteToken()
          .timeout(const Duration(seconds: 5));
    } catch (_) {}
    // Order alerts for the previous seller shouldn't stay in the tray.
    try {
      await FlutterLocalNotificationsPlugin().cancelAll();
    } catch (_) {}
  }

  String _deviceName() {
    if (Platform.isIOS) return 'seller-ios';
    if (Platform.isAndroid) return 'seller-android';
    return 'seller-app';
  }

  String mapAuthError(Object error) {
    final t = l10n;
    if (error is SignInWithAppleAuthorizationException &&
        error.code == AuthorizationErrorCode.canceled) {
      return t.authSignInCancelled;
    }

    if (error is FirebaseAuthException) {
      return switch (error.code) {
        'invalid-phone-number' => t.authInvalidPhone,
        'invalid-verification-code' => t.authInvalidCode,
        'session-expired' => t.authCodeExpired,
        'too-many-requests' => t.authTooManyRequests,
        'sign_in_cancelled' => t.authSignInCancelled,
        'network-request-failed' => t.common2Offline,
        'account-exists-with-different-credential' =>
          t.authAccountExistsDifferentCredential,
        'no-user' || 'no-token' => t.authSessionInvalid,
        'requires-recent-login' => t.accountDeleteReauthNeeded,
        // Setup problems: sellers get a plain message, developers keep the
        // fix-it hint in debug builds.
        'internal-error' => kDebugMode
            ? 'Could not start phone verification. Do a full app rebuild after '
                'Info.plist changes. On simulator, add a test number in Firebase and '
                'run with --dart-define=FIREBASE_AUTH_TESTING=true. Real SMS needs '
                'Blaze billing.'
            : _firebaseMessage(error, t.authVerificationUnavailable),
        'missing-client-identifier' => kDebugMode
            ? 'Firebase iOS config is incomplete. Enable Google sign-in in Firebase '
                'and re-download GoogleService-Info.plist.'
            : _firebaseMessage(error, t.authSignInUnavailable),
        'captcha-check-failed' => kDebugMode
            ? 'Phone verification check failed. Confirm URL schemes in Info.plist '
                'and re-download GoogleService-Info.plist from Firebase.'
            : _firebaseMessage(error, t.authVerificationUnavailable),
        // Anything else: Firebase's own sentence, so the real cause shows.
        _ => _firebaseMessage(error, t.authFailed),
      };
    }
    if (error is FirebaseException) {
      return _firebaseMessage(error, t.authFailed);
    }
    if (error is PlatformException) {
      final message = error.message?.trim();
      if (message != null && message.isNotEmpty) return message;
    }

    if (error is ApiException) {
      switch (error.code) {
        case 'wrong_role':
          return switch (error.data['account_role']?.toString()) {
            'customer' => t.authPhoneUsedByCustomer,
            'delivery' => t.authPhoneUsedByDelivery,
            _ => t.authPhoneDifferentAccountType,
          };
        case 'account_banned':
          return t.authAccountBanned;
        case 'phone_in_use':
          return t.authPhoneInUseOtherAccount;
        case 'email_in_use':
          return t.authEmailInUseOtherAccount;
      }
    }

    return friendlyError(error);
  }

  static String _firebaseMessage(FirebaseException error, String fallback) {
    final message = error.message?.trim();
    return message == null || message.isEmpty ? fallback : message;
  }
}
