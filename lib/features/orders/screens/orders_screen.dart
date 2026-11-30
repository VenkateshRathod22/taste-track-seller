import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/widgets/load_error.dart';
import '../../../core/models/seller_order.dart';
import '../../../core/navigation/app_nav.dart';
import '../../../core/theme/seller_colors.dart';
import '../../../core/widgets/seller_ui.dart';
import '../../../shell/ui_helpers.dart';
import '../controllers/orders_controller.dart';
import '../widgets/order_actions.dart';
import '../widgets/order_widgets.dart';

class OrdersScreen extends GetView<OrdersController> {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: sellerOverlayStyle(),
      child: Scaffold(
        backgroundColor: SellerColors.page,
        body: Column(
          children: [
            SellerPageHeader(title: t.ordTitle),
            Obx(
              () => SellerTabsRow(
                children: [
                  for (final tab in SellerOrderStatus.values)
                    SellerTabChip(
                      label: tab.labelOf(t),
                      count: '${controller.countFor(tab)}',
                      active: controller.filter.value == tab,
                      onTap: () => controller.selectFilter(tab),
                    ),
                ],
              ),
            ),
            Expanded(child: Obx(() => _list(context, controller.current))),
          ],
        ),
      ),
    );
  }

  Widget _list(BuildContext context, OrderTabState tab) {
    final t = context.l10n;
    final items = tab.orders.toList(growable: false);
    if (items.isEmpty) {
      if (tab.isLoading.value || !tab.loaded && tab.error.value.isEmpty) {
        return Center(
            child: CircularProgressIndicator(color: SellerColors.primary));
      }
      final error = tab.error.value;
      if (error.isNotEmpty) {
        return RefreshIndicator(
          color: SellerColors.primary,
          onRefresh: controller.refreshAll,
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            children: [
              const SizedBox(height: 32),
              LoadErrorPage(onRetry: controller.refreshAll),
            ],
          ),
        );
      }
      return RefreshIndicator(
        color: SellerColors.primary,
        onRefresh: controller.refreshAll,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            SizedBox(
              height: 260,
              child: Center(
                child: Text(
                  switch (controller.filter.value) {
                    SellerOrderStatus.neu => t.ordEmptyNew,
                    SellerOrderStatus.cancelled => t.ordEmptyCancelled,
                    _ => t.ordEmpty,
                  },
                  textAlign: TextAlign.center,
                  style: sText(size: 14, color: SellerColors.muted),
                ),
              ),
            ),
          ],
        ),
      );
    }

    final showFooter =
        tab.hasMore || tab.isLoadingMore.value || tab.loadMoreFailed.value;
    return NotificationListener<ScrollNotification>(
      onNotification: (n) {
        if (n.metrics.extentAfter < 400) controller.loadMore();
        return false;
      },
      child: RefreshIndicator(
        color: SellerColors.primary,
        onRefresh: controller.refreshAll,
        child: ListView.builder(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.only(bottom: 16),
          itemCount: items.length + (showFooter ? 1 : 0),
          itemBuilder: (_, i) {
            if (i < items.length) return _OrderCard(order: items[i]);
            return _footer(t, tab);
          },
        ),
      ),
    );
  }

  Widget _footer(AppLocalizations t, OrderTabState tab) {
    if (tab.loadMoreFailed.value) {
      return LoadErrorInline(
        title: t.loadErrorMore,
        margin: const EdgeInsets.fromLTRB(20, 8, 20, 12),
        onRetry: controller.loadMore,
      );
    }
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Center(
        child: SizedBox(
          width: 22,
          height: 22,
          child: CircularProgressIndicator(
              strokeWidth: 2.4, color: SellerColors.primary),
        ),
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  const _OrderCard({required this.order});

  final SellerOrder order;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return SellerCard(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 12),
      onTap: () => AppNav.toOrderDetail(order.routeId),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Text('#${order.number}',
                    textDirection: TextDirection.ltr,
                    style: sMono(size: 13, color: SellerColors.primaryStrong)),
                const SizedBox(width: 10),
                OrderStatusBadge(order: order),
                if (order.isPickup) ...[
                  const SizedBox(width: 6),
                  SellerBadge(
                    label: t.ordPickup,
                    icon: PhosphorIconsFill.storefront,
                  ),
                ],
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    order.ago,
                    textAlign: TextAlign.end,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: sText(
                        size: 12.5,
                        weight: FontWeight.w500,
                        color: SellerColors.muted),
                  ),
                ),
              ],
            ),
          ),
          if (order.scheduledLabel != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 10),
              child: ScheduledOrderStrip(label: order.scheduledLabel!),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 12),
            child: Row(
              children: [
                Text(
                  '${order.itemCount}×',
                  textDirection: TextDirection.ltr,
                  style: sMono(size: 12, color: SellerColors.muted),
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: Text(
                    order.itemsSummaryOf(t),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: sText(size: 13, weight: FontWeight.w500),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 12),
            child: Row(
              children: [
                PhosphorIcon(PhosphorIconsRegular.userCircle,
                    size: 16, color: SellerColors.muted),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(order.customerNameOf(t),
                      overflow: TextOverflow.ellipsis,
                      style: sText(size: 13, color: SellerColors.muted)),
                ),
                const SizedBox(width: 8),
                Text(order.formatMoney(order.total), style: sMono(size: 13)),
              ],
            ),
          ),
          if (order.closedReason != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 12),
              child: Text(
                t.ordReasonLabel(order.closedReason!),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: sText(
                    size: 12.5,
                    weight: FontWeight.w500,
                    color: SellerColors.danger),
              ),
            ),
          if (OrderActionsBar.hasActions(order))
            Container(
              padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
              decoration: BoxDecoration(
                border: Border(top: BorderSide(color: SellerColors.border)),
              ),
              child: OrderActionsBar(order: order, small: true),
            ),
        ],
      ),
    );
  }
}
