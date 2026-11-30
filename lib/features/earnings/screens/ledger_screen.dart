import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/widgets/load_error.dart';
import '../../../core/models/seller_earnings.dart';
import '../../../core/money/money.dart';
import '../../../core/navigation/app_nav.dart';
import '../../../core/theme/seller_colors.dart';
import '../../../core/widgets/seller_ui.dart';
import '../controllers/ledger_controller.dart';
import '../widgets/list_states.dart';

/// Every movement on the shop's earnings ledger, newest first, loading more
/// as the seller scrolls.
class LedgerScreen extends GetView<LedgerController> {
  const LedgerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: sellerOverlayStyle(),
      child: Scaffold(
        backgroundColor: SellerColors.page,
        body: Column(
          children: [
            SellerPageHeader(
              child: Row(
                children: [
                  SellerIconBtn(
                    icon: context.isRtl
                        ? PhosphorIconsRegular.arrowRight
                        : PhosphorIconsRegular.arrowLeft,
                    plain: true,
                    onTap: AppNav.back,
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      t.ledgerTitle,
                      style: sText(
                          size: 18,
                          weight: FontWeight.w800,
                          letterSpacing: -0.02 * 18),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: GetBuilder<LedgerController>(
                builder: (_) => RefreshIndicator(
                  onRefresh: controller.loadData,
                  child: NotificationListener<ScrollNotification>(
                    onNotification: (n) {
                      if (nearListEnd(n)) controller.loadMore();
                      return false;
                    },
                    child: MediaQuery.removePadding(
                      context: context,
                      removeTop: true,
                      child: _list(context),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _list(BuildContext context) {
    final t = context.l10n;
    const physics = AlwaysScrollableScrollPhysics();

    if (!controller.hasLoaded) {
      if (controller.isLoading || controller.loadError.isEmpty) {
        return ListView(
          physics: physics,
          children: const [
            Padding(
              padding: EdgeInsets.only(top: 80),
              child: Center(child: CircularProgressIndicator()),
            ),
          ],
        );
      }
      return ListView(
        physics: physics,
        padding: const EdgeInsets.only(top: 44),
        children: [LoadErrorPage(onRetry: controller.loadData)],
      );
    }

    final entries = controller.entries;
    final hasError = controller.loadError.isNotEmpty;
    final leading = (hasError ? 1 : 0) + (entries.isEmpty ? 1 : 0);
    return ListView.builder(
      physics: physics,
      padding: const EdgeInsets.fromLTRB(0, 12, 0, 24),
      itemCount: leading + entries.length + 1,
      itemBuilder: (context, index) {
        if (hasError && index == 0) {
          return Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
            child: Text(
              controller.loadError,
              style: sText(size: 13, color: SellerColors.danger),
            ),
          );
        }
        if (entries.isEmpty && index == leading - 1) {
          return ListMessageCard(
            icon: PhosphorIconsRegular.receipt,
            title: t.ledgerEmptyTitle,
            body: t.ledgerEmptyBody,
          );
        }
        final i = index - leading;
        if (i >= entries.length) {
          return LoadMoreFooter(
            isLoading: controller.isLoadingMore,
            error: controller.loadMoreError,
            onRetry: controller.loadMore,
          );
        }
        return _LedgerTile(entry: entries[i]);
      },
    );
  }
}

class _LedgerTile extends StatelessWidget {
  const _LedgerTile({required this.entry});

  final LedgerEntry entry;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final credit = entry.isCredit;
    final (IconData icon, Color bg, Color fg) = switch (entry.type) {
      'payout' => (
          PhosphorIconsRegular.bank,
          SellerColors.field,
          SellerColors.ink
        ),
      'sale_reversal' || 'payout_reversal' => (
          PhosphorIconsRegular.arrowUDownLeft,
          credit ? SellerColors.successSoft : SellerColors.dangerSoft,
          credit ? SellerColors.success : SellerColors.danger
        ),
      'refund_clawback' => (
          PhosphorIconsRegular.receipt,
          SellerColors.warningSoft,
          SellerColors.warning
        ),
      'adjustment' => (
          PhosphorIconsRegular.scales,
          SellerColors.warningSoft,
          SellerColors.warning
        ),
      _ => (
          PhosphorIconsRegular.storefront,
          credit ? SellerColors.successSoft : SellerColors.dangerSoft,
          credit ? SellerColors.success : SellerColors.danger
        ),
    };
    final order = entry.orderNumber;
    final balance = entry.balanceAfter;
    final refundNote = entry.refundNote;
    final details = [
      if (refundNote != null) refundNote,
      if (order != null) t.ledgerOrderRef(order),
      entry.dateLabel,
    ].where((e) => e.isNotEmpty).join(' · ');

    return SellerCard(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      onTap: entry.orderId == null
          ? null
          : () => AppNav.toOrderDetail('${entry.orderId}'),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(child: PhosphorIcon(icon, size: 18, color: fg)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(entry.label,
                    style: sText(size: 14, weight: FontWeight.w700)),
                if (details.isNotEmpty)
                  Text(
                    details,
                    style: sText(
                        size: 12,
                        weight: FontWeight.w500,
                        color: SellerColors.muted),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                entry.amountLabel,
                style: sMono(
                  size: 15,
                  color: credit ? SellerColors.success : SellerColors.ink,
                ),
              ),
              if (balance != null)
                Text(
                  t.ledgerBalanceAfter(Money.format(balance)),
                  style: sText(
                      size: 11,
                      weight: FontWeight.w500,
                      color: SellerColors.muted),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
