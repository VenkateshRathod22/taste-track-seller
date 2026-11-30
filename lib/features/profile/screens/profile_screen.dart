import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/config/legal_links.dart';
import '../../../core/i18n/l10n.dart';
import '../../../core/i18n/locale_controller.dart';
import '../../../core/navigation/app_nav.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/theme/seller_colors.dart';
import '../../../core/theme/theme_controller.dart';
import '../../../core/widgets/seller_ui.dart';
import '../controllers/profile_controller.dart';
import '../../support/screens/support_screens.dart';
import '../widgets/help_sheet.dart';
import '../../../core/network/media_url.dart';

class ProfileScreen extends GetView<ProfileController> {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return GetBuilder<ProfileController>(
      builder: (_) => AnnotatedRegion<SystemUiOverlayStyle>(
        value: SellerColors.overlay,
        child: Scaffold(
          backgroundColor: SellerColors.page,
          body: ListView(
            padding: EdgeInsets.zero,
            children: [
              Container(
                width: double.infinity,
                color: SellerColors.surface,
                child: SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
                    child: Column(
                      children: [
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Container(
                              width: 76,
                              height: 76,
                              alignment: Alignment.center,
                              clipBehavior: Clip.antiAlias,
                              decoration: BoxDecoration(
                                color: SellerColors.primary,
                                borderRadius: BorderRadius.circular(24),
                              ),
                              child: controller.logoUrl != null
                                  ? Image.network(
                                      mediaUrl(controller.logoUrl)!,
                                      width: 76,
                                      height: 76,
                                      fit: BoxFit.cover,
                                      errorBuilder: (_, __, ___) =>
                                          _initialOrIcon(),
                                    )
                                  : _initialOrIcon(),
                            ),
                            if (controller.isVerified)
                              PositionedDirectional(
                                end: -4,
                                bottom: -4,
                                child: Container(
                                  width: 24,
                                  height: 24,
                                  decoration: BoxDecoration(
                                    color: SellerColors.success,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                        color: SellerColors.surface, width: 3),
                                  ),
                                  child: Center(
                                    child: PhosphorIcon(PhosphorIconsBold.check,
                                        size: 12,
                                        color: SellerColors.onPrimary),
                                  ),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Flexible(
                              child: Text(controller.storeName,
                                  overflow: TextOverflow.ellipsis,
                                  style:
                                      sText(size: 20, weight: FontWeight.w800)),
                            ),
                            if (controller.isVerified) ...[
                              const SizedBox(width: 6),
                              PhosphorIcon(
                                PhosphorIconsFill.sealCheck,
                                size: 18,
                                color: SellerColors.primary,
                              ),
                            ],
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          controller.category,
                          style: sText(
                              size: 13,
                              weight: FontWeight.w500,
                              color: SellerColors.muted),
                        ),
                        if (controller.sellerStatus != null) ...[
                          const SizedBox(height: 12),
                          _StatusPill(status: controller.sellerStatus!),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
              Container(
                margin: const EdgeInsets.fromLTRB(20, 14, 20, 0),
                decoration: BoxDecoration(
                  color: SellerColors.surface,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: SellerColors.border),
                ),
                child: Row(
                  children: [
                    _statCell(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          PhosphorIcon(PhosphorIconsFill.star,
                              size: 15, color: SellerColors.primary),
                          const SizedBox(width: 3),
                          Text(controller.ratingLabel,
                              style: sText(size: 18, weight: FontWeight.w800)),
                        ],
                      ),
                      label: t.profRating,
                    ),
                    Container(width: 1, height: 52, color: SellerColors.border),
                    _statCell(
                      child: Text(
                        controller.orderCountLabel,
                        style: sMono(size: 18, weight: FontWeight.w800),
                      ),
                      label: t.profOrders,
                    ),
                    Container(width: 1, height: 52, color: SellerColors.border),
                    _statCell(
                      child: Text(controller.responseRate,
                          style: sText(size: 18, weight: FontWeight.w800)),
                      label: t.profResponse,
                    ),
                  ],
                ),
              ),
              SellerMLabel(t.profSectionStore),
              _menu(context, [
                _Item(
                  PhosphorIconsRegular.storefront,
                  t.profStoreDetails,
                  onTap: () => Get.toNamed(AppRoutes.storeSettings)?.then((_) {
                    controller.loadData();
                  }),
                ),
                _Item(
                  PhosphorIconsRegular.star,
                  t.profReviews,
                  value: controller.reviewCount == 0
                      ? null
                      : '${controller.ratingLabel} · ${controller.reviewCount}',
                  onTap: AppNav.toReviews,
                ),
                if (controller.onboarding?.module == 'pharmacy')
                  _Item(
                    PhosphorIconsRegular.prescription,
                    t.rxDeskTitle,
                    badge: controller.rxWaiting,
                    onTap: () => Get.toNamed(AppRoutes.prescriptions)
                        ?.then((_) => controller.refreshBadges()),
                  ),
                _Item(
                  PhosphorIconsRegular.plusCircle,
                  t.profAddProduct,
                  onTap: () => Get.toNamed(AppRoutes.productCreate),
                ),
                _Item(
                  PhosphorIconsRegular.chartBar,
                  t.insTitle,
                  onTap: () => Get.toNamed(AppRoutes.insights),
                ),
                _Item(
                  PhosphorIconsRegular.bellRinging,
                  t.alarmSettingsTitle,
                  onTap: () => Get.toNamed(AppRoutes.orderAlarm),
                ),
              ]),
              SellerMLabel(t.helpSection),
              _menu(context, [
                _Item(
                  PhosphorIconsRegular.lifebuoy,
                  t.helpSupport,
                  onTap: () => showHelpSheet(context),
                ),
                // In-app support tickets (docs/DISPATCH_PARCELS_SUPPORT.md).
                _Item(
                  PhosphorIconsRegular.chatCircleText,
                  t.supportTicketsTitle,
                  badge: controller.supportUnread,
                  onTap: () => Get.to(() => const SupportTicketsScreen())
                      ?.then((_) => controller.refreshBadges()),
                ),
                _Item(
                  PhosphorIconsRegular.fileText,
                  t.helpTerms,
                  onTap: () => LegalLinks.open(LegalLinks.terms),
                ),
                _Item(
                  PhosphorIconsRegular.shieldCheck,
                  t.helpPrivacy,
                  onTap: () => LegalLinks.open(LegalLinks.privacy),
                ),
              ]),
              SellerMLabel(t.profSectionAccount),
              _menu(context, [
                _Item(
                  PhosphorIconsRegular.bank,
                  t.profPayoutSettings,
                  onTap: () => Get.toNamed(AppRoutes.payoutSettings),
                ),
                _Item(
                  PhosphorIconsRegular.identificationCard,
                  t.profDocuments,
                  // Read-only status view once submitted/approved; only a
                  // draft can edit or submit.
                  onTap: () => AppNav.toDocuments(),
                ),
                _Item(
                  PhosphorIconsRegular.translate,
                  t.languageTitle,
                  value: Get.find<LocaleController>().language.nativeName,
                  onTap: () => Get.toNamed(AppRoutes.language),
                ),
                _Item(
                  PhosphorIconsRegular.circleHalf,
                  t.profAppearance,
                  value: _appearanceLabel(
                      t, Get.find<ThemeController>().pref.value),
                  onTap: AppNav.toAppearance,
                ),
                _Item(
                  PhosphorIconsRegular.userMinus,
                  t.profDeleteAccount,
                  onTap: () => Get.toNamed(AppRoutes.accountDeletion),
                ),
                _Item(
                  PhosphorIconsRegular.signOut,
                  t.profSignOut,
                  danger: true,
                  busy: controller.isSigningOut,
                  onTap: controller.isSigningOut ? null : controller.signOut,
                ),
              ]),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _initialOrIcon() {
    if (controller.initial.isEmpty) {
      return PhosphorIcon(PhosphorIconsFill.storefront,
          size: 34, color: SellerColors.onPrimary);
    }
    return Text(
      controller.initial,
      style: sText(
          size: 28, weight: FontWeight.w800, color: SellerColors.onPrimary),
    );
  }

  static String _appearanceLabel(AppLocalizations t, AppearancePref pref) =>
      switch (pref) {
        AppearancePref.system => t.profAppearanceSystem,
        AppearancePref.light => t.profAppearanceLight,
        AppearancePref.dark => t.profAppearanceDark,
      };

  Widget _statCell({required Widget child, required String label}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
        child: Column(
          children: [
            child,
            const SizedBox(height: 3),
            Text(label,
                style: sText(
                    size: 11,
                    weight: FontWeight.w500,
                    color: SellerColors.muted)),
          ],
        ),
      ),
    );
  }

  Widget _menu(BuildContext context, List<_Item> items) {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 0),
      decoration: BoxDecoration(
        color: SellerColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: SellerColors.border),
      ),
      child: Column(
        children: [
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0) Divider(height: 1, color: SellerColors.border),
            InkWell(
              onTap: items[i].onTap,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                child: Row(
                  children: [
                    Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        color: items[i].danger
                            ? SellerColors.dangerSoft
                            : SellerColors.primarySoft,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: items[i].busy
                            ? SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(
                                    strokeWidth: 2, color: SellerColors.danger),
                              )
                            : PhosphorIcon(
                                items[i].icon,
                                size: 18,
                                color: items[i].danger
                                    ? SellerColors.danger
                                    : SellerColors.primary,
                              ),
                      ),
                    ),
                    const SizedBox(width: 13),
                    Expanded(
                      child: Text(
                        items[i].label,
                        style: sText(
                          size: 14.5,
                          weight: FontWeight.w600,
                          color: items[i].danger
                              ? SellerColors.danger
                              : SellerColors.ink,
                        ),
                      ),
                    ),
                    if (items[i].badge > 0)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 7, vertical: 2),
                        decoration: BoxDecoration(
                          color: SellerColors.danger,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          items[i].badge > 99 ? '99+' : '${items[i].badge}',
                          style: sText(
                              size: 11.5,
                              weight: FontWeight.w800,
                              color: Colors.white),
                        ),
                      ),
                    if (items[i].value != null)
                      Text(
                        items[i].value!,
                        style: sText(
                          size: 13,
                          weight: FontWeight.w600,
                          color: SellerColors.muted,
                        ),
                      ),
                    if (!items[i].danger) ...[
                      const SizedBox(width: 6),
                      PhosphorIcon(
                        context.isRtl
                            ? PhosphorIconsRegular.caretLeft
                            : PhosphorIconsRegular.caretRight,
                        size: 16,
                        color: SellerColors.muted,
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _Item {
  const _Item(
    this.icon,
    this.label, {
    this.value,
    this.onTap,
    this.danger = false,
    this.busy = false,
    this.badge = 0,
  });

  final IconData icon;
  final String label;
  final String? value;
  final VoidCallback? onTap;
  final bool danger;
  final bool busy;

  /// Unread / waiting count shown as a pill; 0 hides it.
  final int badge;
}

/// Real seller account status from the onboarding profile.
class _StatusPill extends StatelessWidget {
  const _StatusPill({required this.status});

  final String status;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final (String label, Color bg, Color fg) = switch (status) {
      'approved' => (
          t.profStatusActive,
          SellerColors.successSoft,
          SellerColors.successInk
        ),
      'pending_review' => (
          t.profStatusPending,
          SellerColors.warningSoft,
          SellerColors.warning
        ),
      'suspended' => (
          t.profStatusSuspended,
          SellerColors.dangerSoft,
          SellerColors.danger
        ),
      _ => (t.profStatusDraft, SellerColors.field, SellerColors.muted),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          PhosphorIcon(PhosphorIconsFill.circle, size: 13, color: fg),
          const SizedBox(width: 6),
          Text(
            label,
            style: sText(size: 12, weight: FontWeight.w800, color: fg),
          ),
        ],
      ),
    );
  }
}
