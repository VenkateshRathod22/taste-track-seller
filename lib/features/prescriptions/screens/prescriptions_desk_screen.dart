import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/widgets/load_error.dart';
import '../../../core/models/seller_order.dart';
import '../../../core/models/seller_prescription.dart';
import '../../../core/navigation/app_nav.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/theme/seller_colors.dart';
import '../../../core/widgets/seller_ui.dart';
import '../../earnings/widgets/list_states.dart';
import '../controllers/prescriptions_desk_controller.dart';
import '../widgets/rx_widgets.dart';

/// Pharmacy sellers only: prescriptions to verify and quotes to send.
class PrescriptionsDeskScreen extends GetView<PrescriptionsDeskController> {
  const PrescriptionsDeskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return SellerScaffold(
      header: SellerPageHeader(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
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
                  child: Text(t.rxDeskTitle,
                      style: sText(size: 21, weight: FontWeight.w800)),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Obx(() => SellerTabsRow(children: [
                  SellerTabChip(
                    label: t.rxTabVerify,
                    count: controller.verifyCount.value > 0
                        ? '${controller.verifyCount.value}'
                        : null,
                    active: controller.tab.value == RxDeskTab.verify,
                    onTap: () => controller.selectTab(RxDeskTab.verify),
                  ),
                  SellerTabChip(
                    label: t.rxTabRequests,
                    count: controller.requestCount.value > 0
                        ? '${controller.requestCount.value}'
                        : null,
                    active: controller.tab.value == RxDeskTab.requests,
                    onTap: () => controller.selectTab(RxDeskTab.requests),
                  ),
                  SellerTabChip(
                    label: t.rxTabQuoted,
                    active: controller.tab.value == RxDeskTab.quoted,
                    onTap: () => controller.selectTab(RxDeskTab.quoted),
                  ),
                ])),
          ],
        ),
      ),
      body: Obx(() {
        final tab = controller.tab.value;
        final empty = switch (tab) {
          RxDeskTab.verify => controller.orders.isEmpty,
          RxDeskTab.requests => controller.requests.isEmpty,
          RxDeskTab.quoted => controller.quoted.isEmpty,
        };
        if (controller.isLoading.value && empty) {
          return const Center(child: CircularProgressIndicator(strokeWidth: 2));
        }
        if (controller.error.value.isNotEmpty && empty) {
          return ListView(children: [
            const SizedBox(height: 40),
            LoadErrorPage(onRetry: controller.load),
          ]);
        }
        return RefreshIndicator(
          onRefresh: controller.load,
          child: NotificationListener<ScrollNotification>(
            // More than one page waiting: load the next near the end.
            onNotification: (n) {
              if (n.metrics.extentAfter < 400) controller.loadMore();
              return false;
            },
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.only(top: 12, bottom: 24),
              children: [
                if (empty)
                  ListMessageCard(
                    icon: PhosphorIconsRegular.prescription,
                    title: switch (tab) {
                      RxDeskTab.verify => t.rxEmptyVerify,
                      RxDeskTab.requests => t.rxEmptyRequests,
                      RxDeskTab.quoted => t.rxEmptyQuoted,
                    },
                  ),
                if (tab == RxDeskTab.verify)
                  for (final order in controller.orders)
                    _OrderCard(order: order, onOpen: () => _openOrder(order))
                else
                  for (final request in tab == RxDeskTab.requests
                      ? controller.requests
                      : controller.quoted)
                    _RequestCard(
                        request: request, onOpen: () => _openRequest(request)),
                if (controller.isLoadingMore.value)
                  const Padding(
                    padding: EdgeInsets.all(16),
                    child: Center(
                        child: CircularProgressIndicator(strokeWidth: 2)),
                  )
                else if (controller.loadMoreFailed.value)
                  LoadErrorInline(
                    title: t.loadErrorMore,
                    margin: const EdgeInsets.fromLTRB(20, 8, 20, 12),
                    onRetry: controller.loadMore,
                  ),
              ],
            ),
          ),
        );
      }),
    );
  }

  Future<void> _openOrder(SellerOrder order) async {
    await Get.toNamed(AppRoutes.rxVerifyWithId('${order.id}'));
    controller.load();
  }

  Future<void> _openRequest(SellerPrescription request) async {
    await Get.toNamed(AppRoutes.rxRequestWithId('${request.id}'));
    controller.load();
  }
}

class _OrderCard extends StatelessWidget {
  const _OrderCard({required this.order, required this.onOpen});

  final SellerOrder order;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return SellerCard(
      onTap: onOpen,
      child: Row(
        children: [
          PhosphorIcon(PhosphorIconsDuotone.prescription,
              size: 28, color: SellerColors.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('#${order.number}',
                    style: sText(size: 15, weight: FontWeight.w800)),
                const SizedBox(height: 2),
                Text(order.itemsSummaryOf(t),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: sText(size: 13, color: SellerColors.muted)),
                const SizedBox(height: 2),
                Text('${order.formatMoney(order.total)} · ${order.ago}',
                    style: sText(size: 12, color: SellerColors.muted)),
              ],
            ),
          ),
          SellerBadge(
              label: t.rxVerifyBadge, variant: SellerBadgeVariant.warning),
        ],
      ),
    );
  }
}

class _RequestCard extends StatelessWidget {
  const _RequestCard({required this.request, required this.onOpen});

  final SellerPrescription request;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final quote = request.quote;
    final badge = quote == null
        ? (request.openToNearby ? t.rxNearbyBadge : t.rxNewBadge)
        : switch (quote.status) {
            'sent' => t.rxQuoteSentBadge,
            'accepted' => t.rxQuoteAcceptedBadge,
            'declined' => t.rxQuoteDeclinedBadge,
            _ => t.rxQuoteExpiredBadge,
          };
    return SellerCard(
      onTap: onOpen,
      child: Row(
        children: [
          PhosphorIcon(PhosphorIconsDuotone.fileText,
              size: 28, color: SellerColors.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(t.rxRequestTitle(request.id),
                    style: sText(size: 15, weight: FontWeight.w800)),
                const SizedBox(height: 2),
                Text(
                  rxPatientLine(t,
                      name: request.patientName ??
                          request.patientInitials ??
                          request.customerName,
                      relation: request.patientRelation,
                      dob: request.patientDob,
                      ageBand: request.patientAgeBand),
                  style: sText(size: 13, color: SellerColors.muted),
                ),
                if (request.notes != null && request.notes!.isNotEmpty)
                  Text(request.notes!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: sText(size: 12, color: SellerColors.muted)),
              ],
            ),
          ),
          SellerBadge(
            label: badge,
            variant: quote == null
                ? SellerBadgeVariant.neu
                : SellerBadgeVariant.neutral,
          ),
        ],
      ),
    );
  }
}
