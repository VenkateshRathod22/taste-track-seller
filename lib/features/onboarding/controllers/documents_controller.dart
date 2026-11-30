import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/auth/auth_repository.dart';
import '../../../core/data/upload_repository.dart';
import '../../../core/i18n/l10n.dart';
import '../../../core/models/seller_onboarding.dart';
import '../../../core/navigation/app_nav.dart';
import '../../../core/network/api_exception.dart';

/// Onboarding step 2 while the application is a draft (including one sent
/// back with rejection reasons); a read-only status view once it has been
/// submitted, approved or suspended (Profile → Documents).
class DocumentsController extends GetxController {
  DocumentsController({UploadRepository? uploads})
      : _uploads = uploads ?? UploadRepository();

  final UploadRepository _uploads;
  final ImagePicker _picker = ImagePicker();

  final onboarding = Rxn<SellerOnboarding>();
  final isLoading = false.obs;
  final loadFailed = false.obs;
  final uploadingType = RxnString();
  final isSavingBank = false.obs;
  final isSubmitting = false.obs;
  final errorMessage = ''.obs;

  final showBankForm = false.obs;
  final accountHolder = TextEditingController();
  final bankName = TextEditingController();
  final accountNumber = TextEditingController();
  final routingNumber = TextEditingController();

  AuthRepository get _auth => Get.find<AuthRepository>();

  /// Only a draft can change documents or be submitted.
  bool get readOnly => !(onboarding.value?.isDraft ?? true);
  bool get isBusy =>
      uploadingType.value != null || isSavingBank.value || isSubmitting.value;

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load() async {
    isLoading.value = true;
    loadFailed.value = false;
    errorMessage.value = '';
    try {
      final data = await _auth.fetchOnboarding();
      _syncFrom(data);
      final user = _auth.user;
      if (user != null && accountHolder.text.isEmpty) {
        accountHolder.text = user.name;
      }
    } catch (error) {
      loadFailed.value = true;
      errorMessage.value = _auth.mapAuthError(error);
    } finally {
      isLoading.value = false;
    }
  }

  void _syncFrom(SellerOnboarding data) {
    onboarding.value = data;
    final bank = data.bankAccount;
    if (bank != null) {
      accountHolder.text = bank.accountHolder;
      bankName.text = bank.bankName;
      routingNumber.text = bank.routingNumber ?? '';
    }
    // A rejected bank account must be re-entered.
    if (bank != null && bank.isRejected) showBankForm.value = true;
  }

  Future<void> uploadIdentity() => _pickAndUpload(
        type: SellerDocType.identity,
        source: ImageSource.gallery,
      );

  Future<void> captureSelfie() => _pickAndUpload(
        type: SellerDocType.selfie,
        source: ImageSource.camera,
        preferredCameraDevice: CameraDevice.front,
      );

  Future<void> uploadRegistration() => _pickAndUpload(
        type: SellerDocType.businessLicense,
        source: ImageSource.gallery,
      );

  Future<void> _pickAndUpload({
    required String type,
    required ImageSource source,
    CameraDevice preferredCameraDevice = CameraDevice.rear,
  }) async {
    if (readOnly || isBusy) return;
    errorMessage.value = '';
    try {
      final file = await _picker.pickImage(
        source: source,
        imageQuality: 85,
        // Keeps uploads well under the server's 10 MB limit.
        maxWidth: 2200,
        maxHeight: 2200,
        preferredCameraDevice: preferredCameraDevice,
      );
      if (file == null) return;

      uploadingType.value = type;
      final url = await _uploads.upload(
        file: File(file.path),
        folder: 'seller-documents',
      );
      final data = await _auth.uploadDocument(type: type, fileUrl: url);
      _syncFrom(data);
    } catch (error) {
      errorMessage.value = _auth.mapAuthError(error);
    } finally {
      uploadingType.value = null;
    }
  }

  void openBankForm() {
    if (readOnly) return;
    accountNumber.clear();
    showBankForm.value = true;
  }

  Future<void> addBank() async {
    if (readOnly || isBusy) return;
    if (accountHolder.text.trim().isEmpty ||
        bankName.text.trim().isEmpty ||
        accountNumber.text.trim().isEmpty) {
      errorMessage.value = l10n.onbErrBankFields;
      showBankForm.value = true;
      return;
    }

    isSavingBank.value = true;
    errorMessage.value = '';
    try {
      final data = await _auth.saveBankAccount(
        accountHolder: accountHolder.text.trim(),
        bankName: bankName.text.trim(),
        accountNumber: accountNumber.text.replaceAll(' ', '').trim(),
        routingNumber: routingNumber.text.trim().isEmpty
            ? null
            : routingNumber.text.trim(),
      );
      _syncFrom(data);
      accountNumber.clear();
      showBankForm.value = false;
    } catch (error) {
      errorMessage.value = _auth.mapAuthError(error);
    } finally {
      isSavingBank.value = false;
    }
  }

  void editBusinessDetails() => AppNav.toBusinessDetails(replace: true);

  Future<void> submitForReview() async {
    final data = onboarding.value;
    if (data == null || readOnly || isBusy) return;
    if (!data.readyToSubmit) {
      errorMessage.value = l10n.onbErrDocsIncomplete;
      return;
    }

    isSubmitting.value = true;
    errorMessage.value = '';
    try {
      await _auth.submitOnboarding();
      AppNav.toUnderReview(replace: true);
    } on ApiException catch (error) {
      errorMessage.value = _auth.mapAuthError(error);
      // e.g. 422 invalid_status: the application moved on elsewhere.
      if (error.code == 'invalid_status') await load();
    } catch (error) {
      errorMessage.value = _auth.mapAuthError(error);
    } finally {
      isSubmitting.value = false;
    }
  }

  @override
  void onClose() {
    accountHolder.dispose();
    bankName.dispose();
    accountNumber.dispose();
    routingNumber.dispose();
    super.onClose();
  }
}
