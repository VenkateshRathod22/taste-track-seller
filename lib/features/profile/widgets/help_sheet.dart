import 'package:flutter/material.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/config/app_config_controller.dart';
import '../../../core/config/legal_links.dart';
import '../../../core/i18n/l10n.dart';
import '../../../core/theme/seller_colors.dart';
import '../../../core/widgets/seller_ui.dart';

/// Profile → Help & support: the operator's support email and phone (from
/// bootstrap branding), or a note when none are configured.
Future<void> showHelpSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: SellerColors.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (sheet) {
      final t = sheet.l10n;
      final market = AppConfigController.currentMarket;
      final email = market.supportEmail;
      final phone = market.supportPhone;
      return SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(t.helpSupport,
                  style: sText(size: 18, weight: FontWeight.w800)),
              const SizedBox(height: 4),
              Text(t.helpBody,
                  style:
                      sText(size: 13, color: SellerColors.muted, height: 1.4)),
              const SizedBox(height: 12),
              if (email == null && phone == null)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Text(t.onbNoSupportContact,
                      style: sText(size: 13, color: SellerColors.muted)),
                ),
              if (email != null)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: PhosphorIcon(PhosphorIconsRegular.envelopeSimple,
                      color: SellerColors.primary),
                  title: Text(t.onbEmailSupport,
                      style: sText(size: 14.5, weight: FontWeight.w600)),
                  subtitle: Text(email,
                      textDirection: TextDirection.ltr,
                      style: sText(size: 12.5, color: SellerColors.muted)),
                  onTap: () =>
                      LegalLinks.openUri(Uri(scheme: 'mailto', path: email)),
                ),
              if (phone != null)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: PhosphorIcon(PhosphorIconsRegular.phone,
                      color: SellerColors.primary),
                  title: Text(t.onbCallSupport,
                      style: sText(size: 14.5, weight: FontWeight.w600)),
                  subtitle: Text(phone,
                      textDirection: TextDirection.ltr,
                      style: sText(size: 12.5, color: SellerColors.muted)),
                  onTap: () => LegalLinks.openUri(
                      Uri(scheme: 'tel', path: phone.replaceAll(' ', ''))),
                ),
            ],
          ),
        ),
      );
    },
  );
}
