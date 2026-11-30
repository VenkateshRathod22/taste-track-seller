import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';
import 'package:rapidmart_ui/rapidmart_ui.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/widgets/load_error.dart';
import '../../../core/models/seller_earnings.dart';
import '../../../core/money/money.dart';
import '../../../core/navigation/app_nav.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/theme/seller_colors.dart';
import '../../../core/widgets/seller_ui.dart';
import '../controllers/earnings_controller.dart';
import '../widgets/list_states.dart';

class EarningsScreen extends GetView<EarningsController> {
  const EarningsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return GetBuilder<EarningsController>(
      builder: (_) => AnnotatedRegion<SystemUiOverlayStyle>(
        value: sellerOverlayStyle(),
        child: Scaffold(
          backgroundColor: SellerColors.page,
          body: Column(
            children: [
              SellerPageHeader(title: t.earnTitle),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: controller.loadData,
                  child: NotificationListener<ScrollNotification>(
                    onNotification: (n) {
                      if (nearListEnd(n)) controller.loadMorePayouts();
                      return false;
                    },
                    child: MediaQuery.removePadding(
                      context: context,
                      removeTop: true,
                      child: ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(0, 12, 0, 16),
                        children: _content(context),
                      ),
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

  List<Widget> _content(BuildContext context) {
    final t = context.l10n;
    final summary = controller.summary;

    // Nothing loaded yet: a spinner, or an error with Retry — never zeros.
    if (summary == null) {
      if (controller.isLoading || controller.loadError.isEmpty) {
        return const [
          Padding(
            padding: EdgeInsets.only(top: 80),
            child: Center(child: CircularProgressIndicator()),
          ),
        ];
      }
      return [
        const SizedBox(height: 32),
        LoadErrorPage(onRetry: controller.loadData),
      ];
    }

    return [
      // A refresh failed: keep the last good numbers, say so.
      if (controller.loadError.isNotEmpty)
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
          child: Text(
            controller.loadError,
            style: sText(size: 13, color: SellerColors.danger),
          ),
        ),
      _BalanceCard(
        summary: summary,
        onWithdraw: () => _openWithdraw(context),
      ),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: SellerStatTile(
                icon: PhosphorIconsRegular.trendUp,
                value: summary.last30DaysNetLabel,
                label: t.earnNet30Days,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: SellerStatTile(
                icon: PhosphorIconsRegular.hourglassMedium,
                value: summary.heldLabel,
                label: t.earnPendingPayouts,
              ),
            ),
          ],
        ),
      ),
      if (summary.last30DaysRefunds > 0)
        SellerCard(
          margin: const EdgeInsets.fromLTRB(20, 10, 20, 0),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          onTap: AppNav.toLedger,
          child: Row(
            children: [
              PhosphorIcon(PhosphorIconsRegular.arrowCounterClockwise,
                  size: 18, color: SellerColors.danger),
              const SizedBox(width: 10),
              Expanded(
                child: Text(t.earnRefunds30Days,
                    style: sText(size: 13.5, weight: FontWeight.w600)),
              ),
              Text(Money.format(-summary.last30DaysRefunds),
                  style: sMono(size: 14, color: SellerColors.danger)),
            ],
          ),
        ),
      if (summary.holdDays > 0 || summary.clearing > 0)
        _ClearingCard(summary: summary),
      const SizedBox(height: 12),
      _LedgerLink(),
      const SizedBox(height: 4),
      SellerSectionTitle(title: t.earnPayoutHistory),
      if (controller.payouts.isEmpty)
        Padding(
          padding: const EdgeInsets.all(20),
          child: Text(
            t.earnNoPayouts,
            style: sText(size: 13, color: SellerColors.muted),
          ),
        ),
      for (final payout in controller.payouts) _PayoutTile(payout: payout),
      LoadMoreFooter(
        isLoading: controller.isLoadingMorePayouts,
        error: controller.payoutsMoreError,
        onRetry: controller.loadMorePayouts,
      ),
      const SizedBox(height: 16),
    ];
  }

  Future<void> _openWithdraw(BuildContext context) async {
    if (!controller.hasLoaded || controller.isSubmitting) return;
    final t = context.l10n;
    controller.prepareWithdraw();
    final ok = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: SellerColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) => _WithdrawSheet(controller: controller),
    );
    // Errors belong to the sheet; don't leave them for the next open.
    controller.withdrawError = '';
    if (ok == true) {
      RapidToast.success(t.earnPayoutRequestedBody,
          title: t.earnPayoutRequestedTitle);
    }
  }
}

class _BalanceCard extends StatelessWidget {
  const _BalanceCard({required this.summary, required this.onWithdraw});

  final SellerEarnings summary;
  final VoidCallback onWithdraw;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final onPrimary = SellerColors.onPrimary;
    final base = HSLColor.fromColor(SellerColors.primary);
    final highlight =
        base.withLightness((base.lightness + 0.08).clamp(0.0, 1.0)).toColor();
    final shade =
        base.withLightness((base.lightness - 0.08).clamp(0.0, 1.0)).toColor();
    final canWithdraw = summary.canWithdraw;
    final minimum = summary.minimumLabel;
    final cycle = summary.payoutCycleLabel;

    return Container(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 14),
      padding: const EdgeInsets.all(20),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: RadialGradient(
          center: AlignmentDirectional.topStart,
          radius: 1.3,
          colors: [highlight, SellerColors.primary, shade],
          stops: const [0, 0.45, 1],
        ),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          PositionedDirectional(
            end: -30,
            bottom: -40,
            child: PhosphorIcon(
              PhosphorIconsFill.wallet,
              size: 150,
              color: onPrimary.withValues(alpha: 0.1),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                t.earnAvailableBalance,
                style: sText(
                    size: 13,
                    weight: FontWeight.w500,
                    color: onPrimary.withValues(alpha: 0.75)),
              ),
              const SizedBox(height: 6),
              Text(
                summary.availableLabel,
                style:
                    sMono(size: 36, weight: FontWeight.w600, color: onPrimary),
              ),
              if (minimum != null) ...[
                const SizedBox(height: 4),
                Text.rich(
                  TextSpan(
                    style: sText(
                      size: 12,
                      weight: FontWeight.w500,
                      color: onPrimary.withValues(alpha: 0.82),
                    ),
                    children: [
                      TextSpan(text: '${t.earnMinimumPayout} '),
                      TextSpan(
                        text: minimum,
                        style: sText(
                            size: 12,
                            weight: FontWeight.w800,
                            color: onPrimary),
                      ),
                    ],
                  ),
                ),
              ],
              if (cycle != null) ...[
                const SizedBox(height: 2),
                Text(
                  t.earnPayoutSchedule(cycle),
                  style: sText(
                    size: 12,
                    weight: FontWeight.w500,
                    color: onPrimary.withValues(alpha: 0.82),
                  ),
                ),
              ],
              const SizedBox(height: 14),
              Opacity(
                opacity: canWithdraw ? 1 : 0.6,
                child: Material(
                  color: onPrimary,
                  borderRadius: BorderRadius.circular(14),
                  child: InkWell(
                    onTap: canWithdraw ? onWithdraw : null,
                    borderRadius: BorderRadius.circular(14),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 12),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          PhosphorIcon(
                            PhosphorIconsFill.bank,
                            size: 16,
                            color: SellerColors.primary,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            t.earnWithdraw,
                            style: sText(
                              size: 13,
                              weight: FontWeight.w800,
                              color: SellerColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              if (!canWithdraw) ...[
                const SizedBox(height: 8),
                if (summary.meetsMinimum && !summary.bankVerified)
                  GestureDetector(
                    onTap: () => Get.toNamed(AppRoutes.payoutSettings),
                    child: Text(
                      summary.hasBankAccount
                          ? (summary.bankStatus == 'rejected'
                              ? t.earnBankRejectedNotice
                              : t.earnBankPendingNotice)
                          : t.earnNoBankNotice,
                      style: sText(
                        size: 12,
                        weight: FontWeight.w700,
                        color: onPrimary,
                      ).copyWith(
                          decoration: TextDecoration.underline,
                          decorationColor: onPrimary),
                    ),
                  )
                else
                  Text(
                    summary.available <= 0 || minimum == null
                        ? t.earnNothingToWithdraw
                        : t.earnBelowMinimumNotice(minimum),
                    style: sText(
                      size: 12,
                      weight: FontWeight.w500,
                      color: onPrimary.withValues(alpha: 0.85),
                    ),
                  ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

/// Earnings still inside the hold period, with why they can't be withdrawn.
class _ClearingCard extends StatelessWidget {
  const _ClearingCard({required this.summary});

  final SellerEarnings summary;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return SellerCard(
      margin: const EdgeInsets.fromLTRB(20, 10, 20, 0),
      padding: const EdgeInsets.all(14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _IconBox(
            icon: PhosphorIconsRegular.clockCountdown,
            bg: SellerColors.warningSoft,
            fg: SellerColors.warning,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(t.earnClearing,
                          style: sText(size: 14, weight: FontWeight.w700)),
                    ),
                    Text(summary.clearingLabel, style: sMono(size: 15)),
                  ],
                ),
                if (summary.holdDays > 0) ...[
                  const SizedBox(height: 3),
                  Text(
                    t.earnClearingHint(summary.holdDays),
                    style: sText(
                      size: 12,
                      weight: FontWeight.w500,
                      color: SellerColors.muted,
                      height: 1.4,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LedgerLink extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return SellerCard(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 0),
      padding: const EdgeInsets.all(14),
      onTap: AppNav.toLedger,
      child: Row(
        children: [
          _IconBox(
            icon: PhosphorIconsRegular.listBullets,
            bg: SellerColors.primarySoft,
            fg: SellerColors.primary,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(t.ledgerTitle,
                    style: sText(size: 14, weight: FontWeight.w700)),
                Text(
                  t.ledgerSubtitleWithRefunds,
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
            color: SellerColors.muted,
          ),
        ],
      ),
    );
  }
}

class _PayoutTile extends StatelessWidget {
  const _PayoutTile({required this.payout});

  final PayoutRow payout;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final requested = payout.requestedLabel;
    final paid = payout.paidLabel;
    final reason = payout.rejectionReason;
    return SellerCard(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _PayoutStatusIcon(payout: payout),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(payout.label,
                    style: sText(size: 14, weight: FontWeight.w700)),
                Text(
                  [
                    if (requested.isNotEmpty) t.earnRequestedOn(requested),
                    payout.statusLabel,
                    payout.bank,
                  ].where((e) => e.isNotEmpty).join(' · '),
                  style: sText(
                    size: 12,
                    weight: FontWeight.w500,
                    color: SellerColors.muted,
                  ),
                ),
                if (payout.isPaid && paid.isNotEmpty)
                  Text(
                    t.earnPaidOn(paid),
                    style: sText(
                      size: 12,
                      weight: FontWeight.w600,
                      color: SellerColors.success,
                    ),
                  ),
                if (payout.isClosed && reason != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    t.earnRejectionReason(reason),
                    style: sText(
                      size: 12,
                      weight: FontWeight.w600,
                      color: SellerColors.danger,
                      height: 1.35,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(payout.amountLabel, style: sMono(size: 15)),
        ],
      ),
    );
  }
}

class _WithdrawSheet extends StatelessWidget {
  const _WithdrawSheet({required this.controller});

  final EarningsController controller;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final prefix = Money.inputPrefix;
    final suffix = Money.inputSuffix;
    return Padding(
      // Lift the sheet above the keyboard.
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
            20, 16, 20, 20 + MediaQuery.paddingOf(context).bottom),
        // Own builder so the submitting label and validation errors update
        // while the sheet is open.
        child: GetBuilder<EarningsController>(
          builder: (_) {
            final summary = controller.summary;
            final minimum = summary?.minimumLabel;
            return Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(t.earnRequestPayout,
                    style: sText(size: 16, weight: FontWeight.w800)),
                const SizedBox(height: 6),
                if (summary != null)
                  Text(
                    t.earnWithdrawAvailable(summary.availableLabel),
                    style: sText(size: 12, color: SellerColors.muted),
                  ),
                if (minimum != null)
                  Text(
                    t.earnWithdrawMinimum(minimum),
                    style: sText(size: 12, color: SellerColors.muted),
                  ),
                const SizedBox(height: 12),
                TextField(
                  controller: controller.withdrawAmount,
                  autofocus: true,
                  enabled: !controller.isSubmitting,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(
                        RegExp(r'[0-9٠-٩۰-۹.,٫٬]')),
                  ],
                  onChanged: (_) => controller.clearWithdrawError(),
                  style: sText(size: 16, weight: FontWeight.w700),
                  decoration: InputDecoration(
                    prefixText: prefix == null ? null : '$prefix ',
                    suffixText: suffix == null ? null : ' $suffix',
                    filled: true,
                    fillColor: SellerColors.field,
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14)),
                  ),
                ),
                if (controller.withdrawError.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(
                    controller.withdrawError,
                    style: sText(size: 12.5, color: SellerColors.danger),
                  ),
                ],
                const SizedBox(height: 12),
                SellerPrimaryBtn(
                  label: controller.isSubmitting
                      ? t.earnSubmitting
                      : t.earnConfirmWithdraw,
                  onPressed: () async {
                    if (controller.isSubmitting) return;
                    final success = await controller.requestWithdraw();
                    // Pop only this sheet's route — never the page under it.
                    if (success && context.mounted) {
                      Navigator.of(context).pop(true);
                    }
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _IconBox extends StatelessWidget {
  const _IconBox({required this.icon, required this.bg, required this.fg});

  final IconData icon;
  final Color bg;
  final Color fg;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 34,
      height: 34,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(child: PhosphorIcon(icon, size: 18, color: fg)),
    );
  }
}

class _PayoutStatusIcon extends StatelessWidget {
  const _PayoutStatusIcon({required this.payout});

  final PayoutRow payout;

  @override
  Widget build(BuildContext context) {
    final (IconData icon, Color bg, Color fg) = payout.isPaid
        ? (
            PhosphorIconsBold.check,
            SellerColors.successSoft,
            SellerColors.success
          )
        : payout.isHolding
            ? (
                PhosphorIconsBold.clock,
                SellerColors.warningSoft,
                SellerColors.warning
              )
            : (
                PhosphorIconsBold.x,
                SellerColors.dangerSoft,
                SellerColors.danger
              );
    return _IconBox(icon: icon, bg: bg, fg: fg);
  }
}
