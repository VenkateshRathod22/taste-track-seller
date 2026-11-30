import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../auth/auth_repository.dart';
import '../auth/session_guard.dart';
import '../models/auth_user.dart';
import '../models/seller_onboarding.dart';
import '../routes/app_routes.dart';
import '../../shell/main_shell_controller.dart';

abstract final class AppNav {
  static void back() => Get.back();

  /// Closes [route] (a screen's own route, from `ModalRoute.of(context)`)
  /// with [result] after a save. Unlike `Get.back()`, a snackbar on screen
  /// doesn't swallow it, and a dialog that opened above the screen meanwhile
  /// (the new-order alarm card) stays where it is instead of being popped
  /// in the screen's place.
  static void closeRoute(Route<Object?>? route, [Object? result]) {
    if (route == null) {
      final navigator = Get.key.currentState;
      if (navigator != null && navigator.canPop()) navigator.pop(result);
      return;
    }
    final navigator = route.navigator;
    if (navigator == null || !route.isActive) return;
    if (route.isCurrent) {
      navigator.pop(result);
    } else {
      navigator.removeRoute(route, result);
    }
  }

  static void offNamed(String route) => Get.offNamed(route);

  static void offAllNamed(String route) => Get.offAllNamed(route);

  static void toNamed(String route) => Get.toNamed(route);

  static void toTab(int index) {
    if (Get.isRegistered<MainShellController>()) {
      Get.find<MainShellController>().onTabTapped(index);
    }
  }

  static void toCreateAccount() => Get.toNamed(AppRoutes.createAccount);

  static void toBusinessDetails({bool replace = false}) {
    if (replace) {
      Get.offNamed(AppRoutes.businessDetails);
    } else {
      Get.toNamed(AppRoutes.businessDetails);
    }
  }

  /// Documents decide for themselves whether they're editable (draft) or a
  /// read-only status view (submitted / approved / suspended).
  static void toDocuments({bool replace = false}) {
    if (replace) {
      Get.offNamed(AppRoutes.documents);
    } else {
      Get.toNamed(AppRoutes.documents);
    }
  }

  static void toUnderReview({bool replace = false}) {
    if (replace) {
      Get.offAllNamed(AppRoutes.underReview);
    } else {
      Get.toNamed(AppRoutes.underReview);
    }
  }

  static void toSuspended() => Get.offAllNamed(AppRoutes.suspended);

  static void toMain({bool clearStack = false}) {
    if (clearStack) {
      Get.offAllNamed(AppRoutes.main);
    } else {
      Get.toNamed(AppRoutes.main);
    }
  }

  static void toPhoneAuth({bool clearStack = false}) {
    if (clearStack) {
      Get.offAllNamed(AppRoutes.phoneAuth);
    } else {
      Get.offNamed(AppRoutes.phoneAuth);
    }
  }

  /// Signs out and clears every seller-scoped controller and cache, then
  /// returns to phone sign-in.
  static Future<void> signOut() => SessionGuard.signOut();

  static void toSnapToList() => Get.toNamed(AppRoutes.snapToList);

  static void toOrderDetail(String id) =>
      Get.toNamed(AppRoutes.orderDetailWithId(id));

  static void toReviews() => Get.toNamed(AppRoutes.reviews);

  static void toNotifications() => Get.toNamed(AppRoutes.notifications);

  static void toAppearance() => Get.toNamed(AppRoutes.appearance);

  static void toLedger() => Get.toNamed(AppRoutes.ledger);

  static Future<dynamic>? toStoreSettings() =>
      Get.toNamed(AppRoutes.storeSettings);

  /// Opening hours editor; completes with the saved [StoreHours], or null
  /// when the seller backs out.
  static Future<dynamic>? toOpeningHours([StoreHours? current]) =>
      Get.toNamed(AppRoutes.openingHours, arguments: current);

  /// Routes a freshly authenticated seller based on profile / onboarding state.
  static Future<void> routeAfterAuth(AuthUser user) async {
    if (user.isNewUser) {
      Get.offAllNamed(AppRoutes.createAccount);
      return;
    }
    await routeFromOnboarding(clearStack: true);
  }

  /// Fetches onboarding and goes to the right step. If that fails (offline,
  /// server error) it hands over to the splash, which retries instead of
  /// dropping an approved seller into onboarding.
  static Future<void> routeFromOnboarding({bool clearStack = false}) async {
    final auth = Get.find<AuthRepository>();
    try {
      final onboarding = await auth.fetchOnboarding();
      _goToOnboarding(onboarding, replace: true, clearStack: clearStack);
    } catch (_) {
      if (!auth.isLoggedIn) return;
      Get.offAllNamed(AppRoutes.splash);
    }
  }

  static void goToOnboarding(SellerOnboarding onboarding,
      {bool replace = false, bool clearStack = false}) {
    _goToOnboarding(onboarding, replace: replace, clearStack: clearStack);
  }

  static void _goToOnboarding(
    SellerOnboarding onboarding, {
    required bool replace,
    bool clearStack = false,
  }) {
    if (onboarding.isApproved) {
      toMain(clearStack: true);
      return;
    }

    if (onboarding.isSuspended) {
      toSuspended();
      return;
    }

    if (onboarding.isPendingReview) {
      toUnderReview(replace: true);
      return;
    }

    // Draft, including a rejected application: back to the first step that
    // still needs work; documents show the rejection reasons.
    final route = switch (onboarding.onboardingStep) {
      'business_info' => AppRoutes.businessDetails,
      _ => AppRoutes.documents,
    };

    if (clearStack) {
      Get.offAllNamed(route);
    } else if (replace) {
      Get.offNamed(route);
    } else {
      Get.toNamed(route);
    }
  }
}
