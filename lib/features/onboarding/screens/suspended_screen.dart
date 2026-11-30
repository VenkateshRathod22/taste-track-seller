import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/theme/seller_colors.dart';
import '../controllers/suspended_controller.dart';
import '../widgets/onboarding_widgets.dart';

class SuspendedScreen extends GetView<SuspendedController> {
  const SuspendedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SellerColors.overlay,
      child: Scaffold(
        backgroundColor: SellerColors.page,
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 28, 20, 24),
            children: [
              Center(
                child: Container(
                  width: 76,
                  height: 76,
                  decoration: BoxDecoration(
                    color: SellerColors.dangerSoft,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: PhosphorIcon(PhosphorIconsFill.storefront,
                        size: 36, color: SellerColors.danger),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Text(
                l10n.onbSuspendedTitle,
                textAlign: TextAlign.center,
                style: sellerText(size: 22, weight: FontWeight.w800),
              ),
              const SizedBox(height: 8),
              Text(
                l10n.onbSuspendedBody,
                textAlign: TextAlign.center,
                style: sellerText(
                  size: 14,
                  weight: FontWeight.w500,
                  height: 1.5,
                  color: SellerColors.muted,
                ),
              ),
              const SizedBox(height: 26),
              Obx(() {
                final branding = controller.branding;
                final email = branding.supportEmail;
                final phone = branding.supportPhone;
                if (email == null && phone == null) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Text(
                      l10n.onbNoSupportContact,
                      textAlign: TextAlign.center,
                      style: sellerText(
                          size: 13,
                          weight: FontWeight.w500,
                          color: SellerColors.muted),
                    ),
                  );
                }
                return Column(
                  children: [
                    if (email != null)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: _ContactTile(
                          icon: PhosphorIconsRegular.envelopeSimple,
                          label: l10n.onbEmailSupport,
                          value: email,
                          onTap: controller.emailSupport,
                        ),
                      ),
                    if (phone != null)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: _ContactTile(
                          icon: PhosphorIconsRegular.phone,
                          label: l10n.onbCallSupport,
                          value: phone,
                          onTap: controller.callSupport,
                        ),
                      ),
                  ],
                );
              }),
              Obx(() => SellerErrorText(
                    controller.errorMessage.value,
                    padding: const EdgeInsets.only(bottom: 8),
                  )),
              const SizedBox(height: 6),
              Obx(
                () => SellerPrimaryButton(
                  label: controller.isRefreshing.value
                      ? l10n.onbChecking
                      : l10n.onbRefreshStatus,
                  icon: PhosphorIconsBold.arrowClockwise,
                  loading: controller.isRefreshing.value,
                  onPressed: controller.refreshStatus,
                ),
              ),
              const SizedBox(height: 12),
              SellerPrimaryButton(
                label: l10n.profSignOut,
                ghost: true,
                icon: PhosphorIconsBold.signOut,
                onPressed: controller.signOut,
              ),
              const SizedBox(height: 4),
              // App Store 5.1.1(v): a suspended seller can still delete
              // the account (the server keeps what the law requires).
              Center(
                child: TextButton(
                  key: const ValueKey('suspended-delete-account'),
                  onPressed: () => Get.toNamed(AppRoutes.accountDeletion),
                  child: Text(l10n.profDeleteAccount,
                      style: sellerText(
                          size: 13.5,
                          weight: FontWeight.w700,
                          color: SellerColors.danger)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ContactTile extends StatelessWidget {
  const _ContactTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: SellerColors.surface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: SellerColors.border),
          ),
          child: Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: SellerColors.primarySoft,
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Center(
                  child:
                      PhosphorIcon(icon, size: 19, color: SellerColors.primary),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(label,
                        style: sellerText(size: 14, weight: FontWeight.w700)),
                    const SizedBox(height: 2),
                    // Emails and numbers read LTR inside Arabic.
                    Text(
                      '\u2066$value\u2069',
                      style: sellerText(
                          size: 12.5,
                          weight: FontWeight.w500,
                          color: SellerColors.muted),
                    ),
                  ],
                ),
              ),
              PhosphorIcon(
                context.isRtl
                    ? PhosphorIconsRegular.caretLeft
                    : PhosphorIconsRegular.caretRight,
                size: 16,
                color: SellerColors.muted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
