import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/models/seller_order.dart';
import '../../dashboard/controllers/dashboard_controller.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/theme/seller_colors.dart';
import '../../../core/widgets/seller_ui.dart';
import '../controllers/order_detail_controller.dart';
import '../controllers/orders_controller.dart';
import 'order_widgets.dart';

/// The next-step buttons for an order (accept/reject, start preparing, mark
/// ready). Disabled while any action on the order is in flight.
class OrderActionsBar extends StatelessWidget {
  const OrderActionsBar({
    super.key,
    required this.order,
    this.small = false,
    this.onAccepted,
    this.onRejected,
    this.showCancel = false,
    this.onCancelled,
  });

  final SellerOrder order;
  final bool small;

  /// Called with the updated order (now accepted).
  final ValueChanged<SellerOrder>? onAccepted;
  final VoidCallback? onRejected;

  /// Order detail: offer "Cancel order" for an accepted order the shop can
  /// no longer fulfil.
  final bool showCancel;
  final ValueChanged<SellerOrder>? onCancelled;

  static bool hasActions(SellerOrder order) =>
      order.isPending ||
      order.isAccepted ||
      order.isPreparing ||
      order.isReadyForCollection;

  /// Whether the bar has anything to show ([showCancel] included).
  static bool hasAnyAction(SellerOrder order, {bool showCancel = false}) =>
      hasActions(order) ||
      (showCancel && !order.isPending && order.canSellerCancel);

  @override
  Widget build(BuildContext context) {
    final main = _mainActions(context);
    if (!showCancel || order.isPending || !order.canSellerCancel) return main;
    final controller = Get.find<OrdersController>();
    final t = context.l10n;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (hasActions(order)) main,
        Obx(() => TextButton.icon(
              key: const ValueKey('order-cancel-accepted'),
              onPressed: controller.isBusy(order.id)
                  ? null
                  : () => _cancel(context, controller),
              icon: PhosphorIcon(PhosphorIconsBold.prohibit,
                  size: 16, color: SellerColors.danger),
              label: Text(t.ordCancelOrder,
                  style: sText(
                      size: 13.5,
                      weight: FontWeight.w700,
                      color: SellerColors.danger)),
            )),
      ],
    );
  }

  Widget _mainActions(BuildContext context) {
    final controller = Get.find<OrdersController>();
    final t = context.l10n;
    return Obx(() {
      final busy = controller.isBusy(order.id);
      // docs/PRESCRIPTIONS.md: the prescription is checked before Accept.
      if (order.isPending && order.awaitsPrescriptionReview) {
        return OrderActionButton(
          label: t.rxVerifyCta,
          icon: PhosphorIconsBold.prescription,
          small: small,
          onPressed: () async {
            await Get.toNamed(AppRoutes.rxVerifyWithId('${order.id}'));
            controller.refreshAll();
            // Detail controllers are registered per order (tag = id).
            final tag = '${order.id}';
            if (Get.isRegistered<OrderDetailController>(tag: tag)) {
              Get.find<OrderDetailController>(tag: tag).load();
            }
          },
        );
      }
      if (order.isPending) {
        return Row(
          children: [
            Expanded(
              child: OrderActionButton(
                label: t.ordReject,
                ghost: true,
                small: small,
                onPressed: busy ? null : () => _reject(context, controller),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: OrderActionButton(
                label: t.ordAccept,
                icon: PhosphorIconsBold.check,
                small: small,
                busy: busy,
                onPressed: () => _accept(context, controller),
              ),
            ),
          ],
        );
      }
      if (order.isAccepted) {
        return Row(
          children: [
            Expanded(
              child: OrderActionButton(
                label: t.ordMarkReadyShort,
                icon: PhosphorIconsBold.package,
                ghost: true,
                small: small,
                onPressed: busy ? null : () => controller.markReady(order.id),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: OrderActionButton(
                label: t.ordMarkPreparing,
                icon: PhosphorIconsBold.cookingPot,
                small: small,
                busy: busy,
                onPressed: () => controller.markPreparing(order.id),
              ),
            ),
          ],
        );
      }
      // A pickup the customer has come for: hand it over.
      if (order.isReadyForCollection) {
        return OrderActionButton(
          key: const ValueKey('order-collected'),
          label: t.ordHandedOver,
          icon: PhosphorIconsBold.handshake,
          small: small,
          busy: busy,
          onPressed: () => controller.markCollected(order.id),
        );
      }
      if (order.isPreparing) {
        return OrderActionButton(
          label: t.ordMarkReady,
          icon: PhosphorIconsBold.package,
          small: small,
          busy: busy,
          onPressed: () => controller.markReady(order.id),
        );
      }
      return const SizedBox.shrink();
    });
  }

  /// The store's usual prep time, plus any busy-mode bump.
  int? _storePrepMinutes() {
    if (Get.isRegistered<DashboardController>()) {
      final minutes = Get.find<DashboardController>().effectivePrepMinutes;
      if (minutes != null) return minutes;
    }
    return order.prepTimeMinutes;
  }

  Future<void> _accept(
      BuildContext context, OrdersController controller) async {
    final minutes =
        await showAcceptSheet(context, storePrepMinutes: _storePrepMinutes());
    if (minutes == null) return;
    if (await controller.accept(order.id, etaMinutes: minutes)) {
      final updated = controller.lastUpdated.value;
      onAccepted
          ?.call(updated != null && updated.id == order.id ? updated : order);
    }
  }

  Future<void> _cancel(
      BuildContext context, OrdersController controller) async {
    final t = context.l10n;
    final reason =
        await showCancelAcceptedSheet(context, controller.cancelReasons(t));
    if (reason == null) return;
    if (await controller.cancelAccepted(order.id,
        code: reason.code, note: reason.note)) {
      final updated = controller.lastUpdated.value;
      onCancelled
          ?.call(updated != null && updated.id == order.id ? updated : order);
    }
  }

  Future<void> _reject(
      BuildContext context, OrdersController controller) async {
    final reason = await showRejectSheet(context);
    if (reason == null) return;
    if (await controller.reject(order.id,
        code: reason.code, note: reason.note)) {
      onRejected?.call();
    }
  }
}
