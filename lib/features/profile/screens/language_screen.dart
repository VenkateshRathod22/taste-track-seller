import 'package:circle_flags/circle_flags.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';
import 'package:rapidmart_ui/rapidmart_ui.dart';

import '../../../core/config/app_bootstrap.dart';
import '../../../core/config/app_config_controller.dart';
import '../../../core/i18n/l10n.dart';
import '../../../core/i18n/locale_controller.dart';
import '../../../core/theme/seller_colors.dart';
import '../../../core/widgets/seller_ui.dart';

/// Languages to offer in the picker: bundled languages the operator also
/// enabled, or every bundled language when the backend hasn't set up its
/// `languages` list yet (absent `/api/bootstrap.languages`).
List<RapidLanguage> _pickerLanguages() {
  final enabled = Get.isRegistered<AppConfigController>()
      ? Get.find<AppConfigController>().enabledLanguages
      : const <BootstrapLanguage>[];
  if (enabled.isEmpty) return RapidLanguages.supported;
  final enabledCodes = enabled.map((l) => l.code).toSet();
  final filtered =
      RapidLanguages.supported.where((l) => enabledCodes.contains(l.code));
  // A backend that enabled only languages this app hasn't bundled yet would
  // otherwise leave the picker empty — fall back to every bundled language.
  return filtered.isEmpty ? RapidLanguages.supported : filtered.toList();
}

class LanguageScreen extends StatelessWidget {
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<LocaleController>();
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
              title: context.l10n.languageTitle,
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 12),
              child: Text(
                context.l10n.languageSubtitle,
                style: sText(
                    size: 13,
                    weight: FontWeight.w500,
                    color: SellerColors.muted),
              ),
            ),
            Expanded(
              child: Obx(() {
                final selected = controller.language.code;
                return ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  children: [
                    for (final language in _pickerLanguages())
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Material(
                          color: SellerColors.surface,
                          borderRadius: BorderRadius.circular(16),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(16),
                            onTap: () async {
                              if (language.code == selected) {
                                Get.back();
                                return;
                              }
                              // Awaits the locale switch, so the strings below
                              // are already in the new language.
                              await controller.setLanguage(language);
                              final t = lookupAppLocalizations(language.locale);
                              Get.back();
                              RapidToast.success(
                                t.uiLanguageAppliedBody(language.nativeName),
                                title: t.languageApplied,
                              );
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 13),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: language.code == selected
                                      ? SellerColors.primary
                                      : SellerColors.border,
                                  width: language.code == selected ? 1.5 : 1,
                                ),
                              ),
                              child: Row(
                                children: [
                                  CircleFlag(language.countryCode, size: 28),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(language.nativeName,
                                            style: sText(
                                                size: 15,
                                                weight: FontWeight.w700)),
                                        Text(language.englishName,
                                            style: sText(
                                                size: 12,
                                                weight: FontWeight.w500,
                                                color: SellerColors.muted)),
                                      ],
                                    ),
                                  ),
                                  if (language.code == selected)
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
