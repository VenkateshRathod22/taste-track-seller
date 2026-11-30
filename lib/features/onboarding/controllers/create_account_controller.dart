import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/auth/auth_repository.dart';
import '../../../core/i18n/l10n.dart';
import '../../../core/navigation/app_nav.dart';

class CreateAccountController extends GetxController {
  final fullName = TextEditingController();
  final email = TextEditingController();
  final phone = ''.obs;
  // Consent must be an explicit tap, never pre-ticked.
  final agreed = false.obs;
  final isLoading = false.obs;
  final errorMessage = ''.obs;

  AuthRepository get _auth => Get.find<AuthRepository>();

  @override
  void onInit() {
    super.onInit();
    final user = _auth.user;
    if (user != null) {
      // Prefill only a real name (e.g. from Google/Apple), never a
      // server placeholder.
      if (user.name.trim().isNotEmpty) fullName.text = user.name.trim();
      email.text = user.email ?? '';
      phone.value = user.phone ?? '';
    }
  }

  Future<void> submit() async {
    if (isLoading.value) return;
    final name = fullName.text.trim();
    if (name.isEmpty) {
      errorMessage.value = l10n.onbErrFullName;
      return;
    }
    if (!agreed.value) {
      errorMessage.value = l10n.onbErrAgreeTerms;
      return;
    }

    isLoading.value = true;
    errorMessage.value = '';

    try {
      await _auth.updateProfile(
        name: name,
        email: email.text.trim().isEmpty ? null : email.text.trim(),
      );
      await _auth.markOnboardingComplete();
      AppNav.toBusinessDetails(replace: true);
    } catch (error) {
      errorMessage.value = _auth.mapAuthError(error);
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    fullName.dispose();
    email.dispose();
    super.onClose();
  }
}
