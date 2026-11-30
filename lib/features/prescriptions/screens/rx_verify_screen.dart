import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';
import 'package:rapidmart_ui/rapidmart_ui.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/widgets/load_error.dart';
import '../../../core/navigation/app_nav.dart';
import '../../../core/theme/seller_colors.dart';
import '../../../core/widgets/seller_ui.dart';
import '../controllers/rx_verify_controller.dart';
import '../widgets/rx_widgets.dart';

/// Check the prescription against the order's items, then approve or reject.
class RxVerifyScreen extends GetView<RxVerifyController> {
  const RxVerifyScreen({super.key});

  Future<void> _approve(BuildContext context) async {
    final t = context.l10n;
    final error = await controller.approve();
    if (!context.mounted) return;
    RapidToast.outcome(error, success: t.rxVerified);
    if (error == null) AppNav.back();
  }

  Future<void> _reject(BuildContext context) async {
    final t = context.l10n;
    final choice = await showRxRejectSheet(context, controller.reasons);
    if (choice == null || !context.mounted) return;
    final error = await controller.reject(choice.code, choice.note);
    if (!context.mounted) return;
    RapidToast.outcome(error, success: t.rxOrderRejected);
    if (error == null) AppNav.back();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return SellerScaffold(
      header: SellerPageHeader(
        leading: SellerIconBtn(
          icon: context.isRtl
              ? PhosphorIconsRegular.arrowRight
              : PhosphorIconsRegular.arrowLeft,
          plain: true,
          onTap: AppNav.back,
        ),
        title: t.rxVerifyTitle,
      ),
      body: Obx(() {
        final order = controller.order.value;
        if (controller.isLoading.value && order == null) {
          return const Center(child: CircularProgressIndicator(strokeWidth: 2));
        }
        if (order == null) {
          return ListView(children: [
            const SizedBox(height: 40),
            LoadErrorPage(onRetry: controller.load),
          ]);
        }
        final pending = order.awaitsPrescriptionReview && order.isPending;
        return ListView(
          padding: const EdgeInsets.only(top: 12, bottom: 120),
          children: [
            for (final prescription in order.prescriptions)
              SellerCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(t.rxRequestTitle(prescription.id),
                              style: sText(size: 15, weight: FontWeight.w800)),
                        ),
                        SellerBadge(
                          label: prescription.isApproved
                              ? t.rxApprovedBefore
                              : t.rxNewBadge,
                          variant: prescription.isApproved
                              ? SellerBadgeVariant.success
                              : SellerBadgeVariant.warning,
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                        rxPatientLine(t,
                            name:
                                prescription.patientName ?? order.customerName),
                        style: sText(size: 13, color: SellerColors.muted)),
                    if (prescription.notes != null &&
                        prescription.notes!.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child:
                            Text(prescription.notes!, style: sText(size: 13)),
                      ),
                    const SizedBox(height: 10),
                    RxFilesStrip(files: prescription.files),
                  ],
                ),
              ),
            SellerMLabel(t.rxOrderItems),
            SellerCard(
              child: Column(
                children: [
                  for (final item in order.items)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        children: [
                          Text('${item.qty}×',
                              style: sText(size: 14, weight: FontWeight.w800)),
                          const SizedBox(width: 10),
                          Expanded(
                              child: Text(item.title, style: sText(size: 14))),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            if (!pending)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  order.rxStatus == 'approved'
                      ? t.rxAlreadyVerified
                      : t.rxNoLongerPending,
                  style: sText(size: 13, color: SellerColors.muted),
                ),
              ),
          ],
        );
      }),
      bottomBar: Obx(() {
        final order = controller.order.value;
        if (order == null ||
            !(order.awaitsPrescriptionReview && order.isPending)) {
          return const SizedBox.shrink();
        }
        final busy = controller.isSubmitting.value;
        return SellerStickyFooter(
          child: Row(
            children: [
              Expanded(
                child: SellerPrimaryBtn(
                  label: t.rxReject,
                  ghost: true,
                  onPressed: busy ? null : () => _reject(context),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: SellerPrimaryBtn(
                  label: t.rxApprove,
                  icon: PhosphorIconsBold.check,
                  loading: busy,
                  onPressed: busy ? null : () => _approve(context),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
