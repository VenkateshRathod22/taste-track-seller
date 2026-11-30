import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';
import 'package:rapidmart_ui/rapidmart_ui.dart';
import 'package:uuid/uuid.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/money/money.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/theme/seller_colors.dart';
import '../../../core/widgets/seller_ui.dart';
import '../controllers/pos_session_controller.dart';
import '../data/pos_models.dart';
import '../data/pos_offline.dart';
import '../widgets/pos_widgets.dart';
import 'pos_sale_done_screen.dart';

/// The till's sales (docs/POS_PLAN.md §6.1): this shift by default, search
/// by receipt number; open one to reprint, resend or refund it.
class PosSalesScreen extends StatefulWidget {
  const PosSalesScreen({super.key});

  @override
  State<PosSalesScreen> createState() => _PosSalesScreenState();
}

class _PosSalesScreenState extends State<PosSalesScreen> {
  final session = Get.find<PosSessionController>();
  final _sales = <PosSale>[];
  bool _loading = true;
  bool _more = false;
  int _page = 1;
  bool _thisShift = true;
  String _query = '';
  String? _error;

  @override
  void initState() {
    super.initState();
    _load(reset: true);
  }

  Future<void> _load({bool reset = false}) async {
    if (reset) {
      _page = 1;
      _sales.clear();
    }
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final result = await session.repo.sales(
        shiftId: _thisShift ? session.shiftId.value : null,
        query: _query,
        page: _page,
      );
      setState(() {
        _sales.addAll(result.sales);
        _more = result.more;
        _page++;
      });
    } catch (e) {
      if (session.handleLocked(e)) {
        Get.back();
        return;
      }
      setState(() => _error = friendlyError(e));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return Scaffold(
      backgroundColor: SellerColors.surface,
      appBar: AppBar(
          backgroundColor: SellerColors.surface, title: Text(t.posSales)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                        hintText: t.posSearchReceipt, isDense: true),
                    onSubmitted: (v) {
                      _query = v.trim();
                      _load(reset: true);
                    },
                  ),
                ),
                const SizedBox(width: 8),
                SellerTabChip(
                  label: _thisShift ? t.posThisShift : t.posAllSales,
                  active: _thisShift,
                  onTap: () {
                    setState(() => _thisShift = !_thisShift);
                    _load(reset: true);
                  },
                ),
              ],
            ),
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () => _load(reset: true),
              child: Obx(() {
                // Sales still on this till (offline) come first, newest on top.
                final queued = session.queue.reversed.toList();
                return ListView.builder(
                  padding: const EdgeInsets.only(bottom: 24),
                  itemCount: queued.length + _sales.length + 1,
                  itemBuilder: (context, index) {
                    if (index < queued.length) {
                      return _QueuedSaleCard(queued[index]);
                    }
                    final i = index - queued.length;
                    if (i == _sales.length) {
                      if (_loading) {
                        return const Padding(
                            padding: EdgeInsets.all(24),
                            child: Center(child: CircularProgressIndicator()));
                      }
                      if (_error != null) {
                        return Padding(
                            padding: const EdgeInsets.all(24),
                            child: Text(_error!, textAlign: TextAlign.center));
                      }
                      if (_sales.isEmpty) {
                        return Padding(
                          padding: const EdgeInsets.all(40),
                          child: Text(t.posNoSales,
                              textAlign: TextAlign.center,
                              style:
                                  sText(size: 14, color: SellerColors.muted)),
                        );
                      }
                      return _more
                          ? TextButton(
                              onPressed: _load, child: Text(t.posLoadMore))
                          : const SizedBox(height: 8);
                    }
                    final sale = _sales[i];
                    return SellerCard(
                      padding: const EdgeInsets.all(14),
                      onTap: () async {
                        await Get.to(
                            () => PosSaleDetailScreen(saleId: sale.id));
                        _load(reset: true);
                      },
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(sale.receiptNumber,
                                    style: sText(
                                        size: 14, weight: FontWeight.w800)),
                                Text(
                                  [
                                    if (sale.placedAt != null)
                                      TimeOfDay.fromDateTime(sale.placedAt!)
                                          .format(context),
                                    sale.staff,
                                    sale.payments
                                        .map((p) => p.label)
                                        .join(' + '),
                                  ]
                                      .whereType<String>()
                                      .where((s) => s.isNotEmpty)
                                      .join(' · '),
                                  style: sText(
                                      size: 12,
                                      color: SellerColors.muted,
                                      weight: FontWeight.w500),
                                ),
                              ],
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(Money.format(sale.total),
                                  style:
                                      sText(size: 15, weight: FontWeight.w800)),
                              if (sale.refundedTotal > 0)
                                SellerBadge(
                                  label: sale.fullyRefunded
                                      ? t.posRefunded
                                      : t.posPartlyRefunded,
                                  variant: SellerBadgeVariant.warning,
                                )
                              else if (sale.offline)
                                SellerBadge(
                                  label: sale.offlineNotes.isEmpty
                                      ? t.posOffline
                                      : t.posOfflineCheck,
                                  variant: sale.offlineNotes.isEmpty
                                      ? SellerBadgeVariant.neutral
                                      : SellerBadgeVariant.warning,
                                ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}

/// One sale: its receipt, and returns.
class PosSaleDetailScreen extends StatefulWidget {
  const PosSaleDetailScreen({super.key, required this.saleId});
  final int saleId;

  @override
  State<PosSaleDetailScreen> createState() => _PosSaleDetailScreenState();
}

class _PosSaleDetailScreenState extends State<PosSaleDetailScreen> {
  final session = Get.find<PosSessionController>();
  PosSale? _sale;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final sale = await session.repo.sale(widget.saleId);
      if (mounted) setState(() => _sale = sale);
    } catch (e) {
      if (mounted) setState(() => _error = friendlyError(e));
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final sale = _sale;
    if (sale == null) {
      return Scaffold(
        backgroundColor: SellerColors.surface,
        appBar: AppBar(backgroundColor: SellerColors.surface),
        body: Center(
            child: _error == null
                ? const CircularProgressIndicator()
                : Text(_error!)),
      );
    }
    return Stack(
      children: [
        PosSaleDoneScreen(
            key: ValueKey('${sale.id}-${sale.refundedTotal}'),
            sale: sale,
            fromHistory: true),
        if (sale.anyReturnable)
          PositionedDirectional(
            end: 20,
            bottom: 24 + MediaQuery.paddingOf(context).bottom,
            child: FloatingActionButton.extended(
              backgroundColor: SellerColors.ink,
              foregroundColor: SellerColors.surface,
              onPressed: () async {
                final updated = await showPosSheet<PosSale>(
                    context, _RefundSheet(sale: sale));
                if (updated != null) {
                  setState(() => _sale = updated);
                  RapidToast.success(t.posRefundDone);
                }
              },
              icon: const PhosphorIcon(PhosphorIconsRegular.arrowUUpLeft),
              label: Text(t.posRefund),
            ),
          ),
      ],
    );
  }
}

class _RefundSheet extends StatefulWidget {
  const _RefundSheet({required this.sale});
  final PosSale sale;

  @override
  State<_RefundSheet> createState() => _RefundSheetState();
}

class _RefundSheetState extends State<_RefundSheet> {
  final session = Get.find<PosSessionController>();
  late final Map<int, int> _qty = {for (final i in widget.sale.items) i.id: 0};
  final _reason = TextEditingController();
  final _ref = const Uuid().v4();
  // Money goes back the way it was paid (the server only allows that).
  late final Set<String> _paidWith = {
    for (final p in widget.sale.payments) p.method
  };
  late String _method =
      widget.sale.payments.isEmpty ? 'cash' : widget.sale.payments.first.method;
  bool _restock = true;
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  /// Roughly what goes back: the line's share of what was paid.
  double get _estimate {
    final sale = widget.sale;
    final gross = sale.items.fold<double>(0, (s, i) => s + i.lineTotal);
    if (gross <= 0) return 0;
    final paid = sale.total - sale.cashRounding;
    return sale.items.fold<double>(
        0, (s, i) => s + paid * (i.lineTotal / gross) * (_qty[i.id]! / i.qty));
  }

  Future<void> _submit({String? approver}) async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final updated = await session.repo.refund(
        saleId: widget.sale.id,
        clientRef: _ref,
        registerId: session.register.value!.id,
        qtyByItem: Map.fromEntries(_qty.entries.where((e) => e.value > 0)),
        method: _method,
        restock: _restock,
        reason: _reason.text.trim(),
        approverToken: approver,
      );
      if (mounted) Navigator.of(context).pop(updated);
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
    final any = _qty.values.any((q) => q > 0);
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            PosSheetHeader(t.posRefund, subtitle: widget.sale.receiptNumber),
            for (final item in widget.sale.items.where((i) => i.returnable > 0))
              ListTile(
                title: Text(item.title),
                subtitle: Text(t.posReturnableOf(item.returnable, item.qty)),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      onPressed: _qty[item.id]! > 0
                          ? () =>
                              setState(() => _qty[item.id] = _qty[item.id]! - 1)
                          : null,
                      icon:
                          const PhosphorIcon(PhosphorIconsBold.minus, size: 16),
                    ),
                    Text('${_qty[item.id]}',
                        style: sText(size: 15, weight: FontWeight.w800)),
                    IconButton(
                      onPressed: _qty[item.id]! < item.returnable
                          ? () =>
                              setState(() => _qty[item.id] = _qty[item.id]! + 1)
                          : null,
                      icon:
                          const PhosphorIcon(PhosphorIconsBold.plus, size: 16),
                    ),
                  ],
                ),
              ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
              child: SegmentedButton<String>(
                segments: [
                  if (_paidWith.contains('cash') || _paidWith.isEmpty)
                    ButtonSegment(
                        value: 'cash', label: Text(t.posCashFromDrawer)),
                  if (_paidWith.contains('card_terminal'))
                    ButtonSegment(
                        value: 'card_terminal', label: Text(t.posCardMachine)),
                  if (_paidWith.contains('wallet'))
                    ButtonSegment(
                        value: 'wallet', label: Text(t.posRefundToWallet)),
                ],
                selected: {_method},
                onSelectionChanged: (s) => setState(() => _method = s.first),
              ),
            ),
            SwitchListTile(
              value: _restock,
              onChanged: (v) => setState(() => _restock = v),
              title: Text(t.posBackOnShelf),
              subtitle: Text(t.posBackOnShelfBody),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: TextField(
                  controller: _reason,
                  maxLength: 255,
                  decoration: InputDecoration(hintText: t.posReasonHint)),
            ),
            if (_error != null)
              Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
                  child: Text(_error!,
                      style: sText(size: 13, color: SellerColors.danger))),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
              child: SellerPrimaryBtn(
                label: any
                    ? t.posRefundAmount(Money.format(_estimate))
                    : t.posPickItemsToReturn,
                loading: _busy,
                onPressed: any ? _submit : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A sale made offline that hasn't reached the server yet.
class _QueuedSaleCard extends StatelessWidget {
  const _QueuedSaleCard(this.queued);
  final PosOfflineSale queued;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return SellerCard(
      padding: const EdgeInsets.all(14),
      onTap: () => Get.to(
          () => PosSaleDoneScreen(sale: queued.toSale(), fromHistory: true)),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(queued.receiptNumber,
                    style: sText(size: 14, weight: FontWeight.w800)),
                Text(
                  queued.error ??
                      '${TimeOfDay.fromDateTime(queued.createdAt).format(context)} · ${t.posOfflineQueued}',
                  style: sText(
                      size: 12,
                      color: queued.failed
                          ? SellerColors.danger
                          : SellerColors.muted,
                      weight: FontWeight.w500),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(Money.format(queued.total),
                  style: sText(size: 15, weight: FontWeight.w800)),
              SellerBadge(
                label: queued.failed ? t.posOfflineNotSynced : t.posOffline,
                variant: queued.failed
                    ? SellerBadgeVariant.danger
                    : SellerBadgeVariant.warning,
              ),
            ],
          ),
          if (queued.failed &&
              (Get.find<PosSessionController>().staff.value?.isManager ??
                  false))
            IconButton(
              tooltip: t.posRemove,
              icon: const PhosphorIcon(PhosphorIconsRegular.trash, size: 18),
              onPressed: () =>
                  Get.find<PosSessionController>().dropFailed(queued),
            ),
        ],
      ),
    );
  }
}
