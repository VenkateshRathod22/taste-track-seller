import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:phosphor_icons/phosphor_icons.dart';
import 'package:rapidmart_ui/rapidmart_ui.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/widgets/load_error.dart';
import '../../../core/models/seller_analytics.dart';
import '../../../core/money/money.dart';
import '../../../core/theme/seller_colors.dart';
import '../../../core/widgets/seller_ui.dart';
import '../controllers/insights_controller.dart';
import '../widgets/insights_charts.dart';

/// Sales analytics: range picker, headline figures, daily/hourly charts,
/// weekday × hour heatmap, best sellers, operations and ratings.
class InsightsScreen extends GetView<InsightsController> {
  const InsightsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SellerColors.overlay,
      child: Scaffold(
        backgroundColor: SellerColors.page,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SellerPageHeader(
              leading: SellerIconBtn(
                icon: context.isRtl
                    ? PhosphorIconsRegular.arrowRight
                    : PhosphorIconsRegular.arrowLeft,
                plain: true,
                onTap: Get.back,
              ),
              title: t.insTitle,
            ),
            Obx(() => SellerTabsRow(
                  children: [
                    for (final key in InsightsController.ranges)
                      SellerTabChip(
                        label: _rangeLabel(context, key),
                        active: controller.range.value == key,
                        onTap: () => key == 'custom'
                            ? _pickCustom(context)
                            : controller.selectRange(key),
                      ),
                  ],
                )),
            Expanded(
              child: Obx(() {
                final data = controller.data.value;
                if (data == null) {
                  if (controller.error.value.isNotEmpty &&
                      !controller.isLoading.value) {
                    return LoadErrorPage(onRetry: controller.load);
                  }
                  return Center(
                      child: CircularProgressIndicator(
                          color: SellerColors.primary));
                }
                return RefreshIndicator(
                  color: SellerColors.primary,
                  onRefresh: controller.load,
                  child: ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
                    children: [
                      if (controller.isLoading.value)
                        const LinearProgressIndicator(minHeight: 2),
                      _periodLine(context, data),
                      const SizedBox(height: 10),
                      _kpis(context, data),
                      const SizedBox(height: 16),
                      if (data.isEmpty)
                        _emptyCard(context)
                      else ...[
                        _section(
                          context,
                          data.days > 1 ? t.insSalesByDay : t.insOrdersByHour,
                          data.days > 1
                              ? DailyBars(
                                  days: data.daily,
                                  formatValue: (v) => Money.formatIn(
                                      v, data.currency,
                                      decimals: 0),
                                )
                              : HourlyBars(hourly: data.hourly),
                        ),
                        _section(context, t.insOperations, _ops(context, data)),
                        _section(
                            context, t.insBusyTimes, HeatmapGrid(data: data)),
                        _section(
                            context, t.insTopItems, _topItems(context, data)),
                        _section(
                            context, t.insRatings, _ratings(context, data)),
                      ],
                    ],
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  String _rangeLabel(BuildContext context, String key) {
    final t = context.l10n;
    return switch (key) {
      'today' => t.insRangeToday,
      '7d' => t.insRange7d,
      '30d' => t.insRange30d,
      _ => t.insRangeCustom,
    };
  }

  Future<void> _pickCustom(BuildContext context) async {
    final now = DateTime.now();
    final picked = await showDateRangePicker(
      context: context,
      firstDate: now.subtract(const Duration(days: 730)),
      lastDate: now,
      initialDateRange: controller.customFrom.value != null
          ? DateTimeRange(
              start: controller.customFrom.value!,
              end: controller.customTo.value ?? now)
          : DateTimeRange(
              start: now.subtract(const Duration(days: 13)), end: now),
    );
    if (picked == null) return;
    if (picked.end.difference(picked.start).inDays + 1 > 92) {
      RapidToast.warning(l10n.insRangeTooLong);
      return;
    }
    controller.setCustom(picked.start, picked.end);
  }

  Widget _periodLine(BuildContext context, SellerAnalytics data) {
    final t = context.l10n;
    final fmt = DateFormat.MMMd(t.localeName);
    final text = data.days <= 1
        ? fmt.format(data.from)
        : '${fmt.format(data.from)} – ${fmt.format(data.to)}';
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Text(
        '\u2066$text\u2069',
        style: sText(
            size: 12.5, weight: FontWeight.w600, color: SellerColors.muted),
      ),
    );
  }

  Widget _kpis(BuildContext context, SellerAnalytics data) {
    final t = context.l10n;
    String money(double v) => Money.formatIn(v, data.currency);
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
      childAspectRatio: 1.45,
      children: [
        _kpi(t.insSales, money(data.sales), change: data.salesChangePct),
        _kpi(t.insOrders, '${data.orders}', change: data.ordersChangePct),
        _kpi(t.insAvgOrder, money(data.avgOrderValue)),
        _kpi(t.insEarnings, money(data.earnings)),
        // Only when the store sells at a till too.
        if (data.hasInStore) ...[
          _kpi(t.insOnline, money(data.sales - data.inStoreSales)),
          _kpi(t.insInStore, money(data.inStoreSales)),
        ],
      ],
    );
  }

  Widget _kpi(String label, String value, {double? change}) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: SellerColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: SellerColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: sText(
                  size: 12,
                  weight: FontWeight.w600,
                  color: SellerColors.muted)),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: Text(value, style: sMono(size: 19, weight: FontWeight.w800)),
          ),
          if (change != null)
            Text(
              '\u2066${change >= 0 ? '+' : '−'}${change.abs().toStringAsFixed(0)}%\u2069',
              style: sText(
                size: 11.5,
                weight: FontWeight.w700,
                color: change >= 0 ? SellerColors.success : SellerColors.danger,
              ),
            )
          else
            const SizedBox(height: 14),
        ],
      ),
    );
  }

  Widget _section(BuildContext context, String title, Widget child) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Container(
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
        decoration: BoxDecoration(
          color: SellerColors.surface,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: SellerColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(title, style: sText(size: 14.5, weight: FontWeight.w800)),
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }

  Widget _ops(BuildContext context, SellerAnalytics data) {
    final t = context.l10n;
    String pct(double? v) => v == null
        ? '—'
        : '\u2066${v.toStringAsFixed(v >= 99.95 ? 0 : 1)}%\u2069';
    final rows = [
      (
        PhosphorIconsRegular.checkCircle,
        t.insAcceptance,
        pct(data.acceptanceRate)
      ),
      (
        PhosphorIconsRegular.timer,
        t.insPrepTime,
        data.avgPrepMinutes == null
            ? '—'
            : t.insMinutes(data.avgPrepMinutes!.round())
      ),
      (
        PhosphorIconsRegular.xCircle,
        t.insCancellation,
        pct(data.cancellationRate)
      ),
      (PhosphorIconsRegular.receipt, t.insOrdersPlaced, '${data.ordersPlaced}'),
    ];
    return Column(
      children: [
        for (final (icon, label, value) in rows)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              children: [
                PhosphorIcon(icon, size: 18, color: SellerColors.muted),
                const SizedBox(width: 10),
                Expanded(
                    child: Text(label,
                        style: sText(size: 13.5, weight: FontWeight.w600))),
                Text(value, style: sMono(size: 13.5, weight: FontWeight.w700)),
              ],
            ),
          ),
      ],
    );
  }

  Widget _topItems(BuildContext context, SellerAnalytics data) {
    final t = context.l10n;
    if (data.topItems.isEmpty) return _muted(t.insNoSales);
    return Column(
      children: [
        for (var i = 0; i < data.topItems.length; i++)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              children: [
                SizedBox(
                  width: 22,
                  child: Text('${i + 1}',
                      style: sMono(size: 13, color: SellerColors.muted)),
                ),
                Expanded(
                  child: Text(
                    data.topItems[i].title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: sText(size: 13.5, weight: FontWeight.w600),
                  ),
                ),
                const SizedBox(width: 8),
                Text(t.insSoldQty(data.topItems[i].qty),
                    style: sText(size: 12, color: SellerColors.muted)),
                const SizedBox(width: 10),
                Text(Money.formatIn(data.topItems[i].sales, data.currency),
                    style: sMono(size: 13, weight: FontWeight.w700)),
              ],
            ),
          ),
      ],
    );
  }

  Widget _ratings(BuildContext context, SellerAnalytics data) {
    final t = context.l10n;
    if (data.reviewCount == 0 || data.ratingAvg == null) {
      return _muted(t.insNoReviews);
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            PhosphorIcon(PhosphorIconsFill.star,
                size: 20, color: SellerColors.warning),
            const SizedBox(width: 6),
            Text(data.ratingAvg!.toStringAsFixed(1),
                style: sMono(size: 18, weight: FontWeight.w800)),
            const SizedBox(width: 8),
            Text(t.insReviewCount(data.reviewCount),
                style: sText(size: 12.5, color: SellerColors.muted)),
          ],
        ),
        if (data.ratings.length > 1) ...[
          const SizedBox(height: 12),
          RatingTrend(days: data.ratings),
        ],
      ],
    );
  }

  Widget _muted(String text) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Text(text,
            style: sText(
                size: 13, weight: FontWeight.w500, color: SellerColors.muted)),
      );

  Widget _emptyCard(BuildContext context) {
    final t = context.l10n;
    return SellerCard(
      margin: EdgeInsets.zero,
      padding: const EdgeInsets.fromLTRB(16, 26, 16, 22),
      child: Column(
        children: [
          PhosphorIcon(PhosphorIconsRegular.chartBar,
              size: 30, color: SellerColors.primary),
          const SizedBox(height: 10),
          Text(t.insEmptyTitle,
              style: sText(size: 15, weight: FontWeight.w800)),
          const SizedBox(height: 4),
          Text(t.insEmptyBody,
              textAlign: TextAlign.center,
              style: sText(size: 12.5, color: SellerColors.muted, height: 1.4)),
        ],
      ),
    );
  }
}
