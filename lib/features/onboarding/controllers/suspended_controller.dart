import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../../core/auth/auth_repository.dart';
import '../../../core/config/app_bootstrap.dart';
import '../../../core/config/app_config_controller.dart';
import '../../../core/config/legal_links.dart';
import '../../../core/navigation/app_nav.dart';

/// Shown while the store is suspended. Offers the operator's support
/// contacts (from bootstrap branding) and checks again on resume.
class SuspendedController extends GetxController with WidgetsBindingObserver {
  final isRefreshing = false.obs;
  final errorMessage = ''.obs;
  bool _left = false;

  AuthRepository get _auth => Get.find<AuthRepository>();

  AppBranding get branding => Get.isRegistered<AppConfigController>()
      ? Get.find<AppConfigController>().branding
      : const AppBranding();

  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addObserver(this);
    // Support contacts may have changed since the cached bootstrap.
    if (Get.isRegistered<AppConfigController>()) {
      Get.find<AppConfigController>().refresh();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) refreshStatus(silent: true);
  }

  Future<void> refreshStatus({bool silent = false}) async {
    if (isRefreshing.value || _left || isClosed) return;
    if (!silent) isRefreshing.value = true;
    errorMessage.value = '';
    try {
      final onboarding = await _auth.fetchOnboarding();
      if (_left || isClosed || onboarding.isSuspended) return;
      _left = true;
      AppNav.goToOnboarding(onboarding, clearStack: true);
    } catch (error) {
      if (!silent && !isClosed) errorMessage.value = _auth.mapAuthError(error);
    } finally {
      if (!isClosed) isRefreshing.value = false;
    }
  }

  void emailSupport() {
    final email = branding.supportEmail;
    if (email == null) return;
    LegalLinks.openUri(Uri(scheme: 'mailto', path: email));
  }

  void callSupport() {
    final phone = branding.supportPhone;
    if (phone == null) return;
    LegalLinks.openUri(
        Uri(scheme: 'tel', path: phone.replaceAll(RegExp(r'[^\d+]'), '')));
  }

  Future<void> signOut() => AppNav.signOut();

  @override
  void onClose() {
    WidgetsBinding.instance.removeObserver(this);
    super.onClose();
  }
}
