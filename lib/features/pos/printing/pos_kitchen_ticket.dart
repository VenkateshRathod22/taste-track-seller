import 'package:flutter/material.dart';

import '../../../core/i18n/l10n.dart';

/// One line on a kitchen ticket: no prices, just what to cook.
class PosKitchenItem {
  const PosKitchenItem(
      {required this.qty,
      required this.title,
      this.options = const [],
      this.notes,
      this.weight});
  final int qty;
  final String title;
  final List<String> options;
  final String? notes;
  final double? weight;
}

/// The kitchen's slip (docs/POS_PLAN.md §20): the station, the table or
/// receipt, who sent it and when, then big item lines with their options
/// and notes. Black on white, rasterised like the receipt.
class PosKitchenTicket extends StatelessWidget {
  const PosKitchenTicket({
    super.key,
    required this.station,
    required this.items,
    required this.sentAt,
    this.table,
    this.reference,
    this.staff,
    this.addition = false,
    this.width = 384,
    this.l10nOverride,
  });

  final String station;
  final List<PosKitchenItem> items;
  final DateTime sentAt;
  final String? table;
  final String? reference;
  final String? staff;

  /// More for a table the kitchen already has a ticket for.
  final bool addition;
  final double width;
  final AppLocalizations? l10nOverride;

  @override
  Widget build(BuildContext context) {
    final t = l10nOverride ?? context.l10n;
    final scale = width / 384;
    TextStyle style(double size, {bool bold = false}) => TextStyle(
          fontSize: size * scale,
          height: 1.25,
          color: Colors.black,
          fontWeight: bold ? FontWeight.w800 : FontWeight.w500,
        );
    String two(int v) => v.toString().padLeft(2, '0');

    return Container(
      width: width,
      color: Colors.white,
      padding:
          EdgeInsets.fromLTRB(12 * scale, 12 * scale, 12 * scale, 24 * scale),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
              [t.posKitchenTicket, station, if (addition) t.posKitchenAdded]
                  .join(' · '),
              textAlign: TextAlign.center,
              style: style(20, bold: true)),
          if (table != null)
            Text(t.posTableLabel(table!),
                textAlign: TextAlign.center, style: style(40, bold: true))
          else if (reference != null)
            Text(reference!,
                textAlign: TextAlign.center, style: style(30, bold: true)),
          Text(
              [
                '${two(sentAt.hour)}:${two(sentAt.minute)}',
                if (staff != null) staff!,
              ].join(' · '),
              textAlign: TextAlign.center,
              style: style(18)),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 8 * scale),
            child: Container(height: 2 * scale, color: Colors.black),
          ),
          for (final item in items) ...[
            Text(
                item.weight != null
                    ? '${item.weight!.toStringAsFixed(3)} kg  ${item.title}'
                    : '${item.qty} × ${item.title}',
                style: style(28, bold: true)),
            if (item.options.isNotEmpty)
              Padding(
                padding: EdgeInsetsDirectional.only(start: 20 * scale),
                child: Text(item.options.join(', '), style: style(22)),
              ),
            if (item.notes != null && item.notes!.isNotEmpty)
              Padding(
                padding: EdgeInsetsDirectional.only(start: 20 * scale),
                child: Text('» ${item.notes}', style: style(22, bold: true)),
              ),
            SizedBox(height: 6 * scale),
          ],
        ],
      ),
    );
  }
}
