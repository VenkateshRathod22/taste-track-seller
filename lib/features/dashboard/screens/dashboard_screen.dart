import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/models/seller_order.dart';
import '../../../core/navigation/app_nav.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/theme/seller_colors.dart';
import '../../../core/widgets/seller_ui.dart';
import '../../../shell/ui_helpers.dart';
import '../../profile/widgets/hours_format.dart';
import '../../orders/widgets/order_widgets.dart';
import '../../store/widgets/busy_sheet.dart';
import '../controllers/dashboard_controller.dart';

class DashboardScreen extends GetView<DashboardController> {
  const DashboardScreen({super.key});

  String _greeting(AppLocalizations t) {
    final hour = DateTime.now().hour;
    if (hour < 12) return t.dashGreetingMorning;
    if (hour < 18) return t.dashGreetingAfternoon;
    return t.dashGreetingEvening;
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return GetBuilder<DashboardController>(
      builder: (_) => AnnotatedRegion<SystemUiOverlayStyle>(
        value: sellerOverlayStyle(),
        child: Scaffold(
          backgroundColor: SellerColors.page,
          body: Column(
            children: [
              SellerPageHeader(
                child: Row(
                  children: [
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                          width: 42,
                          height: 42,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: SellerColors.primary,
                            borderRadius: BorderRadius.circular(13),
                          ),
                          child: controller.storeInitial.isEmpty
                              ? PhosphorIcon(PhosphorIconsFill.storefront,
                                  size: 20, color: SellerColors.onPrimary)
                              : Text(
                                  controller.storeInitial,
                                  style: sText(
                                      size: 15,
                                      weight: FontWeight.w800,
                                      color: SellerColors.onPrimary),
                                ),
                        ),
                        if (controller.isVerified)
                          PositionedDirectional(
                            end: -3,
                            bottom: -3,
                            child: Tooltip(
                              message: t.dashVerifiedStore,
                              child: Container(
                                width: 17,
                                height: 17,
                                decoration: BoxDecoration(
                                  color: SellerColors.success,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                      color: SellerColors.surface, width: 2),
                                ),
                                child: Center(
                                  child: PhosphorIcon(PhosphorIconsBold.check,
                                      size: 9, color: SellerColors.onPrimary),
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _greeting(t),
                            style: sText(
                                size: 12,
                                weight: FontWeight.w500,
                                color: SellerColors.muted),
                          ),
                          Text(
                            controller.storeName ?? '',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: sText(
                                size: 17,
                                weight: FontWeight.w800,
                                letterSpacing: -0.01 * 17),
                          ),
                        ],
                      ),
                    ),
                    SellerIconBtn(
                      icon: PhosphorIconsRegular.bell,
                      dot: controller.unreadNotifications > 0,
                      onTap: () async {
                        await Get.toNamed(AppRoutes.notifications);
                        controller.loadData();
                      },
                    ),
                  ],
                ),
              ),
              Expanded(
                child: MediaQuery.removePadding(
                  context: context,
                  removeTop: true,
                  child: RefreshIndicator(
                    color: SellerColors.primary,
                    onRefresh: controller.loadData,
                    child: ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.fromLTRB(0, 12, 0, 16),
                      children: [
                        if (controller.errorMessage.isNotEmpty) _errorBanner(t),
                        if (!controller.hasLoaded && controller.isLoading)
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 48),
                            child: Center(child: CircularProgressIndicator()),
                          ),
                        if (controller.hasLoaded) ...[
                          _storeStatus(context),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: GridView.count(
                              crossAxisCount: 2,
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              mainAxisSpacing: 10,
                              crossAxisSpacing: 10,
                              childAspectRatio: 1.35,
                              children: [
                                SellerStatTile(
                                  icon: PhosphorIconsRegular.wallet,
                                  value: controller.revenueToday,
                                  label: t.dashEarningsToday,
                                ),
                                SellerStatTile(
                                  icon: PhosphorIconsRegular.shoppingBag,
                                  value: '${controller.ordersToday}',
                                  label: t.dashOrdersToday,
                                ),
                                SellerStatTile(
                                  icon: PhosphorIconsRegular.package,
                                  value: '${controller.activeListings}',
                                  label: t.dashActiveListings,
                                ),
                                GestureDetector(
                                  behavior: HitTestBehavior.opaque,
                                  onTap: () => AppNav.toTab(2),
                                  child: SellerStatTile(
                                    icon: PhosphorIconsRegular.clock,
                                    value: '${controller.pendingCount}',
                                    label: t.dashPending,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 12),
                          _posEntry(context),
                          _insightsEntry(context),
                          _insightCard(context),
                          _lowStock(context),
                          SellerSectionTitle(
                            title: t.dashRecentOrders,
                            action: t.commonSeeAll,
                            onAction: () => AppNav.toTab(2),
                          ),
                          Obx(() {
                            if (controller.recentOrders.isEmpty) {
                              return _ordersEmpty(t);
                            }
                            return Column(
                              children: controller.recentOrders
                                  .map((o) => _orderRow(t, o))
                                  .toList(),
                            );
                          }),
                          const SizedBox(height: 16),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// "Open · until 22:00" / "Closed · opens Mon 09:00" / "Paused".
  Widget _storeStatus(BuildContext context) {
    final t = context.l10n;
    var line = HoursFormat.of(context).status(controller.hours,
        acceptingOrders: controller.isAcceptingOrders);
    // A timed pause reads "Closed · back at 14:30" from the server; show it
    // in the paused colour.
    if (controller.storeStatus.isPaused &&
        line.tone != StoreStatusTone.paused) {
      line = StoreStatusLine(StoreStatusTone.paused, line.title, line.detail);
    }
    final (Color bg, Color fg) = switch (line.tone) {
      StoreStatusTone.open => (
          SellerColors.successSoft,
          SellerColors.successInk
        ),
      StoreStatusTone.closed => (SellerColors.field, SellerColors.muted),
      StoreStatusTone.paused => (
          SellerColors.warningSoft,
          SellerColors.warning
        ),
    };
    final paused = line.tone == StoreStatusTone.paused;
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(20, 0, 20, 12),
      child: Material(
        color: bg,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: () async {
            await AppNav.toStoreSettings();
            controller.loadData();
          },
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(12, 9, 10, 9),
            child: Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(color: fg, shape: BoxShape.circle),
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: Text.rich(
                    TextSpan(children: [
                      TextSpan(
                        text: line.title,
                        style:
                            sText(size: 13, weight: FontWeight.w800, color: fg),
                      ),
                      if (line.detail.isNotEmpty)
                        TextSpan(
                          text: ' · ${line.detail}',
                          style: sText(
                              size: 12.5, weight: FontWeight.w600, color: fg),
                        ),
                    ]),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                if (controller.storeStatus.isBusy && !paused) ...[
                  SellerBadge(
                    label: t.busyBadge(
                        controller.storeStatus.busyExtraMinutes ?? 0),
                    variant: SellerBadgeVariant.warning,
                  ),
                  const SizedBox(width: 6),
                ],
                if (controller.isAcceptingOrders != false)
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => showBusySheet(context),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: SellerColors.surface,
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(color: fg.withValues(alpha: 0.4)),
                      ),
                      child: Text(
                        t.busyButton,
                        style:
                            sText(size: 12, weight: FontWeight.w800, color: fg),
                      ),
                    ),
                  )
                else if (paused)
                  Text(
                    t.hoursManage,
                    style:
                        sText(size: 12.5, weight: FontWeight.w800, color: fg),
                  ),
                PhosphorIcon(
                  context.isRtl
                      ? PhosphorIconsRegular.caretLeft
                      : PhosphorIconsRegular.caretRight,
                  size: 14,
                  color: fg,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Entry to the in-store POS (docs/POS_PLAN.md §6).
  Widget _posEntry(BuildContext context) {
    final t = context.l10n;
    return SellerCard(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 12),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      onTap: () => Get.toNamed(AppRoutes.pos),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: SellerColors.primarySoft,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: PhosphorIcon(PhosphorIconsFill.cashRegister,
                  size: 18, color: SellerColors.primary),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(t.posTitle,
                    style: sText(size: 14, weight: FontWeight.w700)),
                Text(t.posEntryBody,
                    style: sText(size: 12, color: SellerColors.muted)),
              ],
            ),
          ),
          PhosphorIcon(
              context.isRtl
                  ? PhosphorIconsRegular.caretLeft
                  : PhosphorIconsRegular.caretRight,
              size: 16,
              color: SellerColors.muted),
        ],
      ),
    );
  }

  /// Entry to the Insights screen (sales analytics).
  Widget _insightsEntry(BuildContext context) {
    final t = context.l10n;
    return SellerCard(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 12),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      onTap: () => Get.toNamed(AppRoutes.insights),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: SellerColors.primarySoft,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: PhosphorIcon(PhosphorIconsFill.chartBar,
                  size: 18, color: SellerColors.primary),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(t.insTitle,
                    style: sText(size: 14, weight: FontWeight.w700)),
                Text(t.insEntryBody,
                    style: sText(size: 12, color: SellerColors.muted)),
              ],
            ),
          ),
          PhosphorIcon(
              context.isRtl
                  ? PhosphorIconsRegular.caretLeft
                  : PhosphorIconsRegular.caretRight,
              size: 16,
              color: SellerColors.muted),
        ],
      ),
    );
  }

  Widget _errorBanner(AppLocalizations t) {
    return SellerCard(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 12),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          PhosphorIcon(PhosphorIconsFill.warningCircle,
              size: 18, color: SellerColors.danger),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(t.dashLoadFailed,
                    style: sText(size: 13.5, weight: FontWeight.w700)),
                Text(
                  controller.errorMessage,
                  style: sText(size: 12, color: SellerColors.muted),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: controller.loadData,
            child: Text(t.commonRetry),
          ),
        ],
      ),
    );
  }

  /// Mirrors the backend's rule-based insight (SellerDashboardController)
  /// from the same figures, so it can be shown in the seller's language.
  ({String title, String body, String cta, int tab}) _insight(
      AppLocalizations t) {
    final lowStock = controller.lowStock.length;
    if (controller.pendingCount > 0) {
      return (
        title: t.dashInsightPendingTitle,
        body: t.dashInsightPendingBody(controller.pendingCount),
        cta: t.dashReviewOrders,
        tab: 2,
      );
    }
    if (lowStock > 0) {
      return (
        title: t.dashInsightLowStockTitle,
        body: t.dashInsightLowStockBody(lowStock),
        cta: t.dashRestock,
        tab: 1,
      );
    }
    if (controller.ordersToday > 0) {
      return (
        title: t.dashInsightGoodDayTitle,
        body: t.dashInsightGoodDayBody(controller.ordersToday),
        cta: t.dashAddProducts,
        tab: 1,
      );
    }
    return (
      title: t.dashInsightReadyTitle,
      body: t.dashInsightReadyBody,
      cta: t.dashAddProducts,
      tab: 1,
    );
  }

  Widget _insightCard(BuildContext context) {
    final t = context.l10n;
    final insight = _insight(t);
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: RadialGradient(
          center: AlignmentDirectional.topEnd,
          radius: 1.2,
          colors: [
            Color.lerp(SellerColors.primary, SellerColors.onPrimary, 0.14)!,
            SellerColors.primary,
            Color.lerp(SellerColors.primary, const Color(0xFF000000), 0.18)!,
          ],
          stops: const [0, 0.42, 1],
        ),
      ),
      child: Stack(
        children: [
          PositionedDirectional(
            end: -20,
            top: -20,
            child: PhosphorIcon(
              PhosphorIconsFill.sparkle,
              size: 130,
              color: SellerColors.onPrimary.withValues(alpha: 0.12),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                    decoration: BoxDecoration(
                      color: SellerColors.onPrimary.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Row(
                      children: [
                        PhosphorIcon(PhosphorIconsFill.sparkle,
                            size: 12, color: SellerColors.onPrimary),
                        const SizedBox(width: 4),
                        Text(
                          t.dashInsightsBadge,
                          style: sText(
                              size: 11,
                              weight: FontWeight.w800,
                              color: SellerColors.onPrimary),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                insight.title,
                style: sText(
                    size: 15,
                    weight: FontWeight.w800,
                    color: SellerColors.onPrimary),
              ),
              const SizedBox(height: 4),
              Text(
                insight.body,
                style: sText(
                    size: 14,
                    weight: FontWeight.w600,
                    color: SellerColors.onPrimary,
                    height: 1.4),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  const Spacer(),
                  GestureDetector(
                    onTap: () => AppNav.toTab(insight.tab),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: SellerColors.onPrimary,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Row(
                        children: [
                          Text(
                            insight.cta,
                            style: sText(
                                size: 12,
                                weight: FontWeight.w800,
                                color: SellerColors.primary),
                          ),
                          const SizedBox(width: 4),
                          PhosphorIcon(
                            context.isRtl
                                ? PhosphorIconsBold.arrowLeft
                                : PhosphorIconsBold.arrowRight,
                            size: 14,
                            color: SellerColors.primary,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _lowStock(BuildContext context) {
    final t = context.l10n;
    final items = controller.lowStock;
    if (items.isEmpty) return const SizedBox.shrink();
    return SellerCard(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 14),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      onTap: () => AppNav.toTab(1),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: SellerColors.warningSoft,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Center(
              child: PhosphorIcon(PhosphorIconsFill.warning,
                  size: 18, color: SellerColors.warning),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  t.dashLowStockCount(items.length),
                  style: sText(size: 14, weight: FontWeight.w700),
                ),
                Text(
                  items.map((p) {
                    final short = p.title.split(' ').take(2).join(' ');
                    final name =
                        p.option == null ? short : '$short (${p.option})';
                    return t.dashLowStockItem(name, p.stockQty);
                  }).join('  ·  '),
                  style: sText(
                      size: 12,
                      weight: FontWeight.w500,
                      color: SellerColors.muted),
                ),
              ],
            ),
          ),
          PhosphorIcon(
              context.isRtl
                  ? PhosphorIconsRegular.caretLeft
                  : PhosphorIconsRegular.caretRight,
              size: 16,
              color: SellerColors.muted),
        ],
      ),
    );
  }

  Widget _ordersEmpty(AppLocalizations t) {
    return SellerCard(
      padding: const EdgeInsets.fromLTRB(16, 22, 16, 20),
      child: Column(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: SellerColors.primarySoft,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Center(
              child: PhosphorIcon(
                PhosphorIconsRegular.receipt,
                size: 24,
                color: SellerColors.primary,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            t.dashNoOrdersTitle,
            style: sText(size: 15, weight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            t.dashNoOrdersBody,
            textAlign: TextAlign.center,
            style: sText(
                size: 12.5,
                weight: FontWeight.w500,
                color: SellerColors.muted,
                height: 1.4),
          ),
          const SizedBox(height: 14),
          GestureDetector(
            onTap: () => AppNav.toTab(1),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
              decoration: BoxDecoration(
                color: SellerColors.primarySoft,
                borderRadius: BorderRadius.circular(999),
                border: Border.all(color: SellerColors.primary),
              ),
              child: Text(
                t.dashAddProducts,
                style: sText(
                    size: 12.5,
                    weight: FontWeight.w800,
                    color: SellerColors.primaryStrong),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _orderRow(AppLocalizations t, SellerOrder order) {
    return SellerCard(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      onTap: () => AppNav.toOrderDetail(order.routeId),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('#${order.number}',
                    textDirection: TextDirection.ltr,
                    style: sMono(size: 13, color: SellerColors.primaryStrong)),
                const SizedBox(height: 4),
                Text(
                  [
                    order.customerNameOf(t),
                    t.ordItemCount(order.itemCount),
                    order.ago,
                  ].where((part) => part.isNotEmpty).join(' · '),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: sText(
                      size: 12.5,
                      weight: FontWeight.w500,
                      color: SellerColors.muted),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          OrderStatusBadge(order: order),
          const SizedBox(width: 10),
          Text(order.formatMoney(order.total), style: sMono(size: 14)),
        ],
      ),
    );
  }
}
