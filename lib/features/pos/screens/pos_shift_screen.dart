import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';
import 'package:rapidmart_ui/rapidmart_ui.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/money/money.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/theme/seller_colors.dart';
import '../../../core/widgets/seller_ui.dart';
import '../controllers/pos_session_controller.dart';
import '../data/pos_models.dart';
import '../widgets/pos_widgets.dart';

/// The open shift (docs/POS_PLAN.md §6.6): what it has taken, cash in and
/// out of the drawer, and closing on a count — which shows the Z report.
class PosShiftScreen extends StatefulWidget {
  const PosShiftScreen({super.key});

  @override
  State<PosShiftScreen> createState() => _PosShiftScreenState();
}

class _PosShiftScreenState extends State<PosShiftScreen> {
  final session = Get.find<PosSessionController>();
  PosShiftReport? _report;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final id = session.shiftId.value;
    if (id == null) return;
    try {
      final report = await session.repo.shiftReport(id);
      if (mounted) setState(() => _report = report);
    } catch (e) {
      if (session.handleLocked(e)) {
        Get.back();
        return;
      }
      if (mounted) setState(() => _error = friendlyError(e));
    }
  }

  Future<void> _move(String type) async {
    final t = context.l10n;
    final result = await showPosSheet<({double amount, String reason})>(
        context,
        _AmountReasonSheet(
          title: switch (type) {
            'pay_in' => t.posPayIn,
            'pay_out' => t.posPayOut,
            _ => t.posCashDrop
          },
        ));
    if (result == null || !mounted) return;
    Future<void> send(String? approver) async {
      try {
        final report = await session.repo.moveCash(
            _report!.shiftId, type, result.amount, result.reason,
            approverToken: approver);
        setState(() => _report = report);
      } catch (e) {
        if (posNeedsApproval(e) && approver == null && mounted) {
          final token =
              await askManagerApproval(context, reason: friendlyError(e));
          if (token != null) return send(token);
          return;
        }
        posToastError(e);
      }
    }

    await send(null);
  }

  Future<void> _close() async {
    final t = context.l10n;
    // The Z report has to count every sale: offline ones sync first.
    if (session.waitingCount > 0) await session.syncNow();
    if (!mounted) return;
    if (session.waitingCount > 0) {
      RapidToast.warning(t.posOfflineCloseBlocked(session.waitingCount));
      return;
    }
    if (session.sellsOffline) {
      RapidToast.warning(t.posOfflineNoShift);
      return;
    }
    final closed = await showPosSheet<PosShiftReport>(
        context, _CloseSheet(report: _report!));
    if (closed == null || !mounted) return;
    setState(() => _report = closed);
    RapidToast.success(context.l10n.posShiftClosed);
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final r = _report;
    return Scaffold(
      backgroundColor: SellerColors.surface,
      appBar: AppBar(
          backgroundColor: SellerColors.surface,
          title: Text(r?.isClosed == true ? t.posZReport : t.posShift)),
      body: r == null
          ? Center(
              child: _error == null
                  ? const CircularProgressIndicator()
                  : Text(_error!))
          : Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 620),
                child: ListView(
                  padding: const EdgeInsets.only(top: 4, bottom: 24),
                  children: [
                    _Section(t.posShiftSummary, [
                      _Line(
                          t.posOpenedAt,
                          [
                            if (r.openedAt != null)
                              TimeOfDay.fromDateTime(r.openedAt!)
                                  .format(context),
                            r.openedBy
                          ].whereType<String>().join(' · ')),
                      if (r.closedAt != null)
                        _Line(
                            t.posClosedAt,
                            [
                              TimeOfDay.fromDateTime(r.closedAt!)
                                  .format(context),
                              r.closedBy
                            ].whereType<String>().join(' · ')),
                      _Line(t.posSalesCount, '${r.salesCount}'),
                      _Line(t.posGrossSales, Money.format(r.grossSales),
                          bold: true),
                      if (r.discounts > 0)
                        _Line(t.posDiscounts, Money.format(r.discounts)),
                      if (r.tax > 0) _Line(t.posTax, Money.format(r.tax)),
                      if (r.refundCount > 0)
                        _Line(t.posRefundsCount(r.refundCount),
                            '−${Money.format(r.refundAmount)}'),
                    ]),
                    if (r.byTender.isNotEmpty)
                      _Section(t.posByPayment, [
                        for (final x in r.byTender)
                          _Line(
                              '${x.label} (${x.count})', Money.format(x.amount))
                      ]),
                    if (r.byStaff.isNotEmpty)
                      _Section(t.posByCashier, [
                        for (final x in r.byStaff)
                          _Line(
                              '${x.name} (${x.count})', Money.format(x.amount))
                      ]),
                    _Section(t.posDrawer, [
                      _Line(t.posOpeningFloat, Money.format(r.openingFloat)),
                      _Line(t.posCashSales, Money.format(r.cashSales)),
                      if ((r.movements['pay_in'] ?? 0) != 0)
                        _Line(t.posPayIn, Money.format(r.movements['pay_in']!)),
                      if ((r.movements['pay_out'] ?? 0) != 0)
                        _Line(
                            t.posPayOut, Money.format(r.movements['pay_out']!)),
                      if ((r.movements['drop'] ?? 0) != 0)
                        _Line(
                            t.posCashDrop, Money.format(r.movements['drop']!)),
                      if ((r.movements['refund'] ?? 0) != 0)
                        _Line(t.posCashRefunds,
                            Money.format(r.movements['refund']!)),
                      _Line(t.posExpectedCash, Money.format(r.expected),
                          bold: true),
                      if (r.counted != null)
                        _Line(t.posCountedCash, Money.format(r.counted!)),
                      if (r.variance != null)
                        _Line(t.posDifference,
                            Money.format(r.variance!, signed: true),
                            color: r.variance!.abs() < 0.005
                                ? SellerColors.successInk
                                : SellerColors.danger),
                    ]),
                    if (!r.isClosed)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 6, 20, 0),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Expanded(
                                    child: SellerPrimaryBtn(
                                        label: t.posPayIn,
                                        ghost: true,
                                        small: true,
                                        onPressed: () => _move('pay_in'))),
                                const SizedBox(width: 8),
                                Expanded(
                                    child: SellerPrimaryBtn(
                                        label: t.posPayOut,
                                        ghost: true,
                                        small: true,
                                        onPressed: () => _move('pay_out'))),
                                const SizedBox(width: 8),
                                Expanded(
                                    child: SellerPrimaryBtn(
                                        label: t.posCashDrop,
                                        ghost: true,
                                        small: true,
                                        onPressed: () => _move('drop'))),
                              ],
                            ),
                            const SizedBox(height: 10),
                            SellerPrimaryBtn(
                                label: t.posCloseShift,
                                icon: PhosphorIconsBold.lockKey,
                                onPressed: _close),
                          ],
                        ),
                      )
                    else
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 6, 20, 0),
                        child: SellerPrimaryBtn(
                          label: t.posDone,
                          onPressed: () {
                            session.shiftClosed();
                            Get.back();
                          },
                        ),
                      ),
                  ],
                ),
              ),
            ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section(this.title, this.lines);
  final String title;
  final List<Widget> lines;

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SellerMLabel(title),
          SellerCard(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              child: Column(children: lines)),
        ],
      );
}

class _Line extends StatelessWidget {
  const _Line(this.label, this.value, {this.bold = false, this.color});
  final String label;
  final String value;
  final bool bold;
  final Color? color;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Row(
          children: [
            Expanded(
                child: Text(label,
                    style: sText(
                        size: 14,
                        weight: bold ? FontWeight.w800 : FontWeight.w600,
                        color: bold ? null : SellerColors.muted))),
            Text(value,
                style: sText(
                    size: 14,
                    weight: bold ? FontWeight.w800 : FontWeight.w700,
                    color: color)),
          ],
        ),
      );
}

class _AmountReasonSheet extends StatefulWidget {
  const _AmountReasonSheet({required this.title});
  final String title;

  @override
  State<_AmountReasonSheet> createState() => _AmountReasonSheetState();
}

class _AmountReasonSheetState extends State<_AmountReasonSheet> {
  final _amount = TextEditingController();
  final _reason = TextEditingController();

  @override
  void dispose() {
    _amount.dispose();
    _reason.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final amount = posParseAmount(_amount.text);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            PosSheetHeader(widget.title),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: TextField(
                controller: _amount,
                autofocus: true,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                onChanged: (_) => setState(() {}),
                style: sText(size: 22, weight: FontWeight.w800),
                decoration: InputDecoration(prefixText: '${Money.symbol} '),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
              child: TextField(
                  controller: _reason,
                  decoration: InputDecoration(hintText: t.posReasonHint)),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: SellerPrimaryBtn(
                label: t.posSave,
                onPressed: amount == null || amount <= 0
                    ? null
                    : () => Navigator.of(context)
                        .pop((amount: amount, reason: _reason.text.trim())),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CloseSheet extends StatefulWidget {
  const _CloseSheet({required this.report});
  final PosShiftReport report;

  @override
  State<_CloseSheet> createState() => _CloseSheetState();
}

class _CloseSheetState extends State<_CloseSheet> {
  final session = Get.find<PosSessionController>();
  final _counted = TextEditingController();
  final _notes = TextEditingController();
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _counted.dispose();
    _notes.dispose();
    super.dispose();
  }

  Future<void> _submit({String? approver}) async {
    final counted = posParseAmount(_counted.text);
    if (counted == null) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final report = await session.repo.closeShift(
          widget.report.shiftId, counted,
          notes: _notes.text.trim(), approverToken: approver);
      if (mounted) Navigator.of(context).pop(report);
    } catch (e) {
      if (posNeedsApproval(e) && approver == null && mounted) {
        final token =
            await askManagerApproval(context, reason: friendlyError(e));
        if (token != null) return _submit(approver: token);
      }
      if (mounted) setState(() => _error = friendlyError(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final counted = posParseAmount(_counted.text);
    final diff = counted == null ? null : counted - widget.report.expected;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            PosSheetHeader(t.posCloseShift, subtitle: t.posCountDrawer),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: TextField(
                controller: _counted,
                autofocus: true,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                onChanged: (_) => setState(() {}),
                style: sText(size: 22, weight: FontWeight.w800),
                decoration: InputDecoration(
                    labelText: t.posCountedCash,
                    prefixText: '${Money.symbol} '),
              ),
            ),
            if (diff != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
                child: Text(
                  diff.abs() < 0.005
                      ? t.posCountMatches
                      : t.posCountOffBy(Money.format(diff, signed: true)),
                  style: sText(
                      size: 14,
                      color: diff.abs() < 0.005
                          ? SellerColors.successInk
                          : SellerColors.danger),
                ),
              ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
              child: TextField(
                  controller: _notes,
                  maxLength: 500,
                  decoration: InputDecoration(hintText: t.posCloseNotesHint)),
            ),
            if (_error != null)
              Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
                  child: Text(_error!,
                      style: sText(size: 13, color: SellerColors.danger))),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
              child: SellerPrimaryBtn(
                  label: t.posCloseShift,
                  loading: _busy,
                  onPressed: counted == null ? null : _submit),
            ),
          ],
        ),
      ),
    );
  }
}
