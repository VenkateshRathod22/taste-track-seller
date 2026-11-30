import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/widgets/load_error.dart';
import '../../../core/models/seller_onboarding.dart';
import '../../../core/theme/seller_colors.dart';
import '../../../core/widgets/address_picker_field.dart';
import '../controllers/business_details_controller.dart';
import '../../../core/navigation/shell_presence.dart';
import '../widgets/onboarding_widgets.dart';

class BusinessDetailsScreen extends GetView<BusinessDetailsController> {
  const BusinessDetailsScreen({super.key});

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
                child: Obx(() {
                  if (controller.isLoading.value) {
                    return Center(
                      child: CircularProgressIndicator(
                          color: SellerColors.primary),
                    );
                  }
                  if (controller.loadFailed.value) {
                    return LoadErrorPage(onRetry: controller.load);
                  }
                  return ListView(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    children: [
                      SellerOnbBackBar(
                        onBack: controller.hasLaterSteps.value ||
                                Navigator.of(context).canPop()
                            ? () => Navigator.of(context).canPop()
                                ? Get.back()
                                : controller.backToDocuments()
                            : null,
                        // Sign out / delete account before finishing.
                        trailing: ShellPresence.isUp
                            ? null
                            : const OnboardingAccountMenu(),
                      ),
                      SellerOnbHeader(
                        kicker: l10n.onbStepOf(1, 3),
                        title: l10n.onbBizTitle,
                        subtitle: l10n.onbBizSubtitle,
                      ),
                      const SellerStepper(step: 1),
                      SellerField(
                        label: l10n.onbStoreName,
                        child: SellerInput(
                          controller: controller.storeName,
                          maxLength: 160,
                          textCapitalization: TextCapitalization.words,
                        ),
                      ),
                      SellerField(
                        label: l10n.onbCategory,
                        child: Obx(
                          () => Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              for (final cat in controller.categories)
                                SellerChip(
                                  label: cat.name,
                                  icon: PhosphorIconsRegular.tag,
                                  selected:
                                      controller.categoryId.value == cat.id,
                                  onTap: () => controller.selectCategory(cat),
                                ),
                            ],
                          ),
                        ),
                      ),
                      SellerField(
                        label: l10n.onbBusinessType,
                        child: Obx(
                          () => Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              for (final type in BusinessType.options)
                                SellerChip(
                                  label: BusinessType.label(l10n, type),
                                  selected:
                                      controller.businessType.value == type,
                                  onTap: () => controller.selectType(type),
                                ),
                            ],
                          ),
                        ),
                      ),
                      SellerField(
                        label: l10n.onbPickupAddress,
                        child: AddressPickerField(
                          picker: controller.address,
                          hint: l10n.onbAddressHint,
                        ),
                      ),
                      SellerField(
                        label: l10n.onbShortBio,
                        child: SellerInput(
                          controller: controller.bio,
                          maxLines: 3,
                          maxLength: 5000,
                          hint: l10n.onbBioHint,
                        ),
                      ),
                      Obx(() => SellerErrorText(
                            controller.errorMessage.value.isNotEmpty
                                ? controller.errorMessage.value
                                : controller.address.error.value,
                          )),
                      const SizedBox(height: 82),
                    ],
                  );
                }),
              ),
              SellerStickyBar(
                child: Obx(
                  () => SellerPrimaryButton(
                    label: controller.isSaving.value
                        ? l10n.commonSaving
                        : l10n.onbContinueToDocuments,
                    loading: controller.isSaving.value,
                    onPressed: controller.isLoading.value ||
                            controller.loadFailed.value
                        ? null
                        : controller.continueToDocuments,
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
