import 'dart:async';
import 'dart:developer';

import 'package:circle_flags/circle_flags.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/auth/auth_repository.dart';
import '../../../core/config/app_config_controller.dart';
import '../../../core/i18n/l10n.dart';
import '../../../core/models/auth_user.dart';
import '../../../core/models/phone_verification_session.dart';
import '../../../core/money/money.dart';
import '../../../core/navigation/app_nav.dart';
import '../../../core/theme/seller_colors.dart';
import '../widgets/onboarding_widgets.dart';

class PhoneAuthController extends GetxController {
  static const resendCooldown = 60;

  final phone = TextEditingController();
  final otpCode = ''.obs;
  final stage = 'phone'.obs; // phone | otp
  final isLoading = false.obs;
  final errorMessage = ''.obs;
  final infoMessage = ''.obs;
  final phoneMasked = ''.obs;
  final resendSeconds = 0.obs;
  late final Rx<Country> selectedCountry =
      (Country.tryParse(_marketCountry) ?? Country.parse('IN')).obs;

  PhoneVerificationSession? _session;
  Timer? _resendTimer;
  bool _signedIn = false;

  AuthRepository get _auth => Get.find<AuthRepository>();

  /// The store's market country (or the device region before bootstrap).
  String get _marketCountry => AppConfigController.currentMarket.countryCode;

  /// Digits only, Arabic-Indic digits accepted, national trunk "0" dropped
  /// (the country code replaces it in E.164).
  String get phoneDigits => Money.normalizeDigits(phone.text)
      .replaceAll(RegExp(r'\D'), '')
      .replaceFirst(RegExp(r'^0+'), '');

  bool get isValidPhone {
    final digits = phoneDigits;
    if (digits.isEmpty) return false;
    final market = AppConfigController.currentMarket;
    final code = selectedCountry.value.countryCode;
    if (market.phoneDigits != null && code == market.marketCountryCode) {
      return digits.length == market.phoneDigits;
    }
    if (_isUsOrCa) return digits.length == 10;
    return digits.length >= 6 && digits.length <= 15;
  }

  bool get _isUsOrCa {
    final code = selectedCountry.value.countryCode;
    return code == 'US' || code == 'CA';
  }

  String get phoneHint {
    if (_isUsOrCa) return '(555) 018 2394';
    return selectedCountry.value.example;
  }

  /// Localized country name when country_picker's translations are
  /// registered, otherwise its English name.
  String get _countryName {
    final country = selectedCountry.value;
    final context = Get.context;
    return (context == null ? null : country.getTranslatedName(context)) ??
        country.name;
  }

  void pickCountry(BuildContext context) {
    final favorites = <String>{
      _marketCountry,
      selectedCountry.value.countryCode,
    }.toList();
    showCountryPicker(
      context: context,
      showPhoneCode: true,
      favorite: favorites,
      customFlagBuilder: (country) => CircleFlag(
        country.countryCode.toLowerCase(),
        size: 24,
      ),
      countryListTheme: CountryListThemeData(
        bottomSheetHeight: MediaQuery.sizeOf(context).height * 0.85,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        backgroundColor: SellerColors.surface,
        textStyle: sellerText(size: 15, weight: FontWeight.w600),
        searchTextStyle: sellerText(size: 15, weight: FontWeight.w500),
        inputDecoration: InputDecoration(
          hintText: context.l10n.onbSearchCountry,
          filled: true,
          fillColor: SellerColors.field,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
      onSelect: (country) {
        selectedCountry.value = country;
        errorMessage.value = '';
      },
    );
  }

  Future<void> continueWithPhone() async {
    FocusManager.instance.primaryFocus?.unfocus();
    if (isLoading.value) return;
    if (!isValidPhone) {
      errorMessage.value = l10n.onbInvalidPhoneForCountry(_countryName);
      return;
    }

    isLoading.value = true;
    errorMessage.value = '';
    infoMessage.value = '';

    try {
      final result = await _auth.startPhoneVerification(
        phoneDigits: phoneDigits,
        countryCode: selectedCountry.value.phoneCode,
        onLateSignIn: _onLateSignIn,
        onLateError: _onLateError,
      );
      if (result.isCompleted && result.user != null) {
        await _completeSignIn(result.user!);
        return;
      }
      _session = result.session;
      phoneMasked.value = _session?.phoneMasked ?? '';
      otpCode.value = '';
      stage.value = 'otp';
      _startResendCountdown();
    } catch (error) {
      errorMessage.value = _auth.mapAuthError(error);
    } finally {
      isLoading.value = false;
    }
  }

  /// Sends a new SMS with Firebase's resend token (same verification).
  Future<void> resendCode() async {
    final session = _session;
    if (session == null || resendSeconds.value > 0 || isLoading.value) return;

    isLoading.value = true;
    errorMessage.value = '';
    infoMessage.value = '';
    try {
      final result = await _auth.startPhoneVerification(
        phoneDigits: phoneDigits,
        countryCode: selectedCountry.value.phoneCode,
        forceResendingToken: session.resendToken,
        onLateSignIn: _onLateSignIn,
        onLateError: _onLateError,
      );
      if (result.isCompleted && result.user != null) {
        await _completeSignIn(result.user!);
        return;
      }
      if (result.session != null) {
        _session = result.session;
        phoneMasked.value = result.session!.phoneMasked;
      }
      infoMessage.value = l10n.onbOtpResent;
      _startResendCountdown();
    } catch (error) {
      errorMessage.value = _auth.mapAuthError(error);
    } finally {
      isLoading.value = false;
    }
  }

  void _startResendCountdown() {
    _resendTimer?.cancel();
    resendSeconds.value = resendCooldown;
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (resendSeconds.value <= 1) {
        resendSeconds.value = 0;
        timer.cancel();
      } else {
        resendSeconds.value--;
      }
    });
  }

  /// Android verified the SMS by itself while the code screen was open.
  void _onLateSignIn(AuthUser user) {
    if (isClosed || _signedIn) return;
    _completeSignIn(user);
  }

  void _onLateError(Object error) {
    if (isClosed || _signedIn) return;
    errorMessage.value = _auth.mapAuthError(error);
  }

  Future<void> _completeSignIn(AuthUser user) async {
    if (_signedIn) return;
    _signedIn = true;
    _resendTimer?.cancel();
    await AppNav.routeAfterAuth(user);
  }

  void backToPhone() {
    _resendTimer?.cancel();
    resendSeconds.value = 0;
    otpCode.value = '';
    stage.value = 'phone';
    errorMessage.value = '';
    infoMessage.value = '';
  }

  Future<void> verifyOtp() async {
    FocusManager.instance.primaryFocus?.unfocus();
    if (isLoading.value || _signedIn) return;
    final session = _session;
    final code = Money.normalizeDigits(otpCode.value);
    if (session == null || code.length != 6) {
      errorMessage.value = l10n.onbEnterOtp;
      return;
    }

    log("----Call  verifyOtp ---");
    isLoading.value = true;
    errorMessage.value = '';
    infoMessage.value = '';

    try {
      final user = await _auth.confirmPhoneVerification(
        verificationId: session.verificationId,
        smsCode: code,
      );
      await _completeSignIn(user);
    } catch (error) {
      if (!_signedIn) errorMessage.value = _auth.mapAuthError(error);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> continueWithGoogle() => _social(_auth.signInWithGoogle);

  Future<void> continueWithApple() => _social(_auth.signInWithApple);

  Future<void> _social(Future<AuthUser> Function() signIn) async {
    FocusManager.instance.primaryFocus?.unfocus();
    if (isLoading.value) return;
    isLoading.value = true;
    errorMessage.value = '';
    try {
      final user = await signIn();
      await _completeSignIn(user);
    } catch (error) {
      errorMessage.value = _auth.mapAuthError(error);
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    _resendTimer?.cancel();
    phone.dispose();
    super.onClose();
  }
}
