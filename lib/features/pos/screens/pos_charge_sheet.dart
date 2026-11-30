import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/money/money.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/theme/seller_colors.dart';
import '../../../core/widgets/seller_ui.dart';
import '../controllers/pos_register_controller.dart';
import '../data/pos_models.dart';
import '../widgets/pos_widgets.dart';
import 'pos_sale_done_screen.dart';

/// Opens the charge sheet for the cart; on a completed sale, moves on to
/// the "sale complete" screen.
Future<void> openChargeSheet(BuildContext context) async {
  final sale = await showPosSheet<PosSale>(context, const _ChargeSheet());
  if (sale != null) await Get.to(() => PosSaleDoneScreen(sale: sale));
}

enum _Mode { cash, card, split, wallet }

class _ChargeSheet extends StatefulWidget {
  const _ChargeSheet();

  @override
  State<_ChargeSheet> createState() => _ChargeSheetState();
}

class _ChargeSheetState extends State<_ChargeSheet> {
  final c = Get.find<PosRegisterController>();
  final _received = TextEditingController();
  final _cardAmount = TextEditingController();
  final _reference = TextEditingController();
  _Mode _mode = _Mode.cash;
  PosQuote? _quote;
  bool _pricing = false;
  String? _error;
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _quote = c.quote.value;
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _received.dispose();
    _cardAmount.dispose();
    _reference.dispose();
    super.dispose();
  }

  /// What the wallet covers (capped by the pass); the rest is cash.
  double get _walletPart {
    final customer = c.customer.value;
    final total = _quote?.total ?? 0;
    if (customer == null || !customer.canPayFromWallet) return 0;
    return customer.walletAvailable < total ? customer.walletAvailable : total;
  }

  List<PosTender> get _tenders {
    final received = posParseAmount(_received.text);
    switch (_mode) {
      case _Mode.wallet:
        final customer = c.customer.value!;
        return [
          PosTender.wallet(amount: _walletPart, pass: customer.pass!),
          if ((_quote?.total ?? 0) - _walletPart > 0.0005)
            PosTender.cash(tendered: received),
        ];
      case _Mode.cash:
        return [PosTender.cash(tendered: received)];
      case _Mode.card:
        return [
          PosTender.card(
              amount: _quote?.total ?? 0, reference: _reference.text.trim())
        ];
      case _Mode.split:
        final card = posParseAmount(_cardAmount.text) ?? 0;
        return [
          if (card > 0)
            PosTender.card(amount: card, reference: _reference.text.trim()),
          PosTender.cash(tendered: received),
        ];
    }
  }

  /// Re-price for the tenders: cash rounding applies only to the cash part.
  void _reprice() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 250), () async {
      setState(() => _pricing = true);
      try {
        final tenders = switch (_mode) {
          // Priced like a card for the wallet part: only cash rounds.
          _Mode.wallet => [
              PosTender.card(amount: _walletPart),
              const PosTender.cash(),
            ],
          _Mode.cash => const [PosTender.cash()],
          _Mode.card => const [PosTender.card(amount: 0)],
          _Mode.split => [
              PosTender.card(amount: posParseAmount(_cardAmount.text) ?? 0),
              const PosTender.cash(),
            ],
        };
        final q = await c.quoteFor(tenders);
        if (mounted) setState(() => _quote = q);
      } catch (e) {
        if (mounted) setState(() => _error = friendlyError(e));
      } finally {
        if (mounted) setState(() => _pricing = false);
      }
    });
  }

  double get _cashDue => _quote?.cashDue ?? 0;

  double? get _change {
    final received = posParseAmount(_received.text);
    if (received == null) return null;
    return received - _cashDue;
  }

  bool get _ready {
    if (_quote == null || _pricing) return false;
    switch (_mode) {
      case _Mode.cash:
        final change = _change;
        return change == null || change >= -0.0005; // blank = exact cash
      case _Mode.card:
        return true;
      case _Mode.wallet:
        final change = _change;
        return _walletPart > 0 &&
            (_cashDue <= 0.0005 || change == null || change >= -0.0005);
      case _Mode.split:
        final card = posParseAmount(_cardAmount.text) ?? 0;
        final change = _change;
        return card > 0 &&
            card <= _quote!.total &&
            (change == null || change >= -0.0005);
    }
  }

  Future<void> _charge({String? approver}) async {
    setState(() => _error = null);
    try {
      final sale = await c.charge(_tenders, approverToken: approver);
      if (mounted) Navigator.of(context).pop(sale);
    } catch (e) {
      if (c.session.handleLocked(e)) {
        if (mounted) Navigator.of(context).pop();
        return;
      }
      if (posNeedsApproval(e) && approver == null && mounted) {
        final token =
            await askManagerApproval(context, reason: friendlyError(e));
        if (token != null) return _charge(approver: token);
      }
      if (mounted) setState(() => _error = friendlyError(e));
    }
  }

  /// "Exact" plus the next few amounts a customer is likely to hand over.
  List<double> _quickAmounts(double due) {
    final steps = [10, 50, 100, 500, 1000, 5000];
    final out = <double>{};
    for (final s in steps) {
      final next = (due / s).ceil() * s.toDouble();
      if (next > due + 0.0005) out.add(next);
      if (out.length >= 3) break;
    }
    return out.toList()..sort();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final q = _quote;
    final total = q?.total ?? 0;
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            PosSheetHeader(t.posCharge),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Text(t.posTotalDue,
                      style: sText(size: 13, color: SellerColors.muted)),
                  Text(q == null ? '…' : Money.format(total),
                      style: sText(size: 34, weight: FontWeight.w800)),
                  if ((q?.cashRounding ?? 0) != 0)
                    Text(t.posRoundedBy(Money.format(q!.cashRounding)),
                        style: sText(
                            size: 12,
                            color: SellerColors.muted,
                            weight: FontWeight.w500)),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SegmentedButton<_Mode>(
                segments: [
                  ButtonSegment(
                      value: _Mode.cash,
                      label: Text(t.posCash),
                      icon: const PhosphorIcon(PhosphorIconsRegular.money,
                          size: 18)),
                  ButtonSegment(
                      value: _Mode.card,
                      label: Text(t.posCardMachine),
                      icon: const PhosphorIcon(PhosphorIconsRegular.creditCard,
                          size: 18)),
                  ButtonSegment(
                      value: _Mode.split,
                      label: Text(t.posSplit),
                      icon: const PhosphorIcon(PhosphorIconsRegular.arrowsSplit,
                          size: 18)),
                  if (c.customer.value?.canPayFromWallet ?? false)
                    ButtonSegment(
                        value: _Mode.wallet,
                        label: Text(t.posWallet),
                        icon: const PhosphorIcon(PhosphorIconsRegular.wallet,
                            size: 18)),
                ],
                selected: {_mode},
                onSelectionChanged: (s) {
                  setState(() => _mode = s.first);
                  _reprice();
                },
              ),
            ),
            const SizedBox(height: 16),
            if (_mode != _Mode.cash)
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
                child: Row(
                  children: [
                    if (_mode == _Mode.split) ...[
                      Expanded(
                        child: TextField(
                          controller: _cardAmount,
                          keyboardType: const TextInputType.numberWithOptions(
                              decimal: true),
                          onChanged: (_) {
                            setState(() {});
                            _reprice();
                          },
                          decoration: InputDecoration(
                              labelText: t.posOnCard,
                              prefixText: '${Money.symbol} '),
                        ),
                      ),
                      const SizedBox(width: 10),
                    ],
                    Expanded(
                      child: TextField(
                        controller: _reference,
                        decoration:
                            InputDecoration(labelText: t.posSlipReference),
                      ),
                    ),
                  ],
                ),
              ),
            if (_mode == _Mode.wallet)
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
                child: Text(t.posFromWallet(Money.format(_walletPart)),
                    style: sText(
                        size: 15,
                        weight: FontWeight.w700,
                        color: SellerColors.successInk)),
              ),
            if (_mode != _Mode.card &&
                !(_mode == _Mode.wallet && _cashDue <= 0.0005)) ...[
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: TextField(
                  controller: _received,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  onChanged: (_) => setState(() {}),
                  style: sText(size: 22, weight: FontWeight.w800),
                  decoration: InputDecoration(
                    labelText: _mode == _Mode.split
                        ? t.posCashPart(Money.format(_cashDue))
                        : t.posCashReceived,
                    prefixText: '${Money.symbol} ',
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    ActionChip(
                      label: Text(t.posExact),
                      onPressed: () => setState(
                          () => _received.text = _cashDue.toStringAsFixed(2)),
                    ),
                    for (final amount in _quickAmounts(_cashDue))
                      ActionChip(
                        label: Text(Money.format(amount)),
                        onPressed: () => setState(
                            () => _received.text = amount.toStringAsFixed(2)),
                      ),
                  ],
                ),
              ),
              if (_change != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: _change! < 0
                          ? SellerColors.dangerSoft
                          : SellerColors.successSoft,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                            child: Text(
                                _change! < 0 ? t.posStillDue : t.posChangeDue,
                                style:
                                    sText(size: 15, weight: FontWeight.w700))),
                        Text(Money.format(_change!.abs()),
                            style: sText(size: 22, weight: FontWeight.w800)),
                      ],
                    ),
                  ),
                ),
            ],
            if (_error != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                child: Text(_error!,
                    style: sText(size: 13, color: SellerColors.danger)),
              ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
              child: Obx(() => SellerPrimaryBtn(
                    label: t.posTakePayment,
                    icon: PhosphorIconsBold.check,
                    loading: c.charging.value,
                    onPressed: _ready ? _charge : null,
                  )),
            ),
          ],
        ),
      ),
    );
  }
}
