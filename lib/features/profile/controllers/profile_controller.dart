import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../core/auth/auth_repository.dart';
import '../../../core/data/prescriptions_repository.dart';
import '../../../core/i18n/l10n.dart';
import '../../../core/models/seller_onboarding.dart';
import '../../../core/navigation/app_nav.dart';
import '../../../core/notifications/notification_service.dart';
import '../../support/data/support_repository.dart';

class ProfileController extends GetxController {
  String storeName = '';

  /// First letter of the store name; empty → the avatar shows an icon.
  String initial = '';
  String category = '';
  String? logoUrl;
  double rating = 0;
  int orderCount = 0;
  String orderCountLabel = '0';
  int? responseTimeMinutes;
  int reviewCount = 0;
  bool isLoading = false;
  bool isSigningOut = false;
  SellerOnboarding? onboarding;

  /// Support tickets with an unread reply (Help → Support tickets badge).
  int supportUnread = 0;

  /// Prescriptions waiting at a pharmacy's desk (to verify + to quote).
  int rxWaiting = 0;

  /// Raw seller profile status from the server (draft, pending_review,
  /// approved, suspended); null until loaded.
  String? get sellerStatus => onboarding?.status;

  bool get isVerified => onboarding?.verificationStatus == 'verified';

  /// "—" until the first review; one decimal in the app's number format.
  String get ratingLabel {
    if (reviewCount == 0) return '—';
    final locale = Get.locale?.toLanguageTag() ?? 'en';
    return NumberFormat('0.0', locale).format(rating);
  }

  String get responseRate {
    final minutes = responseTimeMinutes;
    if (minutes == null || minutes <= 0) return '—';
    if (minutes >= 60) {
      return l10n.profResponseHours((minutes / 60).round().clamp(1, 99));
    }
    return l10n.profResponseMinutes(minutes);
  }

  @override
  void onInit() {
    super.onInit();
    loadData();
    if (Get.isRegistered<SellerRealtimeBus>()) {
      final bus = Get.find<SellerRealtimeBus>();
      ever(bus.supportTick, (_) => refreshBadges());
      ever(bus.prescriptionsTick, (_) => refreshBadges());
    }
  }

  /// The Help and prescription desk badges.
  Future<void> refreshBadges() async {
    var changed = false;
    try {
      final unread = await SupportRepository().unreadCount();
      changed |= unread != supportUnread;
      supportUnread = unread;
    } catch (_) {}
    if (onboarding?.module == 'pharmacy') {
      try {
        final counts = await PrescriptionsRepository().counts();
        final waiting = counts.verify + counts.requests;
        changed |= waiting != rxWaiting;
        rxWaiting = waiting;
      } catch (_) {}
    }
    if (changed && !isClosed) update();
  }

  Future<void> loadData() async {
    isLoading = true;
    update();
    final auth = Get.find<AuthRepository>();
    try {
      onboarding = await auth.fetchOnboarding();
      final o = onboarding!;
      storeName = o.storeName?.trim().isNotEmpty == true
          ? o.storeName!.trim()
          : (auth.user?.name.trim().isNotEmpty == true
              ? auth.user!.name.trim()
              : l10n.profStoreFallback);
      category = o.primaryCategory?.isNotEmpty == true
          ? o.primaryCategory!
          : BusinessType.label(l10n, o.businessType);
      logoUrl = o.logoUrl;
      rating = o.avgRating;
      reviewCount = o.reviewCount;
      orderCount = o.orderCount;
      orderCountLabel = o.orderCountLabel;
      responseTimeMinutes = o.responseTimeMinutes;
    } catch (_) {
      final name = auth.user?.name.trim() ?? '';
      if (storeName.isEmpty) {
        storeName = name.isNotEmpty ? name : l10n.profStoreFallback;
      }
    } finally {
      initial = storeName.isNotEmpty && storeName != l10n.profStoreFallback
          ? storeName.characters.first.toUpperCase()
          : '';
      isLoading = false;
      update();
    }
    refreshBadges();
  }

  Future<void> signOut() async {
    if (isSigningOut) return;
    isSigningOut = true;
    update();
    try {
      await AppNav.signOut();
    } finally {
      isSigningOut = false;
      if (!isClosed) update();
    }
  }
}
