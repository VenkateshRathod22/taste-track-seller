import 'dart:async';
import 'dart:convert';
import 'dart:io' show Platform;
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

import '../i18n/l10n.dart';
import '../models/phone_verification_session.dart';

class FirebaseAuthService {
  FirebaseAuthService({FirebaseAuth? auth, GoogleSignIn? googleSignIn})
      : _auth = auth ?? FirebaseAuth.instance,
        _googleSignIn = googleSignIn ?? GoogleSignIn();

  final FirebaseAuth _auth;
  final GoogleSignIn _googleSignIn;

  /// Sign in with Apple only works natively on Apple platforms; on Android
  /// the button is hidden rather than failing with a raw error.
  static bool get appleSignInAvailable =>
      !kIsWeb && (Platform.isIOS || Platform.isMacOS);

  /// [onLateAutoVerified] fires when Android verifies the SMS on its own
  /// after the code screen is already showing (the returned future has
  /// completed with a session by then); the Firebase user is signed in.
  Future<PhoneVerificationResult> startPhoneVerification({
    required String phoneDigits,
    required String countryCode,
    int? forceResendingToken,
    void Function()? onLateAutoVerified,
    void Function(Object error)? onLateAutoVerifyFailed,
  }) async {
    final phoneE164 = '+$countryCode$phoneDigits';
    final completer = Completer<PhoneVerificationResult>();

    await _auth.verifyPhoneNumber(
      phoneNumber: phoneE164,
      forceResendingToken: forceResendingToken,
      timeout: const Duration(seconds: 60),
      verificationCompleted: (credential) async {
        try {
          await _auth.signInWithCredential(credential);
          if (!completer.isCompleted) {
            completer.complete(const PhoneVerificationResult.autoVerified());
          } else {
            onLateAutoVerified?.call();
          }
        } catch (error) {
          if (!completer.isCompleted) {
            completer.completeError(error);
          } else {
            onLateAutoVerifyFailed?.call(error);
          }
        }
      },
      verificationFailed: (error) {
        if (!completer.isCompleted) {
          completer.completeError(
            FirebaseAuthException(
              code: error.code,
              message: error.message ?? l10n.authPhoneVerificationFailed,
            ),
          );
        }
      },
      codeSent: (verificationId, resendToken) {
        if (!completer.isCompleted) {
          completer.complete(
            PhoneVerificationResult.session(
              PhoneVerificationSession(
                verificationId: verificationId,
                phoneE164: phoneE164,
                phoneMasked: _maskPhone(phoneE164),
                resendToken: resendToken,
              ),
            ),
          );
        }
      },
      codeAutoRetrievalTimeout: (_) {},
    );

    return completer.future;
  }

  Future<void> confirmPhoneCode({
    required String verificationId,
    required String smsCode,
  }) async {
    final credential = PhoneAuthProvider.credential(
      verificationId: verificationId,
      smsCode: smsCode,
    );
    await _auth.signInWithCredential(credential);
  }

  Future<void> signInWithGoogle() async {
    if (kIsWeb) {
      final provider = GoogleAuthProvider();
      await _auth.signInWithPopup(provider);
      return;
    }

    final googleUser = await _googleSignIn.signIn();
    if (googleUser == null) {
      throw FirebaseAuthException(
        code: 'sign_in_cancelled',
        message: l10n.authGoogleCancelled,
      );
    }

    final googleAuth = await googleUser.authentication;
    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );
    await _auth.signInWithCredential(credential);
  }

  /// Returns the full name Apple shares on the FIRST authorisation only, so
  /// the caller can send it to the server (Apple ID tokens carry no name).
  Future<String?> signInWithApple() async {
    final (credential, fullName) = await _appleCredential();
    final result = await _auth.signInWithCredential(credential);
    final user = result.user;
    if (fullName != null && user != null && (user.displayName ?? '').isEmpty) {
      try {
        await user.updateDisplayName(fullName);
      } catch (_) {}
    }
    return fullName;
  }

  Future<(AuthCredential, String?)> _appleCredential() async {
    final rawNonce = _generateNonce();
    final nonce = _sha256ofString(rawNonce);

    final appleCredential = await SignInWithApple.getAppleIDCredential(
      scopes: [
        AppleIDAuthorizationScopes.email,
        AppleIDAuthorizationScopes.fullName,
      ],
      nonce: nonce,
    );

    final oauthCredential = OAuthProvider('apple.com').credential(
      idToken: appleCredential.identityToken,
      rawNonce: rawNonce,
    );

    final name = [appleCredential.givenName, appleCredential.familyName]
        .map((part) => part?.trim() ?? '')
        .where((part) => part.isNotEmpty)
        .join(' ');
    return (oauthCredential as AuthCredential, name.isEmpty ? null : name);
  }

  /// "Prove it's you" before deleting the account. Phone accounts get an SMS
  /// session to confirm with [confirmPhoneReauth]; Google / Apple accounts
  /// re-authenticate in their own sheet and get null.
  Future<PhoneVerificationSession?> startReauthentication() async {
    final user = _auth.currentUser;
    if (user == null) {
      throw FirebaseAuthException(
          code: 'no-user', message: l10n.authSessionInvalid);
    }
    final providers = user.providerData.map((p) => p.providerId).toSet();

    if (providers.contains('google.com') && !kIsWeb) {
      final googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        throw FirebaseAuthException(
            code: 'sign_in_cancelled', message: l10n.authGoogleCancelled);
      }
      final googleAuth = await googleUser.authentication;
      await user.reauthenticateWithCredential(GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      ));
      return null;
    }
    if (providers.contains('apple.com') && appleSignInAvailable) {
      final (credential, _) = await _appleCredential();
      await user.reauthenticateWithCredential(credential);
      return null;
    }

    final phone = user.phoneNumber;
    if (phone == null || phone.isEmpty) {
      throw FirebaseAuthException(code: 'requires-recent-login');
    }
    final completer = Completer<PhoneVerificationSession?>();
    await _auth.verifyPhoneNumber(
      phoneNumber: phone,
      timeout: const Duration(seconds: 60),
      verificationCompleted: (credential) async {
        try {
          await user.reauthenticateWithCredential(credential);
          if (!completer.isCompleted) completer.complete(null);
        } catch (error) {
          if (!completer.isCompleted) completer.completeError(error);
        }
      },
      verificationFailed: (error) {
        if (!completer.isCompleted) completer.completeError(error);
      },
      codeSent: (verificationId, resendToken) {
        if (!completer.isCompleted) {
          completer.complete(PhoneVerificationSession(
            verificationId: verificationId,
            phoneE164: phone,
            phoneMasked: _maskPhone(phone),
            resendToken: resendToken,
          ));
        }
      },
      codeAutoRetrievalTimeout: (_) {},
    );
    return completer.future;
  }

  Future<void> confirmPhoneReauth({
    required String verificationId,
    required String smsCode,
  }) async {
    final user = _auth.currentUser;
    if (user == null) {
      throw FirebaseAuthException(
          code: 'no-user', message: l10n.authSessionInvalid);
    }
    await user.reauthenticateWithCredential(PhoneAuthProvider.credential(
        verificationId: verificationId, smsCode: smsCode));
  }

  Future<String> getIdToken({bool forceRefresh = false}) async {
    final user = _auth.currentUser;
    if (user == null) {
      throw FirebaseAuthException(
        code: 'no-user',
        message: l10n.authSessionInvalid,
      );
    }

    final token = await user.getIdToken(forceRefresh);
    if (token == null || token.isEmpty) {
      throw FirebaseAuthException(
        code: 'no-token',
        message: l10n.authSessionInvalid,
      );
    }

    return token;
  }

  /// Never throws; each half on its own so one failure can't leave the
  /// other signed in (and the next Google tap shows the chooser again).
  Future<void> signOut() async {
    try {
      await _auth.signOut();
    } catch (_) {}
    try {
      await _googleSignIn.signOut();
    } catch (_) {}
  }

  String _maskPhone(String phone) {
    final digits = phone.replaceAll(RegExp(r'\D'), '');
    if (digits.length < 4) return phone;
    return '+* *** *** ${digits.substring(digits.length - 4)}';
  }

  String _generateNonce([int length = 32]) {
    const charset =
        '0123456789ABCDEFGHIJKLMNOPQRSTUVXYZabcdefghijklmnopqrstuvwxyz-._';
    final random = Random.secure();
    return List.generate(
      length,
      (_) => charset[random.nextInt(charset.length)],
    ).join();
  }

  String _sha256ofString(String input) {
    final bytes = utf8.encode(input);
    return sha256.convert(bytes).toString();
  }
}
