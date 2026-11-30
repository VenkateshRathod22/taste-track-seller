import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart' show Bidi;
import 'package:phosphor_icons/phosphor_icons.dart';

import '../i18n/l10n.dart';
import '../theme/seller_colors.dart';

/// True for right-to-left languages (Arabic, Urdu, ...) — generalises what
/// used to be a hard-coded `languageCode == 'ar'` check so every bundled RTL
/// language gets the same treatment (direction, fonts, letter-spacing).
/// Uses intl's own CLDR-backed list rather than hand-maintaining one.
bool get isRtlLanguage => Bidi.isRtlLanguage(Get.locale?.languageCode ?? 'en');

/// Plus Jakarta Sans only covers Latin, so non-Latin scripts
/// need a fallback family with the right glyphs. Arabic and Urdu additionally
/// get `letterSpacing` zeroed in [sText] since tracking breaks letter joining
/// in both scripts.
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

TextStyle sText({
  double size = 14,
  FontWeight weight = FontWeight.w600,
  Color? color,
  double height = 1.3,
  double letterSpacing = 0,
}) =>
    GoogleFonts.plusJakartaSans(
      fontSize: size,
      fontWeight: weight,
      color: color ?? SellerColors.ink,
      height: height,
      letterSpacing: isRtlLanguage ? 0 : letterSpacing,
    ).copyWith(fontFamilyFallback: _scriptFallback);

/// Numbers (amounts, quantities, order numbers, phones): the body font,
/// with tabular figures so digits line up in columns and totals.
TextStyle sMono({
  double size = 14,
  FontWeight weight = FontWeight.w600,
  Color? color,
}) =>
    GoogleFonts.plusJakartaSans(
      fontSize: size,
      fontWeight: weight,
      color: color ?? SellerColors.ink,
      fontFeatures: const [FontFeature.tabularFigures()],
    ).copyWith(fontFamilyFallback: _scriptFallback);

class SellerScaffold extends StatelessWidget {
  const SellerScaffold({
    super.key,
    required this.body,
    this.header,
    this.fab,
    this.bottomBar,
    this.extendBody = false,
  });

  final Widget? header;
  final Widget body;
  final Widget? fab;
  final Widget? bottomBar;
  final bool extendBody;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SellerColors.page,
      extendBody: extendBody,
      body: Stack(
        children: [
          Column(
            children: [
              if (header != null) header!,
              Expanded(child: body),
            ],
          ),
          if (fab != null)
            PositionedDirectional(end: 18, bottom: 18, child: fab!),
        ],
      ),
      bottomNavigationBar: bottomBar,
    );
  }
}

class SellerPageHeader extends StatelessWidget {
  const SellerPageHeader({
    super.key,
    this.title,
    this.leading,
    this.trailing,
    this.child,
  });

  final String? title;
  final Widget? leading;
  final Widget? trailing;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: SellerColors.surface,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
          child: child ??
              Row(
                children: [
                  if (leading != null) ...[leading!, const SizedBox(width: 12)],
                  if (title != null)
                    Expanded(
                      child: Text(
                        title!,
                        style: sText(
                          size: 21,
                          weight: FontWeight.w800,
                          letterSpacing: -0.02 * 21,
                        ),
                      ),
                    )
                  else
                    const Spacer(),
                  if (trailing != null) trailing!,
                ],
              ),
        ),
      ),
    );
  }
}

class SellerIconBtn extends StatelessWidget {
  const SellerIconBtn({
    super.key,
    required this.icon,
    this.onTap,
    this.soft = false,
    this.plain = false,
    this.dot = false,
    this.size = 40,
  });

  final IconData icon;
  final VoidCallback? onTap;
  final bool soft;
  final bool plain;
  final bool dot;
  final double size;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: plain
              ? Colors.transparent
              : soft
                  ? SellerColors.primarySoft
                  : SellerColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: plain || soft ? null : Border.all(color: SellerColors.border),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            PhosphorIcon(
              icon,
              size: 20,
              color: soft ? SellerColors.primary : SellerColors.ink,
            ),
            if (dot)
              PositionedDirectional(
                top: 9,
                end: 9,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: SellerColors.primary,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class SellerBadge extends StatelessWidget {
  const SellerBadge({
    super.key,
    required this.label,
    this.variant = SellerBadgeVariant.neutral,
    this.icon,
  });

  final String label;
  final SellerBadgeVariant variant;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final (Color bg, Color fg) = switch (variant) {
      SellerBadgeVariant.ai => (
          SellerColors.primarySoft,
          SellerColors.primaryStrong
        ),
      SellerBadgeVariant.neu => (SellerColors.primary, SellerColors.onPrimary),
      SellerBadgeVariant.success => (
          SellerColors.successSoft,
          SellerColors.successInk
        ),
      SellerBadgeVariant.warning => (
          SellerColors.warningSoft,
          SellerColors.warning
        ),
      SellerBadgeVariant.danger => (
          SellerColors.dangerSoft,
          SellerColors.danger
        ),
      SellerBadgeVariant.neutral => (SellerColors.field, SellerColors.muted),
      SellerBadgeVariant.prepaid => (
          SellerColors.successSoft,
          SellerColors.successInk
        ),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            PhosphorIcon(icon!, size: 12, color: fg),
            const SizedBox(width: 4),
          ],
          Text(label,
              style: sText(size: 11, weight: FontWeight.w700, color: fg)),
        ],
      ),
    );
  }
}

enum SellerBadgeVariant { ai, neu, success, warning, danger, neutral, prepaid }

class SellerTabChip extends StatelessWidget {
  const SellerTabChip({
    super.key,
    required this.label,
    required this.active,
    this.count,
    this.onTap,
  });

  final String label;
  final bool active;
  final String? count;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: active ? SellerColors.primary : SellerColors.surface,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
              color: active ? SellerColors.primary : SellerColors.border),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: sText(
                size: 13,
                weight: FontWeight.w700,
                color: active ? SellerColors.onPrimary : SellerColors.ink,
              ),
            ),
            if (count != null) ...[
              const SizedBox(width: 6),
              Text(
                count!,
                style: sText(
                  size: 11,
                  weight: FontWeight.w700,
                  color: active
                      ? SellerColors.onPrimary.withValues(alpha: 0.8)
                      : SellerColors.muted,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class SellerTabsRow extends StatelessWidget {
  const SellerTabsRow({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 10, 0, 12),
      child: SizedBox(
        height: 38,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          itemCount: children.length,
          separatorBuilder: (_, __) => const SizedBox(width: 8),
          itemBuilder: (_, i) => Align(
            alignment: Alignment.center,
            child: children[i],
          ),
        ),
      ),
    );
  }
}

class SellerStatTile extends StatelessWidget {
  const SellerStatTile({
    super.key,
    required this.icon,
    required this.value,
    required this.label,
    this.delta,
    this.deltaUp = true,
  });

  final IconData icon;
  final String value;
  final String label;
  final String? delta;
  final bool deltaUp;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 13, 14, 13),
      decoration: BoxDecoration(
        color: SellerColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: SellerColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: SellerColors.primarySoft,
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Center(
                  child:
                      PhosphorIcon(icon, size: 16, color: SellerColors.primary),
                ),
              ),
              const Spacer(),
              if (delta != null)
                Row(
                  children: [
                    PhosphorIcon(
                      deltaUp
                          ? PhosphorIconsBold.trendUp
                          : PhosphorIconsBold.trendDown,
                      size: 12,
                      color:
                          deltaUp ? SellerColors.success : SellerColors.danger,
                    ),
                    const SizedBox(width: 2),
                    Text(
                      delta!,
                      style: sText(
                        size: 11,
                        weight: FontWeight.w700,
                        color: deltaUp
                            ? SellerColors.success
                            : SellerColors.danger,
                      ),
                    ),
                  ],
                ),
            ],
          ),
          const SizedBox(height: 9),
          Text(
            value,
            style: sText(
                size: 23, weight: FontWeight.w800, letterSpacing: -0.02 * 23),
          ),
          Text(
            label,
            style: sText(
                size: 12, weight: FontWeight.w500, color: SellerColors.muted),
          ),
        ],
      ),
    );
  }
}

class SellerSectionTitle extends StatelessWidget {
  const SellerSectionTitle(
      {super.key, required this.title, this.action, this.onAction});

  final String title;
  final String? action;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 6, 20, 10),
      child: Row(
        children: [
          Text(
            title,
            style: sText(
                size: 16, weight: FontWeight.w800, letterSpacing: -0.01 * 16),
          ),
          const Spacer(),
          if (action != null)
            GestureDetector(
              onTap: onAction,
              child: Text(
                action!,
                style: sText(
                    size: 13,
                    weight: FontWeight.w700,
                    color: SellerColors.primaryStrong),
              ),
            ),
        ],
      ),
    );
  }
}

class SellerCard extends StatelessWidget {
  const SellerCard({
    super.key,
    required this.child,
    this.margin = const EdgeInsets.fromLTRB(20, 0, 20, 10),
    this.padding,
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry margin;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: margin,
        padding: padding,
        decoration: BoxDecoration(
          color: SellerColors.surface,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: SellerColors.border),
        ),
        child: child,
      ),
    );
  }
}

class SellerPrimaryBtn extends StatelessWidget {
  const SellerPrimaryBtn({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.ghost = false,
    this.small = false,
    this.expand = true,
    this.loading = false,
  });

  final String label;

  /// Null disables the button (dimmed, not tappable).
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool ghost;
  final bool small;
  final bool expand;

  /// Shows a spinner in place of the icon and ignores taps — use while the
  /// action is in flight so a double tap can't fire it twice.
  final bool loading;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null && !loading;
    final bg = ghost ? SellerColors.field : SellerColors.primary;
    final fg = ghost ? SellerColors.ink : SellerColors.onPrimary;
    final iconSize = small ? 15.0 : 17.0;
    final child = Opacity(
      // Loading keeps full colour (it's busy, not unavailable).
      opacity: onPressed == null && !loading ? 0.5 : 1,
      child: Material(
        color: bg,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          onTap: enabled ? onPressed : null,
          borderRadius: BorderRadius.circular(14),
          child: Padding(
            padding: EdgeInsets.symmetric(
              vertical: small ? 11 : 13,
              horizontal: small ? 14 : 16,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
              children: [
                if (loading) ...[
                  SizedBox(
                    width: iconSize - 2,
                    height: iconSize - 2,
                    child: CircularProgressIndicator(strokeWidth: 2, color: fg),
                  ),
                  const SizedBox(width: 8),
                ] else if (icon != null) ...[
                  PhosphorIcon(icon!, size: iconSize, color: fg),
                  const SizedBox(width: 7),
                ],
                Flexible(
                  child: Text(
                    label,
                    overflow: TextOverflow.ellipsis,
                    style: sText(
                      size: small ? 13 : 14,
                      weight: FontWeight.w800,
                      color: fg,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    return Semantics(
      button: true,
      enabled: enabled,
      child: expand ? SizedBox(width: double.infinity, child: child) : child,
    );
  }
}

class SellerStickyFooter extends StatelessWidget {
  const SellerStickyFooter({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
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

class SellerMLabel extends StatelessWidget {
  const SellerMLabel(this.label, {super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 18, 22, 8),
      child: Text(
        label.toUpperCase(),
        style: sText(
          size: 12,
          weight: FontWeight.w700,
          color: SellerColors.muted,
          // Tracking breaks Arabic letter joining, so only apply it in LTR.
          letterSpacing: context.isRtl ? 0 : 0.04 * 12,
        ),
      ),
    );
  }
}
