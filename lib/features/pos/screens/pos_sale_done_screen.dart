import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';
import 'package:rapidmart_ui/rapidmart_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/money/money.dart';
import '../../../core/theme/seller_colors.dart';
import '../../../core/widgets/seller_ui.dart';
import '../controllers/pos_session_controller.dart';
import '../data/pos_models.dart';
import '../printing/pos_receipt_slip.dart';
import '../printing/receipt_printer.dart';

/// After a sale (or from the sales list): the change to hand back, the
/// receipt, print it, send the link, and on to the next customer.
class PosSaleDoneScreen extends StatefulWidget {
  const PosSaleDoneScreen(
      {super.key, required this.sale, this.fromHistory = false});
  final PosSale sale;
  final bool fromHistory;

  @override
  State<PosSaleDoneScreen> createState() => _PosSaleDoneScreenState();
}

class _PosSaleDoneScreenState extends State<PosSaleDoneScreen> {
  final session = Get.find<PosSessionController>();
  bool _printing = false;

  @override
  void initState() {
    super.initState();
    // A fresh cash sale prints (and opens the drawer) by itself when a
    // printer is set up.
    if (!widget.fromHistory && session.register.value?.printer != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _print(auto: true));
    }
  }

  Future<void> _print({bool auto = false}) async {
    final t = context.l10n;
    final printer = session.register.value?.printer;
    final boot = session.boot.value;
    if (printer == null || boot == null) {
      if (!auto) RapidToast.info(t.posPrinterNotSet);
      return;
    }
    setState(() => _printing = true);
    try {
      await const ReceiptPrinter().print(
        printer,
        widget.sale,
        storeName: boot.storeName,
        storeAddress: boot.storeAddress,
        taxNumber: boot.taxNumber,
        footer: boot.receiptFooter,
        openDrawer: !widget.fromHistory &&
            widget.sale.payments.any((p) => p.method == 'cash'),
      );
    } catch (e) {
      RapidToast.error(e is StateError ? e.message : t.posPrinterUnreachable);
    } finally {
      if (mounted) setState(() => _printing = false);
    }
  }

  Future<void> _share() async {
    final t = context.l10n;
    final url = widget.sale.receiptUrl;
    if (url == null) return;
    final text =
        t.posReceiptShareText(session.boot.value?.storeName ?? '', url);
    final whatsapp =
        Uri.parse('https://wa.me/?text=${Uri.encodeComponent(text)}');
    if (!await launchUrl(whatsapp, mode: LaunchMode.externalApplication)) {
      await Clipboard.setData(ClipboardData(text: url));
      RapidToast.success(t.posLinkCopied);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final sale = widget.sale;
    final boot = session.boot.value;
    return Scaffold(
      backgroundColor: SellerColors.surface,
      appBar: AppBar(
        backgroundColor: SellerColors.surface,
        title:
            Text(widget.fromHistory ? sale.receiptNumber : t.posSaleComplete),
        automaticallyImplyLeading: widget.fromHistory,
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                if (!widget.fromHistory) ...[
                  Center(
                      child: PhosphorIcon(PhosphorIconsFill.checkCircle,
                          size: 54, color: SellerColors.success)),
                  const SizedBox(height: 8),
                  if (sale.change > 0) ...[
                    Text(t.posChangeDue,
                        textAlign: TextAlign.center,
                        style: sText(size: 15, color: SellerColors.muted)),
                    Text(Money.format(sale.change),
                        textAlign: TextAlign.center,
                        style: sText(size: 40, weight: FontWeight.w800)),
                  ] else
                    Text(Money.format(sale.total),
                        textAlign: TextAlign.center,
                        style: sText(size: 32, weight: FontWeight.w800)),
                  const SizedBox(height: 18),
                ],
                if (sale.pendingSync || sale.offlineNotes.isNotEmpty)
                  Container(
                    margin: const EdgeInsets.only(bottom: 14),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: SellerColors.warningSoft,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(t.posOfflineReceipt,
                            style: sText(size: 13, weight: FontWeight.w800)),
                        if (sale.pendingSync)
                          Text(t.posOfflineAfterSync, style: sText(size: 12.5)),
                        for (final note in sale.offlineNotes)
                          Text(note, style: sText(size: 12.5)),
                      ],
                    ),
                  ),
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Container(
                    decoration: BoxDecoration(
                        border: Border.all(color: SellerColors.border),
                        borderRadius: BorderRadius.circular(14)),
                    child: FittedBox(
                      fit: BoxFit.fitWidth,
                      child: PosReceiptSlip(
                        sale: sale,
                        storeName: boot?.storeName ?? '',
                        storeAddress: boot?.storeAddress,
                        taxNumber: boot?.taxNumber,
                        footer: boot?.receiptFooter,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                        child: SellerPrimaryBtn(
                            label: t.posPrint,
                            icon: PhosphorIconsRegular.printer,
                            ghost: true,
                            loading: _printing,
                            onPressed: () => _print())),
                    const SizedBox(width: 10),
                    Expanded(
                        child: SellerPrimaryBtn(
                            label: t.posSendReceipt,
                            icon: PhosphorIconsRegular.whatsappLogo,
                            ghost: true,
                            onPressed:
                                sale.receiptUrl == null ? null : _share)),
                  ],
                ),
                if (!widget.fromHistory) ...[
                  const SizedBox(height: 10),
                  SellerPrimaryBtn(
                      label: t.posNewSale,
                      icon: PhosphorIconsBold.plus,
                      onPressed: () => Get.back()),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
