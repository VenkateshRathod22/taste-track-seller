import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';
import 'package:rapidmart_ui/rapidmart_ui.dart';

import '../../../core/auth/auth_repository.dart';
import '../../../core/i18n/l10n.dart';
import '../../../core/navigation/app_nav.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/theme/seller_colors.dart';
import '../../../core/widgets/seller_ui.dart';
import '../../earnings/controllers/earnings_controller.dart';

class PayoutSettingsController extends GetxController {
  final accountHolder = TextEditingController();
  final bankName = TextEditingController();
  final accountNumber = TextEditingController();
  final routingNumber = TextEditingController();
  final maskedAccount = ''.obs;

  /// `pending`, `verified` or `rejected`; empty when none is on file.
  final bankStatus = ''.obs;
  final isLoading = false.obs;
  final isSaving = false.obs;
  final errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _load();
  }

  Future<void> _load() async {
    isLoading.value = true;
    try {
      final onboarding = await Get.find<AuthRepository>().fetchOnboarding();
      final bank = onboarding.bankAccount;
      if (bank != null) {
        accountHolder.text = bank.accountHolder;
        bankName.text = bank.bankName;
        maskedAccount.value = bank.accountNumberMasked ?? '';
        routingNumber.text = bank.routingNumber ?? '';
        bankStatus.value = bank.status ?? 'pending';
      }
    } catch (e) {
      errorMessage.value = friendlyError(e);
    } finally {
      isLoading.value = false;
    }
  }

  /// [route] is the screen's own route, closed after a successful save.
  Future<void> save([Route<Object?>? route]) async {
    if (isSaving.value) return;
    if (accountHolder.text.trim().isEmpty ||
        bankName.text.trim().isEmpty ||
        accountNumber.text.trim().isEmpty) {
      errorMessage.value = l10n.profBankRequired;
      return;
    }
    isSaving.value = true;
    errorMessage.value = '';
    try {
      await Get.find<AuthRepository>().saveBankAccount(
        accountHolder: accountHolder.text.trim(),
        bankName: bankName.text.trim(),
        accountNumber: accountNumber.text.replaceAll(' ', '').trim(),
        routingNumber: routingNumber.text.trim().isEmpty
            ? null
            : routingNumber.text.trim(),
      );
      // New details go back to "pending" until the platform verifies them.
      if (Get.isRegistered<EarningsController>()) {
        Get.find<EarningsController>().markStale();
      }
      AppNav.closeRoute(route, true);
      RapidToast.success(bankStatus.value == 'verified'
          ? l10n.bankSavedReverify
          : l10n.profPayoutUpdated);
    } catch (e) {
      errorMessage.value = friendlyError(e);
    } finally {
      isSaving.value = false;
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

class PayoutSettingsScreen extends GetView<PayoutSettingsController> {
  const PayoutSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SellerColors.overlay,
      child: Scaffold(
        backgroundColor: SellerColors.page,
        body: Obx(() {
          if (controller.isLoading.value) {
            return Center(
                child: CircularProgressIndicator(color: SellerColors.primary));
          }
          return Column(
            children: [
              SellerPageHeader(
                child: Row(
                  children: [
                    SellerIconBtn(
                      icon: context.isRtl
                          ? PhosphorIconsRegular.arrowRight
                          : PhosphorIconsRegular.arrowLeft,
                      plain: true,
                      onTap: AppNav.back,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(t.profPayoutSettings,
                          style: sText(size: 18, weight: FontWeight.w800)),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                  children: [
                    if (controller.maskedAccount.value.isNotEmpty)
                      Padding(
                        padding: const EdgeInsetsDirectional.only(bottom: 12),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                t.profCurrentAccount(
                                    controller.maskedAccount.value),
                                style:
                                    sText(size: 13, color: SellerColors.muted),
                              ),
                            ),
                            if (controller.bankStatus.value.isNotEmpty)
                              SellerBadge(
                                label: switch (controller.bankStatus.value) {
                                  'verified' => t.bankStatusVerified,
                                  'rejected' => t.bankStatusRejected,
                                  _ => t.bankStatusPending,
                                },
                                variant: switch (controller.bankStatus.value) {
                                  'verified' => SellerBadgeVariant.success,
                                  'rejected' => SellerBadgeVariant.danger,
                                  _ => SellerBadgeVariant.warning,
                                },
                              ),
                          ],
                        ),
                      ),
                    Container(
                      margin: const EdgeInsets.only(bottom: 14),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: SellerColors.field,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          PhosphorIcon(PhosphorIconsRegular.shieldCheck,
                              size: 18, color: SellerColors.muted),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              switch (controller.bankStatus.value) {
                                'verified' => t.bankReverifyNotice,
                                'rejected' => t.bankRejectedNotice,
                                '' => t.bankFirstNotice,
                                _ => t.bankPendingNotice,
                              },
                              style: sText(
                                  size: 12.5,
                                  color: SellerColors.ink,
                                  height: 1.4),
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (controller.errorMessage.value.isNotEmpty)
                      Padding(
                        padding: const EdgeInsetsDirectional.only(bottom: 12),
                        child: Text(
                          controller.errorMessage.value,
                          style: sText(size: 13, color: SellerColors.danger),
                        ),
                      ),
                    Text(t.profAccountHolder,
                        style: sText(
                            size: 12,
                            weight: FontWeight.w700,
                            color: SellerColors.muted)),
                    const SizedBox(height: 6),
                    TextField(
                        controller: controller.accountHolder,
                        maxLength: 120,
                        textCapitalization: TextCapitalization.words,
                        style: sText(size: 14),
                        decoration: _dec()),
                    const SizedBox(height: 12),
                    Text(t.profBankName,
                        style: sText(
                            size: 12,
                            weight: FontWeight.w700,
                            color: SellerColors.muted)),
                    const SizedBox(height: 6),
                    TextField(
                        controller: controller.bankName,
                        maxLength: 120,
                        style: sText(size: 14),
                        decoration: _dec()),
                    const SizedBox(height: 12),
                    Text(t.profAccountNumberIban,
                        style: sText(
                            size: 12,
                            weight: FontWeight.w700,
                            color: SellerColors.muted)),
                    const SizedBox(height: 6),
                    _CodeField(
                        controller: controller.accountNumber, dec: _dec()),
                    const SizedBox(height: 12),
                    Text('${t.profBankCode} · ${t.commonOptional}',
                        style: sText(
                            size: 12,
                            weight: FontWeight.w700,
                            color: SellerColors.muted)),
                    const SizedBox(height: 6),
                    _CodeField(
                        controller: controller.routingNumber, dec: _dec()),
                    const SizedBox(height: 20),
                    SellerPrimaryBtn(
                      label: controller.isSaving.value
                          ? t.commonSaving
                          : t.profSaveBank,
                      loading: controller.isSaving.value,
                      onPressed: () => controller.save(ModalRoute.of(context)),
                    ),
                  ],
                ),
              ),
            ],
          );
        }),
      ),
    );
  }

  InputDecoration _dec() => InputDecoration(
        filled: true,
        counterText: '',
        fillColor: SellerColors.surface,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: SellerColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: SellerColors.primary, width: 1.5),
        ),
      );
}

/// Account number / IBAN / bank code: letters allowed (IBAN, SWIFT), always
/// left-to-right, no autocorrect, server limit 64.
class _CodeField extends StatelessWidget {
  const _CodeField({required this.controller, required this.dec});

  final TextEditingController controller;
  final InputDecoration dec;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.visiblePassword,
      textDirection: TextDirection.ltr,
      textCapitalization: TextCapitalization.characters,
      autocorrect: false,
      enableSuggestions: false,
      maxLength: 64,
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp(r'[A-Za-z0-9 \-]')),
      ],
      style: sText(size: 14),
      decoration: dec,
    );
  }
}
