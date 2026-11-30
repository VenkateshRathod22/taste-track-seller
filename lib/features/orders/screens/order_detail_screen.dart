import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/widgets/load_error.dart';
import '../../../core/models/seller_order.dart';
import '../../../core/config/app_config_controller.dart';
import '../../../core/navigation/app_nav.dart';
import '../../../core/theme/seller_colors.dart';
import '../../../core/widgets/seller_ui.dart';
import '../../../shell/ui_helpers.dart';
import '../controllers/order_detail_controller.dart';
import '../../support/models/support_ticket.dart';
import '../../support/screens/support_screens.dart';
import '../widgets/alarm_ringing_banner.dart';
import '../widgets/order_actions.dart';
import '../widgets/order_widgets.dart';
import '../../prescriptions/widgets/rx_widgets.dart';

class OrderDetailScreen extends StatefulWidget {
  const OrderDetailScreen({super.key});

  @override
  State<OrderDetailScreen> createState() => _OrderDetailScreenState();
}

class _OrderDetailScreenState extends State<OrderDetailScreen> {
  late final String _id;
  late final OrderDetailController _c;
  bool _owns = false;

  @override
  void initState() {
    super.initState();
    _id = Get.parameters['id'] ?? '';
    if (Get.isRegistered<OrderDetailController>(tag: _id)) {
      _c = Get.find<OrderDetailController>(tag: _id);
    } else {
      _c = Get.put(OrderDetailController(_id), tag: _id);
      _owns = true;
    }
  }

  @override
  void dispose() {
    if (_owns) Get.delete<OrderDetailController>(tag: _id, force: true);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: sellerOverlayStyle(),
      child: Scaffold(
        backgroundColor: SellerColors.page,
        body: Obx(() {
          final order = _c.order.value;
          return Column(
            children: [
              SellerPageHeader(
                child: Row(
                  children: [
                    SellerIconBtn(
                      icon: context.isRtl
                          ? PhosphorIconsRegular.arrowRight
                          : PhosphorIconsRegular.arrowLeft,
                      plain: true,
                      onTap: popPage,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        order != null ? t.ordNumber(order.number) : '',
                        style: sText(
                            size: 18,
                            weight: FontWeight.w800,
                            letterSpacing: -0.02 * 18),
                      ),
                    ),
                    if (order != null) OrderStatusBadge(order: order),
                  ],
                ),
              ),
              Expanded(
                // A 404 after a cached first paint means the order is gone
                // (or no longer this shop's): don't keep showing the copy.
                child: order == null || _c.notFound.value
                    ? _placeholder(t)
                    : _body(context, order),
              ),
              if (order != null &&
                  !_c.notFound.value &&
                  OrderActionsBar.hasAnyAction(order, showCancel: true))
                _footer(order),
            ],
          );
        }),
      ),
    );
  }

  Widget _placeholder(AppLocalizations t) {
    if (_c.notFound.value) {
      return _message(
        icon: PhosphorIconsRegular.magnifyingGlass,
        title: t.ordNotFoundTitle,
        body: t.ordNotFoundBody,
        action: t.commonBack,
        onAction: popPage,
      );
    }
    if (_c.errorMessage.value.isNotEmpty && !_c.isLoading.value) {
      return LoadErrorPage(onRetry: _c.load);
    }
    return Center(
        child: CircularProgressIndicator(color: SellerColors.primary));
  }

  Widget _message({
    required IconData icon,
    required String title,
    required String body,
    required String action,
    required VoidCallback onAction,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            PhosphorIcon(icon, size: 36, color: SellerColors.muted),
            const SizedBox(height: 12),
            Text(title,
                textAlign: TextAlign.center,
                style: sText(size: 16, weight: FontWeight.w800)),
            const SizedBox(height: 6),
            Text(
              body,
              textAlign: TextAlign.center,
              style: sText(
                  size: 13,
                  weight: FontWeight.w500,
                  color: SellerColors.muted,
                  height: 1.4),
            ),
            const SizedBox(height: 12),
            TextButton(onPressed: onAction, child: Text(action)),
          ],
        ),
      ),
    );
  }

  Widget _footer(SellerOrder order) {
    return Container(
      padding: EdgeInsets.fromLTRB(
          20, 14, 20, 14 + MediaQuery.paddingOf(context).bottom),
      decoration: BoxDecoration(
        color: SellerColors.surface,
        border: Border(top: BorderSide(color: SellerColors.border)),
      ),
      // Accepting keeps the seller on the order they're about to prepare;
      // the bar re-renders with the next step from the updated copy.
      child: OrderActionsBar(
        order: order,
        showCancel: true,
        onAccepted: (updated) => _c.order.value = updated,
        onCancelled: (updated) => _c.order.value = updated,
        // Closes this page, not whatever opened above it meanwhile (the
        // new-order card).
        onRejected: () => AppNav.closeRoute(ModalRoute.of(context)),
      ),
    );
  }

  Widget _body(BuildContext context, SellerOrder order) {
    final t = context.l10n;
    return RefreshIndicator(
      color: SellerColors.primary,
      onRefresh: _c.load,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          AlarmRingingBanner(viewingOrderId: order.id),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 2, 20, 12),
            child: Row(
              children: [
                if (order.ago.isNotEmpty) ...[
                  PhosphorIcon(PhosphorIconsRegular.clock,
                      size: 16, color: SellerColors.muted),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      t.ordPlacedAgo(order.ago),
                      overflow: TextOverflow.ellipsis,
                      style: sText(
                          size: 12.5,
                          weight: FontWeight.w500,
                          color: SellerColors.muted),
                    ),
                  ),
                ] else
                  const Spacer(),
                if (order.isPickup) ...[
                  SellerBadge(
                    label: t.ordPickup,
                    icon: PhosphorIconsFill.storefront,
                  ),
                  const SizedBox(width: 6),
                ],
                SellerBadge(
                  label: order.paymentLabelOf(t),
                  variant: order.isCod
                      ? SellerBadgeVariant.warning
                      : SellerBadgeVariant.prepaid,
                  icon: order.isCod
                      ? PhosphorIconsFill.money
                      : PhosphorIconsFill.checkCircle,
                ),
              ],
            ),
          ),
          if (order.closedReason != null)
            SellerCard(
              margin: const EdgeInsets.fromLTRB(20, 0, 20, 12),
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  PhosphorIcon(PhosphorIconsFill.xCircle,
                      size: 18, color: SellerColors.danger),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      t.ordReasonLabel(order.closedReason!),
                      style: sText(size: 13, weight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            ),
          if (order.scheduledLabel != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
              child: ScheduledOrderStrip(label: order.scheduledLabel!),
            ),
          _customerCard(t, order),
          if (order.deliveryNotes != null ||
              order.deliveryInstructions.isNotEmpty) ...[
            SellerMLabel(t.ordDeliveryNotes),
            SellerCard(
              margin: const EdgeInsets.fromLTRB(20, 0, 20, 12),
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Doorstep preferences ticked at checkout.
                  for (final instruction in order.deliveryInstructions)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        children: [
                          PhosphorIcon(PhosphorIconsRegular.door,
                              size: 18, color: SellerColors.warning),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(instruction,
                                style:
                                    sText(size: 13.5, weight: FontWeight.w600)),
                          ),
                        ],
                      ),
                    ),
                  if (order.deliveryNotes != null)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        PhosphorIcon(PhosphorIconsRegular.note,
                            size: 18, color: SellerColors.warning),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(order.deliveryNotes!,
                              style: sText(
                                  size: 13.5,
                                  weight: FontWeight.w500,
                                  height: 1.4)),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ],
          if (order.prescriptions.isNotEmpty) ...[
            SellerMLabel(t.rxOrderPrescriptions),
            for (final prescription in order.prescriptions)
              SellerCard(
                margin: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                              rxPatientLine(t,
                                  name: prescription.patientName ??
                                      order.customerName),
                              style: sText(size: 14, weight: FontWeight.w700)),
                        ),
                        SellerBadge(
                          label: order.rxStatus == 'approved'
                              ? t.rxVerifiedBadge
                              : order.rxStatus == 'rejected'
                                  ? t.rxRejectedBadge
                                  : t.rxVerifyBadge,
                          variant: order.rxStatus == 'approved'
                              ? SellerBadgeVariant.success
                              : order.rxStatus == 'rejected'
                                  ? SellerBadgeVariant.danger
                                  : SellerBadgeVariant.warning,
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    RxFilesStrip(files: prescription.files),
                  ],
                ),
              ),
          ],
          SellerMLabel(t.ordItemsHeader(order.itemCount)),
          SellerCard(
            margin: const EdgeInsets.fromLTRB(20, 0, 20, 12),
            child: Column(
              children: [
                for (var i = 0; i < order.items.length; i++) ...[
                  if (i > 0) Divider(height: 1, color: SellerColors.border),
                  _itemRow(t, order, order.items[i]),
                ],
              ],
            ),
          ),
          SellerMLabel(t.ordMoneyCustomerPaid),
          _customerPaid(t, order),
          SellerMLabel(t.ordMoneyYourPayout),
          _payout(t, order),
          SellerMLabel(t.ordFulfilment),
          _fulfilment(t, order),
          SellerMLabel(t.ordTlTitle),
          _timeline(t, order),
          _helpLink(t, order),
        ],
      ),
    );
  }

  /// "Get help with this order": a support ticket about this order.
  Widget _helpLink(AppLocalizations t, SellerOrder order) {
    return SellerCard(
      key: const ValueKey('order-get-help'),
      margin: const EdgeInsets.fromLTRB(20, 4, 20, 0),
      onTap: () async {
        final created = await Get.to<SupportTicket>(() =>
            NewTicketScreen(orderId: order.id, orderNumber: order.number));
        // Straight into the conversation it started.
        if (created != null) {
          Get.to(() => TicketDetailScreen(ticketId: created.id));
        }
      },
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      child: Row(
        children: [
          PhosphorIcon(PhosphorIconsRegular.lifebuoy,
              size: 18, color: SellerColors.primary),
          const SizedBox(width: 10),
          Expanded(
            child: Text(t.ordGetHelp,
                style: sText(size: 13.5, weight: FontWeight.w700)),
          ),
          PhosphorIcon(
              context.isRtl
                  ? PhosphorIconsRegular.caretLeft
                  : PhosphorIconsRegular.caretRight,
              size: 16,
              color: SellerColors.muted),
        ],
      ),
    );
  }

  Widget _customerCard(AppLocalizations t, SellerOrder order) {
    final phone = order.customerPhone;
    return SellerCard(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 12),
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: SellerColors.field,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: PhosphorIcon(PhosphorIconsFill.user,
                  size: 20, color: SellerColors.muted),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(order.customerNameOf(t),
                    style: sText(size: 15, weight: FontWeight.w800)),
                if (order.address.isNotEmpty) ...[
                  const SizedBox(height: 3),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      PhosphorIcon(PhosphorIconsRegular.mapPin,
                          size: 14, color: SellerColors.muted),
                      const SizedBox(width: 5),
                      Expanded(
                        child: Text(
                          order.address,
                          style: sText(
                              size: 12.5,
                              weight: FontWeight.w500,
                              color: SellerColors.muted),
                        ),
                      ),
                    ],
                  ),
                ],
                if (phone != null) ...[
                  const SizedBox(height: 3),
                  Text(
                    phone,
                    textDirection: TextDirection.ltr,
                    style: sMono(size: 12.5, color: SellerColors.muted),
                  ),
                ],
              ],
            ),
          ),
          if (phone != null && !order.isClosed)
            Tooltip(
              message: t.ordCallCustomer,
              child: SellerIconBtn(
                icon: PhosphorIconsFill.phone,
                soft: true,
                onTap: () => callPhone(phone),
              ),
            ),
        ],
      ),
    );
  }

  Widget _itemRow(AppLocalizations t, SellerOrder order, SellerOrderItem item) {
    final options = item.optionsText;
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          OrderItemThumb(imageUrl: item.imageUrl),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.title,
                    style: sText(size: 14, weight: FontWeight.w600)),
                if (options != null && options.isNotEmpty) ...[
                  const SizedBox(height: 3),
                  Text(
                    options,
                    style: sText(
                        size: 12.5,
                        weight: FontWeight.w600,
                        color: SellerColors.ink,
                        height: 1.35),
                  ),
                ],
                if (item.notes != null) ...[
                  const SizedBox(height: 4),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: SellerColors.warningSoft,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      t.ordItemNote(item.notes!),
                      style: sText(
                          size: 12,
                          weight: FontWeight.w600,
                          color: SellerColors.warning,
                          height: 1.35),
                    ),
                  ),
                ],
                const SizedBox(height: 3),
                Text(
                  t.ordQtyTimesPrice(
                      item.qty, order.formatMoney(item.unitPrice)),
                  style: sMono(size: 12, color: SellerColors.muted),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            order.formatMoney(item.computedLineTotal),
            style: sMono(size: 13, weight: FontWeight.w700),
          ),
        ],
      ),
    );
  }

  /// What the customer was charged, and how it was paid.
  Widget _customerPaid(AppLocalizations t, SellerOrder order) {
    final money = order.money;
    final f = order.formatMoney;
    return SellerCard(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 12),
      child: Column(
        children: [
          _sumRow(t.ordSubtotal, f(money.items), first: true),
          _sumRow(
            t.ordDelivery,
            money.delivery == 0 ? t.ordFree : f(money.delivery),
            valueColor: money.delivery == 0 ? SellerColors.success : null,
          ),
          if (money.discount > 0) ...[
            _sumRow(t.ordDiscount, f(-money.discount)),
            for (final promo in order.promotions) _promoRow(t, order, promo),
          ],
          _totalRow(t.ordTotal, f(money.customerTotal)),
          _sumRow(t.ordMoneyPayment, _paymentText(t, order)),
          if (money.refunded > 0)
            _sumRow(
              order.isFullyRefunded
                  ? t.ordMoneyRefundedFull
                  : t.ordMoneyRefundedPartly,
              f(-money.refunded),
              valueColor: SellerColors.danger,
            ),
        ],
      ),
    );
  }

  String _paymentText(AppLocalizations t, SellerOrder order) {
    final status = switch (order.paymentStatus) {
      'paid' => t.ordMoneyStatusPaid,
      'refunded' => t.ordMoneyStatusRefunded,
      'failed' => t.ordMoneyStatusFailed,
      'pending' =>
        order.isCod ? t.ordMoneyStatusCollect : t.ordMoneyStatusPending,
      _ => null,
    };
    final method = order.paymentLabelOf(t);
    return status == null ? method : '$method · $status';
  }

  /// "Weekend deal (CODE) · Funded by the platform".
  Widget _promoRow(
      AppLocalizations t, SellerOrder order, SellerOrderPromotion promo) {
    final funding = promo.fundingLabel ??
        switch (promo.funding) {
          'seller' => t.ordMoneyFundedByYou,
          'platform' => t.ordMoneyFundedByPlatform,
          'cofunded' => t.ordMoneyCofunded,
          _ => null,
        };
    final name = [
      promo.name ?? t.ordDiscount,
      if (promo.code != null) '(${promo.code})',
    ].join(' ');
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(28, 0, 14, 10),
      child: Row(
        children: [
          Expanded(
            child: Text(
              funding == null ? name : '$name · $funding',
              style: sText(
                  size: 12, weight: FontWeight.w500, color: SellerColors.muted),
            ),
          ),
          Text(order.formatMoney(-promo.amount),
              style: sMono(size: 12, color: SellerColors.muted)),
        ],
      ),
    );
  }

  /// What the shop is credited: items − its share of the discount −
  /// commission. Delivery fees and platform-funded discounts never touch it;
  /// cancelled/rejected orders earn nothing.
  Widget _payout(AppLocalizations t, SellerOrder order) {
    final money = order.money;
    final f = order.formatMoney;
    if (money.isVoid) {
      return SellerCard(
        margin: const EdgeInsets.fromLTRB(20, 0, 20, 12),
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            PhosphorIcon(PhosphorIconsFill.prohibit,
                size: 18, color: SellerColors.muted),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(t.ordMoneyNotEarned,
                      style: sText(size: 14, weight: FontWeight.w800)),
                  const SizedBox(height: 2),
                  Text(
                    order.rawStatus == 'rejected'
                        ? t.ordMoneyNotEarnedRejected
                        : t.ordMoneyNotEarnedCancelled,
                    style: sText(
                        size: 12.5,
                        weight: FontWeight.w500,
                        color: SellerColors.muted,
                        height: 1.35),
                  ),
                ],
              ),
            ),
            Text(f(0), style: sMono(size: 14, color: SellerColors.muted)),
          ],
        ),
      );
    }
    final rate = money.commissionRate;
    return SellerCard(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 12),
      child: Column(
        children: [
          _sumRow(t.ordMoneyItems, f(money.items), first: true),
          if (money.shopDiscount > 0)
            _sumRow(t.ordMoneyShopDiscount, f(-money.shopDiscount)),
          if (money.commission > 0)
            _sumRow(
              rate != null && rate > 0
                  ? t.ordMoneyCommissionRate(_percent(rate))
                  : t.ordCommission,
              f(-money.commission),
            ),
          if (money.tax != 0)
            _sumRow(
              money.tax > 0
                  ? t.ordMoneyTaxYouRemit
                  : t.ordMoneyTaxPlatformRemits,
              f(money.tax),
            ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
            decoration: BoxDecoration(
              color: SellerColors.successSoft,
              border: Border(top: BorderSide(color: SellerColors.border)),
            ),
            child: Row(
              children: [
                Text(t.ordYourEarning,
                    style: sText(
                        size: 14,
                        weight: FontWeight.w800,
                        color: SellerColors.success)),
                const Spacer(),
                Text(
                  f(money.payout),
                  style: sMono(
                      size: 15,
                      weight: FontWeight.w800,
                      color: SellerColors.success),
                ),
              ],
            ),
          ),
          if (money.refundShopShare > 0) ...[
            _sumRow(t.ordMoneyRefundShare, f(-money.refundShopShare),
                valueColor: SellerColors.danger),
            _sumRow(t.ordMoneyAfterRefunds, f(money.payoutAfterRefunds)),
          ],
          if (money.platformDiscount > 0 || money.delivery > 0)
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 12),
              child: Text(
                money.platformDiscount > 0
                    ? t.ordMoneyPlatformNote(f(money.platformDiscount))
                    : t.ordMoneyDeliveryNote,
                style: sText(
                    size: 11.5,
                    weight: FontWeight.w500,
                    color: SellerColors.muted,
                    height: 1.35),
              ),
            ),
        ],
      ),
    );
  }

  static String _percent(double rate) {
    final whole = rate.truncateToDouble() == rate;
    return whole ? rate.toStringAsFixed(0) : rate.toStringAsFixed(1);
  }

  Widget _totalRow(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      decoration: BoxDecoration(
        color: SellerColors.field,
        border: Border(top: BorderSide(color: SellerColors.border)),
      ),
      child: Row(
        children: [
          Text(label, style: sText(size: 14, weight: FontWeight.w800)),
          const Spacer(),
          Text(value, style: sMono(size: 15, weight: FontWeight.w800)),
        ],
      ),
    );
  }

  /// Placed → accepted → ready → picked up → delivered (or cancelled).
  Widget _timeline(AppLocalizations t, SellerOrder order) {
    final steps = <(String, DateTime?, bool)>[
      (t.ordTlPlaced, order.placedAt, true),
      if (order.rawStatus == 'rejected')
        (t.ordTlRejected, order.cancelledAt, true)
      else ...[
        (t.ordTlAccepted, order.acceptedAt, order.acceptedAt != null),
        (t.ordTlReady, order.readyAt, order.readyAt != null),
        (t.ordTlPickedUp, order.pickedUpAt, order.pickedUpAt != null),
        if (order.rawStatus == 'cancelled')
          (t.ordTlCancelled, order.cancelledAt, true)
        else
          (t.ordTlDelivered, order.deliveredAt, order.deliveredAt != null),
      ],
    ];
    final prep = order.acceptedAt != null && order.readyAt != null
        ? order.readyAt!.difference(order.acceptedAt!).inMinutes
        : null;
    return SellerCard(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 12),
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 8),
      child: Column(
        children: [
          for (var i = 0; i < steps.length; i++)
            _timelineRow(
              steps[i].$1,
              steps[i].$2,
              done: steps[i].$3,
              last: i == steps.length - 1,
              danger: i == steps.length - 1 &&
                  (order.rawStatus == 'cancelled' ||
                      order.rawStatus == 'rejected'),
            ),
          if (prep != null && prep >= 0)
            Padding(
              padding: const EdgeInsets.only(top: 2, bottom: 4),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  t.ordTlPrepTook(prep),
                  style: sText(
                      size: 12,
                      weight: FontWeight.w600,
                      color: SellerColors.muted),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _timelineRow(String label, DateTime? at,
      {required bool done, required bool last, bool danger = false}) {
    final color = danger
        ? SellerColors.danger
        : done
            ? SellerColors.success
            : SellerColors.border;
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Column(
            children: [
              Container(
                width: 12,
                height: 12,
                margin: const EdgeInsets.only(top: 3),
                decoration: BoxDecoration(
                  color: done ? color : SellerColors.surface,
                  shape: BoxShape.circle,
                  border: Border.all(color: color, width: 2),
                ),
              ),
              if (!last)
                Expanded(
                  child: Container(width: 2, color: SellerColors.border),
                ),
            ],
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      label,
                      style: sText(
                        size: 13,
                        weight: done ? FontWeight.w700 : FontWeight.w500,
                        color: done ? SellerColors.ink : SellerColors.muted,
                      ),
                    ),
                  ),
                  if (at != null)
                    Text(
                      sellerClock(at),
                      style: sMono(size: 12, color: SellerColors.muted),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _fulfilment(AppLocalizations t, SellerOrder order) {
    final riderName = order.riderName;
    final riderPhone = order.riderPhone;
    final riderStatus = order.riderStatusLabelOf(t);
    final subtitle = riderName != null
        ? [t.ordRiderAssigned(riderName), if (riderStatus != null) riderStatus]
            .join(' · ')
        : order.isPending
            ? t.ordRiderAfterAccept
            : order.isClosed
                ? null
                : t.ordRiderPending;
    return SellerCard(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 12),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: SellerColors.primarySoft,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Center(
              child: PhosphorIcon(PhosphorIconsFill.moped,
                  size: 18, color: SellerColors.primary),
            ),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(t.ordBrandDelivery(AppConfigController.siteTitle),
                    style: sText(size: 13.5, weight: FontWeight.w700)),
                if (subtitle != null)
                  Text(
                    subtitle,
                    style: sText(
                        size: 12,
                        weight: FontWeight.w500,
                        color: SellerColors.muted),
                  ),
              ],
            ),
          ),
          if (riderPhone != null && !order.isClosed)
            Tooltip(
              message: t.ordCallRider,
              child: SellerIconBtn(
                icon: PhosphorIconsFill.phone,
                soft: true,
                onTap: () => callPhone(riderPhone),
              ),
            ),
        ],
      ),
    );
  }

  Widget _sumRow(String label, String value,
      {Color? valueColor, bool first = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
      decoration: BoxDecoration(
        border:
            first ? null : Border(top: BorderSide(color: SellerColors.border)),
      ),
      child: Row(
        children: [
          Text(label,
              style: sText(
                  size: 13.5,
                  weight: FontWeight.w500,
                  color: SellerColors.muted)),
          const Spacer(),
          Text(
            value,
            style: sMono(
              size: 13.5,
              weight: FontWeight.w700,
              color: valueColor ?? SellerColors.ink,
            ),
          ),
        ],
      ),
    );
  }
}
