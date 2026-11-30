import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/config/app_config_controller.dart';
import '../../../core/i18n/l10n.dart';
import '../../../core/theme/seller_colors.dart';
import '../../../core/widgets/brand_logo.dart';
import '../controllers/splash_controller.dart';
import '../widgets/onboarding_widgets.dart';

class SplashScreen extends GetView<SplashController> {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final onPrimary = SellerColors.onPrimary;
    return AnnotatedRegion(
      value: SellerColors.overlayOnPrimary,
      child: Scaffold(
        backgroundColor: SellerColors.primary,
        body: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Same tile the launcher icon uses, so the native launch
                  // screen hands off to this frame without the artwork moving.
                  Image.asset(
                    'assets/branding/app_icon.png',
                    width: 96,
                    height: 96,
                    filterQuality: FilterQuality.medium,
                  ),
                  const SizedBox(height: 18),
                  BrandLogo(
                    height: 40,
                    onDark: true,
                    fallback: Text(
                      context.l10n.uiAppTitle(AppConfigController.siteTitle),
                      textAlign: TextAlign.center,
                      style: sellerText(
                          size: 20, weight: FontWeight.w800, color: onPrimary),
                    ),
                  ),
                  Obx(() {
                    if (!controller.failed.value) {
                      return const SizedBox.shrink();
                    }
                    return _RetryPanel(controller: controller);
                  }),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Offline / server error at launch: never guess a route, let the seller
/// retry (or sign out if they want a different account).
class _RetryPanel extends StatelessWidget {
  const _RetryPanel({required this.controller});

  final SplashController controller;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final onPrimary = SellerColors.onPrimary;
    return Padding(
      padding: const EdgeInsets.only(top: 36),
      child: Column(
        children: [
          PhosphorIcon(PhosphorIconsRegular.wifiSlash,
              size: 30, color: onPrimary.withValues(alpha: 0.9)),
          const SizedBox(height: 10),
          Text(
            l10n.uiOfflineTitle,
            textAlign: TextAlign.center,
            style:
                sellerText(size: 16, weight: FontWeight.w800, color: onPrimary),
          ),
          const SizedBox(height: 6),
          Text(
            controller.errorMessage.value,
            textAlign: TextAlign.center,
            style: sellerText(
              size: 13.5,
              weight: FontWeight.w500,
              height: 1.45,
              color: onPrimary.withValues(alpha: 0.88),
            ),
          ),
          const SizedBox(height: 20),
          Obx(
            () => _WhiteButton(
              label: l10n.commonRetry,
              loading: controller.isRetrying.value,
              onPressed: controller.retry,
            ),
          ),
          TextButton(
            onPressed: controller.signOut,
            child: Text(
              l10n.profSignOut,
              style: sellerText(
                  size: 13.5, weight: FontWeight.w700, color: onPrimary),
            ),
          ),
        ],
      ),
    );
  }
}

class _WhiteButton extends StatelessWidget {
  const _WhiteButton({
    required this.label,
    required this.loading,
    required this.onPressed,
  });

  final String label;
  final bool loading;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final bg = SellerColors.onPrimary;
    final fg = SellerColors.primaryStrong;
    return SizedBox(
      width: double.infinity,
      child: Material(
        color: bg,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          onTap: loading ? null : onPressed,
          borderRadius: BorderRadius.circular(14),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 13),
            child: Center(
              child: loading
                  ? SizedBox(
                      width: 18,
                      height: 18,
                      child:
                          CircularProgressIndicator(strokeWidth: 2, color: fg),
                    )
                  : Text(label,
                      style: sellerText(
                          size: 14, weight: FontWeight.w800, color: fg)),
            ),
          ),
        ),
      ),
    );
  }
}
