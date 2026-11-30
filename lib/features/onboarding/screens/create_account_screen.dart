import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/config/app_config_controller.dart';
import '../../../core/i18n/l10n.dart';
import '../../../core/theme/seller_colors.dart';
import '../controllers/create_account_controller.dart';
import '../widgets/onboarding_widgets.dart';

class CreateAccountScreen extends GetView<CreateAccountController> {
  const CreateAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SellerColors.overlay,
      child: Scaffold(
        backgroundColor: SellerColors.page,
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  children: [
                    SellerOnbHeader(
                      kicker: l10n
                          .onbCreateKickerBrand(AppConfigController.siteTitle)
                          .toUpperCase(),
                      title: l10n.onbCreateTitle,
                      subtitle: l10n.onbCreateSubtitle,
                    ),
                    SellerField(
                      label: l10n.onbFullName,
                      child: SellerInput(
                        controller: controller.fullName,
                        maxLength: 120,
                        textCapitalization: TextCapitalization.words,
                      ),
                    ),
                    SellerField(
                      label: l10n.onbEmail,
                      child: SellerInput(
                        controller: controller.email,
                        keyboardType: TextInputType.emailAddress,
                        textDirection: TextDirection.ltr,
                        autocorrect: false,
                        maxLength: 190,
                      ),
                    ),
                    SellerField(
                      label: l10n.onbPhone,
                      child: Obx(
                        () => Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 13, vertical: 12),
                          decoration: BoxDecoration(
                            color: SellerColors.surface,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: SellerColors.border),
                          ),
                          child: Row(
                            children: [
                              PhosphorIcon(
                                PhosphorIconsFill.checkCircle,
                                size: 18,
                                color: SellerColors.success,
                              ),
                              const SizedBox(width: 9),
                              Expanded(
                                child: Text(
                                  controller.phone.value.isEmpty
                                      ? l10n.onbVerifiedPhone
                                      // Isolated so the +number stays LTR
                                      // inside an RTL row.
                                      : '\u2066${controller.phone.value}\u2069',
                                  style: sellerText(
                                    size: 14,
                                    weight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              Text(
                                l10n.onbVerified,
                                style: sellerText(
                                  size: 12,
                                  weight: FontWeight.w800,
                                  color: SellerColors.successInk,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
                      child: Obx(
                        () => Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Semantics(
                              checked: controller.agreed.value,
                              child: GestureDetector(
                                onTap: () => controller.agreed.value =
                                    !controller.agreed.value,
                                child: Container(
                                  width: 22,
                                  height: 22,
                                  decoration: BoxDecoration(
                                    color: controller.agreed.value
                                        ? SellerColors.primary
                                        : SellerColors.surface,
                                    borderRadius: BorderRadius.circular(6),
                                    border: Border.all(
                                      color: controller.agreed.value
                                          ? SellerColors.primary
                                          : SellerColors.border,
                                    ),
                                  ),
                                  child: controller.agreed.value
                                      ? Center(
                                          child: PhosphorIcon(
                                            PhosphorIconsBold.check,
                                            size: 13,
                                            color: SellerColors.onPrimary,
                                          ),
                                        )
                                      : null,
                                ),
                              ),
                            ),
                            const SizedBox(width: 11),
                            const Expanded(
                              child: SellerLegalText(
                                agreeStyle: true,
                                fontSize: 12,
                                textAlign: TextAlign.start,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Obx(() => SellerErrorText(controller.errorMessage.value)),
                    const SizedBox(height: 82),
                  ],
                ),
              ),
              SellerStickyBar(
                child: Obx(
                  () => SellerPrimaryButton(
                    label: controller.isLoading.value
                        ? l10n.commonSaving
                        : l10n.onbCreateAccountContinue,
                    loading: controller.isLoading.value,
                    onPressed: controller.submit,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
