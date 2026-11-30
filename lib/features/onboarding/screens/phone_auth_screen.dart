import 'package:circle_flags/circle_flags.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';
import 'package:rapidmart_ui/rapidmart_ui.dart' show RapidBrandLogo;

import '../../../core/auth/firebase_auth_service.dart';
import '../../../core/config/app_config_controller.dart';
import '../../../core/i18n/l10n.dart';
import '../../../core/theme/seller_colors.dart';
import '../../../core/widgets/brand_logo.dart';
import '../controllers/phone_auth_controller.dart';
import '../widgets/onboarding_widgets.dart';

class PhoneAuthScreen extends GetView<PhoneAuthController> {
  const PhoneAuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SellerColors.overlayOnPrimary,
      child: Scaffold(
        backgroundColor: SellerColors.primary,
        body: Obx(() {
          final otp = controller.stage.value == 'otp';
          return Column(
            children: [
              Expanded(child: otp ? _otpHero(context) : _phoneHero(context)),
              _authCard(context, otp),
            ],
          );
        }),
      ),
    );
  }

  // sellerText drops tracking and adds an Arabic font in Arabic.
  TextStyle _heroTitle(BuildContext context) => sellerText(
        size: 30,
        weight: FontWeight.w800,
        height: 1.1,
        letterSpacing: -0.025 * 30,
        color: SellerColors.onPrimary,
      );

  TextStyle _heroBody() => sellerText(
        size: 14.5,
        height: 1.5,
        weight: FontWeight.w500,
        color: SellerColors.onPrimary.withValues(alpha: 0.85),
      );

  Widget _watermark(double top) {
    return PositionedDirectional(
      end: -90,
      top: top - 50,
      child: Text(
        // The operator's initial, not a compiled-in brand letter.
        AppConfigController.siteTitle.characters.first.toUpperCase(),
        style: sellerText(
          size: 320,
          weight: FontWeight.w800,
          height: 1,
          letterSpacing: -0.06 * 320,
          color: SellerColors.onPrimary.withValues(alpha: 0.08),
        ),
      ),
    );
  }

  Widget _phoneHero(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    return LayoutBuilder(
      builder: (context, constraints) {
        return Stack(
          clipBehavior: Clip.hardEdge,
          children: [
            _watermark(top),
            SingleChildScrollView(
              physics: const NeverScrollableScrollPhysics(),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Padding(
                  padding: EdgeInsets.fromLTRB(28, top + 8, 28, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 24),
                      BrandLogo(
                        height: 44,
                        onDark: true,
                        alignment: AlignmentDirectional.centerStart,
                        fallback: Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            color: SellerColors.onPrimary,
                            borderRadius: BorderRadius.circular(17),
                          ),
                          child: Center(
                            child: PhosphorIcon(
                              PhosphorIconsFill.storefront,
                              size: 30,
                              color: SellerColors.primary,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                          height: (constraints.maxHeight - top - 220)
                              .clamp(16.0, 120.0)),
                      Text(
                          context.l10n.onbPhoneHeroTitleBrand(
                              AppConfigController.siteTitle),
                          style: _heroTitle(context)),
                      const SizedBox(height: 10),
                      Text(
                        context.l10n.onbPhoneHeroBody,
                        style: _heroBody(),
                      ),
                      const SizedBox(height: 26),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _otpHero(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    return LayoutBuilder(
      builder: (context, constraints) {
        return Stack(
          clipBehavior: Clip.hardEdge,
          children: [
            _watermark(top),
            SingleChildScrollView(
              physics: const NeverScrollableScrollPhysics(),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Padding(
                  padding: EdgeInsets.fromLTRB(28, top + 8, 28, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 16),
                      IconButton(
                        padding: EdgeInsets.zero,
                        constraints:
                            const BoxConstraints(minWidth: 40, minHeight: 40),
                        onPressed: controller.backToPhone,
                        tooltip: context.l10n.commonBack,
                        icon: PhosphorIcon(
                          context.isRtl
                              ? PhosphorIconsBold.arrowRight
                              : PhosphorIconsBold.arrowLeft,
                          color: SellerColors.onPrimary,
                          size: 22,
                        ),
                      ),
                      SizedBox(
                          height: (constraints.maxHeight - top - 200)
                              .clamp(16.0, 120.0)),
                      Text(context.l10n.onbOtpHeroTitle,
                          style: _heroTitle(context)),
                      const SizedBox(height: 10),
                      Text(
                        // Isolate the number so bidi keeps "+* *** 1234" intact
                        // inside Arabic text.
                        context.l10n.onbOtpHeroBody(
                            '\u2066${controller.phoneMasked.value}\u2069'),
                        style: _heroBody(),
                      ),
                      const SizedBox(height: 26),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _authCard(BuildContext context, bool otp) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: SellerColors.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      ),
      padding: EdgeInsets.fromLTRB(
        24,
        26,
        24,
        30 + MediaQuery.paddingOf(context).bottom,
      ),
      child: otp ? _otpForm(context) : _phoneForm(context),
    );
  }

  Widget _phoneForm(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          context.l10n.onbPhoneFormTitle,
          style: sellerText(
            size: 18,
            weight: FontWeight.w800,
            color: SellerColors.ink,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          context.l10n.onbPhoneFormSubtitle,
          style: sellerText(
            size: 13,
            weight: FontWeight.w500,
            color: SellerColors.muted,
          ),
        ),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsetsDirectional.fromSTEB(4, 4, 6, 4),
          decoration: BoxDecoration(
            border: Border.all(color: SellerColors.border),
            borderRadius: BorderRadius.circular(14),
          ),
          // Phone numbers always read left-to-right (+code, then number),
          // including in Arabic.
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => controller.pickCountry(context),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 12),
                    decoration: BoxDecoration(
                      color: SellerColors.field,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Obx(
                      () => Row(
                        children: [
                          CircleFlag(
                            controller.selectedCountry.value.countryCode
                                .toLowerCase(),
                            size: 18,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            '+${controller.selectedCountry.value.phoneCode}',
                            style: sellerText(
                              size: 14,
                              weight: FontWeight.w700,
                              color: SellerColors.ink,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Obx(
                    () => TextField(
                      controller: controller.phone,
                      keyboardType: TextInputType.phone,
                      onTapOutside: (_) =>
                          FocusManager.instance.primaryFocus?.unfocus(),
                      style: sellerText(
                        size: 15,
                        weight: FontWeight.w600,
                        color: SellerColors.ink,
                      ),
                      decoration: InputDecoration(
                        isDense: true,
                        border: InputBorder.none,
                        hintText: controller.phoneHint,
                        hintStyle: sellerText(
                          size: 15,
                          weight: FontWeight.w600,
                          color: SellerColors.muted,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Obx(() {
          final error = controller.errorMessage.value;
          final info = controller.infoMessage.value;
          if (error.isEmpty && info.isEmpty) {
            return const SizedBox.shrink();
          }
          return Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Text(
              error.isNotEmpty ? error : info,
              style: sellerText(
                size: 12.5,
                weight: FontWeight.w600,
                color: error.isNotEmpty
                    ? SellerColors.danger
                    : SellerColors.successInk,
              ),
            ),
          );
        }),
        const SizedBox(height: 12),
        Obx(
          () => _primaryButton(
            context,
            label: controller.isLoading.value
                ? context.l10n.onbPleaseWait
                : context.l10n.commonContinue,
            onPressed: controller.isLoading.value
                ? null
                : controller.continueWithPhone,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 18),
          child: Row(
            children: [
              Expanded(child: Divider(color: SellerColors.border, height: 1)),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  context.l10n.onbOrContinueWith,
                  style: sellerText(
                    size: 12,
                    weight: FontWeight.w600,
                    color: SellerColors.muted,
                  ),
                ),
              ),
              Expanded(child: Divider(color: SellerColors.border, height: 1)),
            ],
          ),
        ),
        Obx(() {
          final busy = controller.isLoading.value;
          return Row(
            children: [
              Expanded(
                child: _oauthButton(
                  logo: const RapidBrandLogo.google(size: 17),
                  label: 'Google',
                  onPressed: busy ? null : controller.continueWithGoogle,
                ),
              ),
              // Sign in with Apple has no native sheet on Android.
              if (FirebaseAuthService.appleSignInAvailable) ...[
                const SizedBox(width: 10),
                Expanded(
                  child: _oauthButton(
                    logo: const RapidBrandLogo.apple(size: 18),
                    label: 'Apple',
                    onPressed: busy ? null : controller.continueWithApple,
                  ),
                ),
              ],
            ],
          );
        }),
        const SizedBox(height: 18),
        const SellerLegalText(agreeStyle: false),
      ],
    );
  }

  Widget _otpForm(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          context.l10n.onbOtpFormTitle,
          style: sellerText(
            size: 18,
            weight: FontWeight.w800,
            color: SellerColors.ink,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          context.l10n.onbOtpFormSubtitle,
          style: sellerText(
            size: 13,
            weight: FontWeight.w500,
            color: SellerColors.muted,
          ),
        ),
        const SizedBox(height: 18),
        TextField(
          keyboardType: TextInputType.number,
          maxLength: 6,
          onChanged: controller.otpCode.call,
          onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
          // Western, Arabic-Indic and Persian digits; normalized on verify.
          inputFormatters: [
            FilteringTextInputFormatter.allow(
                RegExp('[0-9\u0660-\u0669\u06F0-\u06F9]')),
          ],
          textAlign: TextAlign.center,
          textDirection: TextDirection.ltr,
          style: sellerText(
            size: 28,
            weight: FontWeight.w800,
            letterSpacing: 10,
            color: SellerColors.ink,
          ),
          decoration: InputDecoration(
            counterText: '',
            filled: true,
            fillColor: SellerColors.field,
            hintText: '••••••',
            hintStyle: sellerText(
              size: 28,
              weight: FontWeight.w800,
              letterSpacing: 10,
              color: SellerColors.muted.withValues(alpha: 0.45),
            ),
            contentPadding: const EdgeInsets.symmetric(vertical: 16),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(color: SellerColors.border),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(color: SellerColors.border),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(color: SellerColors.primary, width: 1.5),
            ),
          ),
        ),
        Obx(() {
          final error = controller.errorMessage.value;
          final info = controller.infoMessage.value;
          if (error.isEmpty && info.isEmpty) {
            return const SizedBox.shrink();
          }
          return Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Text(
              error.isNotEmpty ? error : info,
              style: sellerText(
                size: 12.5,
                weight: FontWeight.w600,
                color: error.isNotEmpty
                    ? SellerColors.danger
                    : SellerColors.successInk,
              ),
            ),
          );
        }),
        const SizedBox(height: 12),
        Obx(
          () => _primaryButton(
            context,
            label: controller.isLoading.value
                ? context.l10n.onbVerifying
                : context.l10n.onbVerifyAndContinue,
            onPressed: controller.isLoading.value ? null : controller.verifyOtp,
          ),
        ),
        const SizedBox(height: 6),
        Obx(() {
          final seconds = controller.resendSeconds.value;
          final canResend = seconds == 0 && !controller.isLoading.value;
          return Center(
            child: TextButton(
              onPressed: canResend ? controller.resendCode : null,
              child: Text(
                seconds > 0
                    ? context.l10n.onbOtpResendIn(seconds)
                    : context.l10n.onbOtpResend,
                style: sellerText(
                  size: 13,
                  weight: FontWeight.w700,
                  color: canResend
                      ? SellerColors.primaryStrong
                      : SellerColors.muted,
                ),
              ),
            ),
          );
        }),
        const SizedBox(height: 8),
        const SellerLegalText(agreeStyle: false),
      ],
    );
  }

  Widget _primaryButton(
    BuildContext context, {
    required String label,
    required VoidCallback? onPressed,
  }) {
    return SizedBox(
      width: double.infinity,
      child: Material(
        color: onPressed == null ? SellerColors.border : SellerColors.primary,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(14),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  label,
                  style: sellerText(
                    size: 14,
                    weight: FontWeight.w800,
                    color: onPressed == null
                        ? SellerColors.muted
                        : SellerColors.onPrimary,
                  ),
                ),
                if (onPressed != null) ...[
                  const SizedBox(width: 7),
                  PhosphorIcon(
                    context.isRtl
                        ? PhosphorIconsBold.arrowLeft
                        : PhosphorIconsBold.arrowRight,
                    size: 17,
                    color: SellerColors.onPrimary,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _oauthButton({
    required Widget logo,
    required String label,
    required VoidCallback? onPressed,
  }) {
    return Opacity(
      opacity: onPressed == null ? 0.5 : 1,
      child: _oauthMaterial(logo: logo, label: label, onPressed: onPressed),
    );
  }

  Widget _oauthMaterial({
    required Widget logo,
    required String label,
    required VoidCallback? onPressed,
  }) {
    return Material(
      color: SellerColors.surface,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: SellerColors.border),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              logo,
              const SizedBox(width: 8),
              Text(
                label,
                style: sellerText(
                  size: 13.5,
                  weight: FontWeight.w700,
                  color: SellerColors.ink,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
