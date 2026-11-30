import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/theme/seller_colors.dart';
import '../../../core/theme/theme_controller.dart';
import '../../../core/widgets/seller_ui.dart';

/// System / Light / Dark.
class AppearanceScreen extends StatelessWidget {
  const AppearanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ThemeController>();
    final t = context.l10n;
    final options = [
      (
        AppearancePref.system,
        PhosphorIconsRegular.deviceMobile,
        t.profAppearanceSystem
      ),
      (AppearancePref.light, PhosphorIconsRegular.sun, t.profAppearanceLight),
      (AppearancePref.dark, PhosphorIconsRegular.moon, t.profAppearanceDark),
    ];
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SellerColors.overlay,
      child: Scaffold(
        backgroundColor: SellerColors.page,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SellerPageHeader(
              leading: SellerIconBtn(
                icon: context.isRtl
                    ? PhosphorIconsRegular.arrowRight
                    : PhosphorIconsRegular.arrowLeft,
                plain: true,
                onTap: Get.back,
              ),
              title: t.profAppearance,
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 12),
              child: Text(
                t.profAppearanceSubtitle,
                style: sText(
                    size: 13,
                    weight: FontWeight.w500,
                    color: SellerColors.muted),
              ),
            ),
            Expanded(
              child: Obx(() {
                final selected = controller.pref.value;
                return ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  children: [
                    for (final (pref, icon, label) in options)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Material(
                          color: SellerColors.surface,
                          borderRadius: BorderRadius.circular(16),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(16),
                            onTap: () => controller.setPref(pref),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 14),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: pref == selected
                                      ? SellerColors.primary
                                      : SellerColors.border,
                                  width: pref == selected ? 1.5 : 1,
                                ),
                              ),
                              child: Row(
                                children: [
                                  PhosphorIcon(icon,
                                      size: 22, color: SellerColors.ink),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(label,
                                        style: sText(
                                            size: 15, weight: FontWeight.w700)),
                                  ),
                                  if (pref == selected)
                                    PhosphorIcon(PhosphorIconsFill.checkCircle,
                                        size: 22, color: SellerColors.primary),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
