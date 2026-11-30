import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart' show Bidi;
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/config/app_config_controller.dart';
import '../../../core/config/legal_links.dart';
import '../../../core/i18n/l10n.dart';
import '../../../core/navigation/app_nav.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/theme/seller_colors.dart';

/// True for right-to-left languages (Arabic, Urdu, ...) — generalises what
/// used to be a hard-coded `languageCode == 'ar'` check. Uses intl's own
/// CLDR-backed list rather than hand-maintaining one.
bool get _rtlLanguage => Bidi.isRtlLanguage(Get.locale?.languageCode ?? 'en');

/// Plus Jakarta Sans only covers Latin, so non-Latin scripts need a fallback
/// family with the right glyphs.
List<String>? get _scriptFallback {
  switch (Get.locale?.languageCode) {
    case 'ar':
      return [GoogleFonts.notoKufiArabic().fontFamily!];
    case 'ur':
      return [GoogleFonts.notoNastaliqUrdu().fontFamily!];
    case 'hi':
      return [GoogleFonts.notoSansDevanagari().fontFamily!];
    default:
      return null;
  }
}

TextStyle sellerText({
  double size = 14,
  FontWeight weight = FontWeight.w600,
  Color? color,
  double height = 1.3,
  double letterSpacing = 0,
}) {
  return GoogleFonts.plusJakartaSans(
    fontSize: size,
    fontWeight: weight,
    color: color ?? SellerColors.ink,
    height: height,
    letterSpacing: _rtlLanguage ? 0 : letterSpacing,
  ).copyWith(fontFamilyFallback: _scriptFallback);
}

class SellerOnbHeader extends StatelessWidget {
  const SellerOnbHeader({
    super.key,
    required this.kicker,
    required this.title,
    required this.subtitle,
  });

  final String kicker;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    // Tracking breaks Arabic letter joining, so only apply it to Latin text.
    final rtl = context.isRtl;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            kicker,
            style: sellerText(
              size: 12,
              weight: FontWeight.w700,
              color: SellerColors.primaryStrong,
              letterSpacing: rtl ? 0 : 0.02 * 12,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            title,
            style: sellerText(
              size: 22,
              weight: FontWeight.w800,
              letterSpacing: rtl ? 0 : -0.02 * 22,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            subtitle,
            style: sellerText(
              size: 13,
              weight: FontWeight.w500,
              color: SellerColors.muted,
              height: 1.45,
            ),
          ),
        ],
      ),
    );
  }
}

/// HTML `.stepper` — segments with bars: Details / Documents / Review
class SellerStepper extends StatelessWidget {
  const SellerStepper({super.key, required this.step});

  /// 1..3
  final int step;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final labels = [
      l10n.onbStepDetails,
      l10n.onbStepDocuments,
      l10n.onbStepReview,
    ];
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
      child: Row(
        children: [
          for (var i = 0; i < labels.length; i++) ...[
            if (i > 0) const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 4,
                    decoration: BoxDecoration(
                      color: (step > i) || (step == i + 1)
                          ? SellerColors.primary
                          : SellerColors.border,
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      if (step > i + 1)
                        Padding(
                          padding: const EdgeInsetsDirectional.only(end: 4),
                          child: PhosphorIcon(
                            PhosphorIconsFill.checkCircle,
                            size: 12,
                            color: SellerColors.primary,
                          ),
                        ),
                      Flexible(
                        child: Text(
                          labels[i],
                          style: sellerText(
                            size: 10.5,
                            weight: FontWeight.w700,
                            color: step == i + 1
                                ? SellerColors.primaryStrong
                                : step > i + 1
                                    ? SellerColors.primary
                                    : SellerColors.muted,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class SellerField extends StatelessWidget {
  const SellerField({
    super.key,
    required this.label,
    required this.child,
    this.optionalLabel,
  });

  final String label;
  final Widget child;
  final String? optionalLabel;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                label,
                style: sellerText(
                  size: 12,
                  weight: FontWeight.w700,
                  color: SellerColors.muted,
                ),
              ),
              if (optionalLabel != null) ...[
                const SizedBox(width: 6),
                Text(
                  optionalLabel!,
                  style: sellerText(
                    size: 12,
                    weight: FontWeight.w600,
                    color: SellerColors.muted,
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 7),
          child,
        ],
      ),
    );
  }
}

class SellerInput extends StatelessWidget {
  const SellerInput({
    super.key,
    this.controller,
    this.initialValue,
    this.hint,
    this.onChanged,
    this.obscureText = false,
    this.enabled = true,
    this.keyboardType,
    this.maxLines = 1,
    this.prefix,
    this.suffix,
    this.maxLength,
    this.textDirection,
    this.inputFormatters,
    this.autocorrect = true,
    this.textCapitalization = TextCapitalization.none,
  });

  final TextEditingController? controller;
  final String? initialValue;
  final String? hint;
  final ValueChanged<String>? onChanged;
  final bool obscureText;
  final bool enabled;
  final TextInputType? keyboardType;
  final int maxLines;
  final Widget? prefix;
  final Widget? suffix;
  final int? maxLength;

  /// Force LTR for account numbers, codes, emails.
  final TextDirection? textDirection;
  final List<TextInputFormatter>? inputFormatters;
  final bool autocorrect;
  final TextCapitalization textCapitalization;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      maxLength: maxLength,
      textDirection: textDirection,
      inputFormatters: inputFormatters,
      autocorrect: autocorrect,
      textCapitalization: textCapitalization,
      controller: controller,
      initialValue: controller == null ? initialValue : null,
      onChanged: onChanged,
      obscureText: obscureText,
      enabled: enabled,
      keyboardType: keyboardType,
      maxLines: maxLines,
      style: sellerText(size: 14, weight: FontWeight.w600),
      decoration: InputDecoration(
        counterText: '',
        hintText: hint,
        hintStyle: sellerText(
            size: 14, weight: FontWeight.w600, color: SellerColors.muted),
        prefixIcon: prefix,
        suffixIcon: suffix,
        filled: true,
        fillColor: SellerColors.surface,
        isDense: true,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 13, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: SellerColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: SellerColors.border),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: SellerColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: SellerColors.primary, width: 1.5),
        ),
      ),
    );
  }
}

class SellerChip extends StatelessWidget {
  const SellerChip({
    super.key,
    required this.label,
    required this.selected,
    this.icon,
    this.onTap,
  });

  final String label;
  final bool selected;
  final IconData? icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
        decoration: BoxDecoration(
          color: selected ? SellerColors.primarySoft : SellerColors.surface,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: selected ? SellerColors.primary : SellerColors.border,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              PhosphorIcon(
                icon!,
                size: 15,
                color: selected ? SellerColors.primaryStrong : SellerColors.ink,
              ),
              const SizedBox(width: 6),
            ],
            Text(
              label,
              style: sellerText(
                size: 13,
                weight: FontWeight.w600,
                color: selected ? SellerColors.primaryStrong : SellerColors.ink,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SellerPrimaryButton extends StatelessWidget {
  const SellerPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon = PhosphorIconsBold.arrowRight,
    this.ghost = false,
    this.loading = false,
  });

  final String label;

  /// Null disables the button.
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool ghost;

  /// Spinner instead of the icon; taps ignored.
  final bool loading;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null && !loading;
    final bg = ghost ? SellerColors.field : SellerColors.primary;
    // The default forward arrow points the reading direction.
    final resolvedIcon = icon == PhosphorIconsBold.arrowRight && context.isRtl
        ? PhosphorIconsBold.arrowLeft
        : icon;
    final fg = ghost ? SellerColors.ink : SellerColors.onPrimary;
    final spinner = SizedBox(
      width: 15,
      height: 15,
      child: CircularProgressIndicator(strokeWidth: 2, color: fg),
    );
    return Opacity(
      opacity: onPressed == null && !loading ? 0.5 : 1,
      child: SizedBox(
        width: double.infinity,
        child: Material(
          color: bg,
          borderRadius: BorderRadius.circular(14),
          child: InkWell(
            onTap: enabled ? onPressed : null,
            borderRadius: BorderRadius.circular(14),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (ghost && (loading || resolvedIcon != null)) ...[
                    loading
                        ? spinner
                        : PhosphorIcon(resolvedIcon!, size: 17, color: fg),
                    const SizedBox(width: 7),
                  ],
                  Flexible(
                    child: Text(
                      label,
                      textAlign: TextAlign.center,
                      style: sellerText(
                          size: 14, weight: FontWeight.w800, color: fg),
                    ),
                  ),
                  if (!ghost && (loading || resolvedIcon != null)) ...[
                    const SizedBox(width: 7),
                    loading
                        ? spinner
                        : PhosphorIcon(resolvedIcon!, size: 17, color: fg),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class SellerStickyBar extends StatelessWidget {
  const SellerStickyBar({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(
        20,
        14,
        20,
        14 + MediaQuery.paddingOf(context).bottom,
      ),
      decoration: BoxDecoration(
        color: SellerColors.surface.withValues(alpha: 0.94),
        border: Border(top: BorderSide(color: SellerColors.border)),
      ),
      child: child,
    );
  }
}

/// "By continuing you agree to {app}'s Seller Terms & Privacy Policy." with
/// both names tappable (they open the operator's public pages).
class SellerLegalText extends StatefulWidget {
  const SellerLegalText({
    super.key,
    required this.agreeStyle,
    this.fontSize = 11,
    this.textAlign = TextAlign.center,
  });

  /// true: "I agree to …" (checkbox line); false: "By continuing you agree…".
  final bool agreeStyle;
  final double fontSize;
  final TextAlign textAlign;

  @override
  State<SellerLegalText> createState() => _SellerLegalTextState();
}

class _SellerLegalTextState extends State<SellerLegalText> {
  late final TapGestureRecognizer _terms = TapGestureRecognizer()
    ..onTap = () => LegalLinks.open(LegalLinks.terms);
  late final TapGestureRecognizer _privacy = TapGestureRecognizer()
    ..onTap = () => LegalLinks.open(LegalLinks.privacy);

  @override
  void dispose() {
    _terms.dispose();
    _privacy.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final app = AppConfigController.siteTitle;
    final link = sellerText(
      size: widget.fontSize,
      weight: FontWeight.w700,
      color: SellerColors.primaryStrong,
    ).copyWith(decoration: TextDecoration.underline);
    return Text.rich(
      TextSpan(
        style: sellerText(
          size: widget.fontSize,
          height: 1.5,
          weight: FontWeight.w500,
          color: SellerColors.muted,
        ),
        children: [
          TextSpan(
            text: widget.agreeStyle
                ? l10n.onbAgreePrefixBrand(app)
                : l10n.onbLegalContinuePrefixBrand(app),
          ),
          TextSpan(text: l10n.onbSellerTerms, style: link, recognizer: _terms),
          TextSpan(
              text: widget.agreeStyle
                  ? l10n.onbAgreeJoiner
                  : l10n.onbLegalJoiner),
          TextSpan(
              text: l10n.onbPrivacyPolicy, style: link, recognizer: _privacy),
          TextSpan(text: l10n.onbLegalSuffixBrand(app)),
        ],
      ),
      textAlign: widget.textAlign,
    );
  }
}

/// Inline error line used under onboarding forms.
class SellerErrorText extends StatelessWidget {
  const SellerErrorText(this.message, {super.key, this.padding});

  final String message;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    if (message.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: padding ?? const EdgeInsets.fromLTRB(20, 0, 20, 8),
      child: Text(
        message,
        style: sellerText(
            size: 13, weight: FontWeight.w600, color: SellerColors.danger),
      ),
    );
  }
}

/// Top bar with a back arrow for onboarding steps reached from elsewhere.
class SellerOnbBackBar extends StatelessWidget {
  const SellerOnbBackBar({super.key, required this.onBack, this.trailing});

  /// Null hides the back arrow (the first step), keeping [trailing].
  final VoidCallback? onBack;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(8, 6, 12, 0),
      child: Row(
        children: [
          if (onBack != null)
            IconButton(
              onPressed: onBack,
              tooltip: context.l10n.commonBack,
              icon: PhosphorIcon(
                context.isRtl
                    ? PhosphorIconsBold.arrowRight
                    : PhosphorIconsBold.arrowLeft,
                size: 22,
                color: SellerColors.ink,
              ),
            ),
          const Spacer(),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}

/// "⋯" on the onboarding steps: sign out, or delete the account (an
/// applicant must be able to delete it without finishing — App Store
/// 5.1.1(v)).
class OnboardingAccountMenu extends StatelessWidget {
  const OnboardingAccountMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return PopupMenuButton<String>(
      key: const ValueKey('onboarding-account-menu'),
      tooltip: t.onbAccountMenu,
      icon: PhosphorIcon(PhosphorIconsBold.dotsThreeVertical,
          size: 22, color: SellerColors.ink),
      onSelected: (value) {
        switch (value) {
          case 'delete':
            Get.toNamed(AppRoutes.accountDeletion);
          case 'sign_out':
            AppNav.signOut();
        }
      },
      itemBuilder: (_) => [
        PopupMenuItem(value: 'sign_out', child: Text(t.profSignOut)),
        PopupMenuItem(
          value: 'delete',
          child: Text(t.profDeleteAccount,
              style: TextStyle(color: SellerColors.danger)),
        ),
      ],
    );
  }
}
