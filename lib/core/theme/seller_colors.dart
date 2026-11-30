import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:rapidmart_ui/rapidmart_ui.dart';

/// Seller design tokens. Each reads the active brightness from [RapidBrand],
/// so the whole app follows the light/dark setting without per-screen code.
/// These are getters, not constants — don't use them inside `const`.
abstract final class SellerColors {
  static bool get _dark => RapidBrand.brightness == Brightness.dark;

  static Color get primary => const Color(0xFFE8590C);
  static Color get primaryStrong =>
      _dark ? const Color(0xFFFF8A4C) : const Color(0xFFC2410C);
  static Color get primarySoft =>
      _dark ? const Color(0xFF3A2416) : const Color(0xFFFDEEE3);
  static Color get ink =>
      _dark ? const Color(0xFFF3EEEA) : const Color(0xFF1A1512);
  static Color get muted =>
      _dark ? const Color(0xFFA89F97) : const Color(0xFF8A8078);
  static Color get border =>
      _dark ? const Color(0xFF34302C) : const Color(0xFFEEE8E2);
  static Color get field =>
      _dark ? const Color(0xFF26231F) : const Color(0xFFF6F2EE);
  static Color get surface =>
      _dark ? const Color(0xFF1C1A18) : const Color(0xFFFFFFFF);
  static Color get page =>
      _dark ? const Color(0xFF121110) : const Color(0xFFF6F2EE);
  static Color get success =>
      _dark ? const Color(0xFF34C46A) : const Color(0xFF16A34A);
  static Color get successSoft =>
      _dark ? const Color(0xFF15301F) : const Color(0xFFDCFCE7);
  static Color get warning =>
      _dark ? const Color(0xFFE0A63A) : const Color(0xFFB4790B);
  static Color get warningSoft =>
      _dark ? const Color(0xFF332812) : const Color(0xFFFBEFCE);
  static Color get danger =>
      _dark ? const Color(0xFFF06A6A) : const Color(0xFFDC3B3B);
  static Color get dangerSoft =>
      _dark ? const Color(0xFF3A1A1A) : const Color(0xFFFDE4E4);

  /// Darker green for text/icons on [successSoft] (badges, "Verified").
  static Color get successInk =>
      _dark ? const Color(0xFF5BD68A) : const Color(0xFF0F7A3A);

  /// Text/icons drawn on [primary].
  static Color get onPrimary => Colors.white;

  /// Status bar for a screen with a [page]/[surface] background: dark icons
  /// in light mode, light icons in dark mode. Use with `AnnotatedRegion`.
  static SystemUiOverlayStyle get overlay =>
      (_dark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark)
          .copyWith(statusBarColor: Colors.transparent);

  /// Status bar over a [primary] (orange) header: always light icons.
  static SystemUiOverlayStyle get overlayOnPrimary =>
      SystemUiOverlayStyle.light.copyWith(statusBarColor: Colors.transparent);
}
