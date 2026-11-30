import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;

import '../../../core/i18n/l10n.dart';
import '../../../core/models/seller_analytics.dart';
import '../../../core/theme/seller_colors.dart';
import '../../../core/widgets/seller_ui.dart';

/// Sales per day as bars, with the best day's value labelled.
class DailyBars extends StatelessWidget {
  const DailyBars({super.key, required this.days, required this.formatValue});

  final List<AnalyticsDay> days;
  final String Function(double) formatValue;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final max = days.fold<double>(0, (m, d) => d.sales > m ? d.sales : m);
    final best =
        days.isEmpty ? null : days.reduce((a, b) => b.sales > a.sales ? b : a);
    final labelEvery = days.length <= 7 ? 1 : (days.length / 6).ceil();
    final dayFmt = days.length <= 7
        ? DateFormat.E(t.localeName)
        : DateFormat.Md(t.localeName);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (best != null && best.sales > 0)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              t.insBestDay(DateFormat.MMMd(t.localeName).format(best.date),
                  formatValue(best.sales)),
              style: sText(
                  size: 12, weight: FontWeight.w600, color: SellerColors.muted),
            ),
          ),
        SizedBox(
          height: 130,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              for (final day in days)
                Expanded(
                  child: Tooltip(
                    message:
                        '${DateFormat.MMMd(t.localeName).format(day.date)} · ${formatValue(day.sales)} · ${t.insOrdersCount(day.orders)}',
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: days.length > 20 ? 1 : 3),
                      child: Container(
                        height: max <= 0
                            ? 2
                            : (day.sales / max * 120).clamp(2, 120).toDouble(),
                        decoration: BoxDecoration(
                          color: day == best
                              ? SellerColors.primary
                              : SellerColors.primary.withValues(alpha: 0.45),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            for (var i = 0; i < days.length; i++)
              Expanded(
                child: i % labelEvery == 0
                    ? Text(
                        dayFmt.format(days[i].date),
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.visible,
                        softWrap: false,
                        style: sText(size: 9.5, color: SellerColors.muted),
                      )
                    : const SizedBox.shrink(),
              ),
          ],
        ),
      ],
    );
  }
}

/// Orders per hour of the day (for "Today").
class HourlyBars extends StatelessWidget {
  const HourlyBars({super.key, required this.hourly});

  final List<int> hourly;

  @override
  Widget build(BuildContext context) {
    final max = hourly.fold<int>(0, (m, v) => v > m ? v : m);
    return Column(
      children: [
        SizedBox(
          height: 110,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              for (var h = 0; h < 24; h++)
                Expanded(
                  child: Tooltip(
                    message:
                        '${h.toString().padLeft(2, '0')}:00 · ${hourly[h]}',
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 1),
                      height: max == 0
                          ? 2
                          : (hourly[h] / max * 100).clamp(2, 100).toDouble(),
                      decoration: BoxDecoration(
                        color: SellerColors.primary.withValues(
                            alpha: hourly[h] == max && max > 0 ? 1 : 0.45),
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        Directionality(
          textDirection: TextDirection.ltr,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (final h in const [0, 6, 12, 18, 23])
                Text('${h.toString().padLeft(2, '0')}:00',
                    style: sText(size: 9.5, color: SellerColors.muted)),
            ],
          ),
        ),
      ],
    );
  }
}

/// Weekday × hour grid of orders placed; darker = busier.
class HeatmapGrid extends StatelessWidget {
  const HeatmapGrid({super.key, required this.data});

  final SellerAnalytics data;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final max = data.heatMax;
    final dayFmt = DateFormat.E(t.localeName);
    if (max == 0) {
      return Text(t.insNoSales,
          style: sText(size: 13, color: SellerColors.muted));
    }
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Column(
        children: [
          for (var dow = 1; dow <= 7; dow++)
            Padding(
              padding: const EdgeInsets.only(bottom: 3),
              child: Row(
                children: [
                  SizedBox(
                    width: 34,
                    child: Text(
                      // 1 Jan 2024 was a Monday.
                      dayFmt.format(DateTime(2024, 1, dow)),
                      style: sText(size: 10, color: SellerColors.muted),
                    ),
                  ),
                  for (var h = 0; h < 24; h++)
                    Expanded(
                      child: AspectRatio(
                        aspectRatio: 1,
                        child: Container(
                          margin: const EdgeInsets.all(0.8),
                          decoration: BoxDecoration(
                            color: _cell(data.heatAt(dow, h), max),
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          Padding(
            padding: const EdgeInsets.only(left: 34, top: 2),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                for (final h in const ['00', '06', '12', '18', '23'])
                  Text(h, style: sText(size: 9.5, color: SellerColors.muted)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static Color _cell(int value, int max) {
    if (value == 0) return SellerColors.field;
    final strength = 0.2 + 0.8 * (value / max);
    return SellerColors.primary.withValues(alpha: strength.clamp(0.2, 1.0));
  }
}

/// Average rating per day as a row of dots on a 1–5 scale.
class RatingTrend extends StatelessWidget {
  const RatingTrend({super.key, required this.days});

  final List<AnalyticsRatingDay> days;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return SizedBox(
      height: 70,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          for (final day in days)
            Expanded(
              child: Tooltip(
                message:
                    '${DateFormat.MMMd(t.localeName).format(day.date)} · ${day.rating.toStringAsFixed(1)} · ${t.insReviewCount(day.reviews)}',
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: day.rating >= 4
                            ? SellerColors.success
                            : day.rating >= 3
                                ? SellerColors.warning
                                : SellerColors.danger,
                        shape: BoxShape.circle,
                      ),
                    ),
                    SizedBox(
                        height:
                            ((day.rating - 1).clamp(0, 4) / 4 * 54).toDouble()),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
