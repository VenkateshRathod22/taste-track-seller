import '../core/theme/seller_colors.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

/// Status-bar icons that stay readable on the current (light/dark) surface.
SystemUiOverlayStyle sellerOverlayStyle() => SellerColors.overlay;

/// Leaves the current page even when a snackbar is showing (a plain
/// `Get.back()` would only dismiss the snackbar).
void popPage() => Get.back(closeOverlays: true);
