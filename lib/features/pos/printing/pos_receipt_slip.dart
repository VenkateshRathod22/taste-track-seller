import 'package:flutter/material.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/money/money.dart';
import '../data/pos_models.dart';

/// The till receipt, drawn as a widget: shown on the "Sale complete" screen
/// and rasterised for thermal printers (docs/POS_PLAN.md §6.5). Black on
/// white, no theme lookups, so it renders the same off screen — and Arabic
/// or Urdu shape correctly, which thermal printers' text mode can't do.
class PosReceiptSlip extends StatelessWidget {
  const PosReceiptSlip({
    super.key,
    required this.sale,
    required this.storeName,
    this.storeAddress,
    this.taxNumber,
    this.footer,
    this.width = 384,
    this.l10nOverride,
  });

  final PosSale sale;
  final String storeName;
  final String? storeAddress;
  final String? taxNumber;
  final String? footer;

  /// Logical width; 384 = a 58 mm head at 203 dpi, 576 = 80 mm.
  final double width;

  /// Off screen there's no Localizations ancestor; the caller passes them.
  final AppLocalizations? l10nOverride;

  @override
  Widget build(BuildContext context) {
    final t = l10nOverride ?? context.l10n;
    final scale = width / 384;
    TextStyle style(double size, {bool bold = false}) => TextStyle(
          fontSize: size * scale,
          height: 1.3,
          color: Colors.black,
          fontWeight: bold ? FontWeight.w800 : FontWeight.w500,
        );
    Widget row(String left, String right,
            {bool bold = false, double size = 20}) =>
        Padding(
          padding: EdgeInsets.symmetric(vertical: 2 * scale),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: Text(left, style: style(size, bold: bold))),
              SizedBox(width: 10 * scale),
              Text(right, style: style(size, bold: bold)),
            ],
          ),
        );
    Widget rule() => Padding(
          padding: EdgeInsets.symmetric(vertical: 8 * scale),
          child: Container(height: 2 * scale, color: Colors.black),
        );

    final placed = sale.placedAt;
    final stamp = placed == null
        ? ''
        : '${placed.year}-${_two(placed.month)}-${_two(placed.day)} ${_two(placed.hour)}:${_two(placed.minute)}';

    return Container(
      width: width,
      color: Colors.white,
      padding:
          EdgeInsets.fromLTRB(12 * scale, 16 * scale, 12 * scale, 24 * scale),
      child: DefaultTextStyle(
        style: style(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(storeName,
                textAlign: TextAlign.center, style: style(30, bold: true)),
            if (storeAddress != null && storeAddress!.isNotEmpty)
              Text(storeAddress!,
                  textAlign: TextAlign.center, style: style(18)),
            if (taxNumber != null && taxNumber!.isNotEmpty)
              Text(t.posReceiptTaxNo(taxNumber!),
                  textAlign: TextAlign.center, style: style(18)),
            rule(),
            row(t.posReceiptNumber, sale.receiptNumber, bold: true),
            if (sale.offline)
              Text(t.posOfflineReceipt.toUpperCase(),
                  textAlign: TextAlign.center, style: style(18, bold: true)),
            row(stamp, sale.staff ?? ''),
            if (sale.customer != null) row(t.posCustomer, sale.customer!),
            rule(),
            for (final item in sale.items) ...[
              if (item.weight != null) ...[
                row(item.title, Money.format(item.lineTotal)),
                Text(
                    t.posWeightLine(item.weight!.toStringAsFixed(3),
                        Money.format(item.unitPrice)),
                    style: style(17)),
              ] else
                row('${item.qty} × ${item.title}',
                    Money.format(item.lineTotal)),
              if (item.options.isNotEmpty)
                Text(item.options.join(', '), style: style(17)),
              if (item.manualDiscount > 0)
                Text('${t.posDiscount} −${Money.format(item.manualDiscount)}',
                    style: style(17)),
            ],
            rule(),
            row(t.posSubtotal, Money.format(sale.subtotal)),
            if (sale.discount > 0)
              row(t.posDiscount, '−${Money.format(sale.discount)}'),
            if (sale.taxTotal > 0)
              row(sale.pricesIncludeTax ? t.posTaxIncluded : t.posTax,
                  Money.format(sale.taxTotal)),
            if (sale.cashRounding != 0)
              row(t.posRounding, Money.format(sale.cashRounding)),
            row(t.posTotal, Money.format(sale.total), bold: true, size: 26),
            rule(),
            for (final p in sale.payments) ...[
              row(p.label, Money.format(p.tendered ?? p.amount)),
              if ((p.change ?? 0) > 0)
                row(t.posChange, Money.format(p.change!)),
            ],
            if (sale.refundedTotal > 0)
              row(t.posRefunded, '−${Money.format(sale.refundedTotal)}'),
            if (footer != null && footer!.isNotEmpty) ...[
              rule(),
              Text(footer!, textAlign: TextAlign.center, style: style(19)),
            ],
            SizedBox(height: 8 * scale),
            Text(sale.number, textAlign: TextAlign.center, style: style(16)),
          ],
        ),
      ),
    );
  }

  static String _two(int v) => v.toString().padLeft(2, '0');
}
