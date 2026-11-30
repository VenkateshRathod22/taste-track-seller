import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/widgets/load_error.dart';
import '../../../core/models/seller_notification.dart';
import '../../../core/money/money.dart';
import '../../../core/theme/seller_colors.dart';
import '../../../core/widgets/seller_ui.dart';
import '../../../shell/ui_helpers.dart';
import '../controllers/notifications_controller.dart';

class NotificationsScreen extends GetView<NotificationsController> {
  const NotificationsScreen({super.key});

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
                    onTap: popPage,
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      t.notifTitle,
                      style: sText(
                          size: 18,
                          weight: FontWeight.w800,
                          letterSpacing: -0.02 * 18),
                    ),
                  ),
                  Obx(() {
                    if (controller.unreadCount.value == 0) {
                      return const SizedBox.shrink();
                    }
                    return TextButton(
                      onPressed: controller.isMarking.value
                          ? null
                          : controller.markAllRead,
                      child: Text(
                        t.notifMarkAllRead,
                        style: sText(
                          size: 12.5,
                          weight: FontWeight.w700,
                          color: SellerColors.primaryStrong,
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value && controller.items.isEmpty) {
                  return Center(
                      child: CircularProgressIndicator(
                          color: SellerColors.primary));
                }

                return MediaQuery.removePadding(
                  context: context,
                  removeTop: true,
                  child: RefreshIndicator(
                    color: SellerColors.primary,
                    onRefresh: controller.load,
                    child: controller.items.isEmpty
                        ? ListView(
                            padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                            children: [
                              if (controller.errorMessage.value.isNotEmpty) ...[
                                const SizedBox(height: 20),
                                LoadErrorPage(onRetry: controller.load),
                              ] else
                                _emptyState(t),
                            ],
                          )
                        : NotificationListener<ScrollNotification>(
                            onNotification: (n) {
                              if (n.metrics.extentAfter < 300) {
                                controller.loadMore();
                              }
                              return false;
                            },
                            child: ListView.builder(
                              padding: const EdgeInsets.fromLTRB(0, 8, 0, 24),
                              itemCount: controller.items.length +
                                  (controller.errorMessage.value.isNotEmpty
                                      ? 1
                                      : 0) +
                                  (controller.hasMore.value ? 1 : 0),
                              itemBuilder: (_, i) {
                                final errorRows =
                                    controller.errorMessage.value.isNotEmpty
                                        ? 1
                                        : 0;
                                if (i >= controller.items.length + errorRows) {
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 16),
                                    child: Center(
                                      child: SizedBox(
                                        width: 22,
                                        height: 22,
                                        child: CircularProgressIndicator(
                                            strokeWidth: 2.4,
                                            color: SellerColors.primary),
                                      ),
                                    ),
                                  );
                                }
                                if (controller.errorMessage.value.isNotEmpty &&
                                    i == 0) {
                                  return LoadErrorInline(
                                    margin:
                                        const EdgeInsets.fromLTRB(20, 0, 20, 8),
                                    onRetry: controller.load,
                                  );
                                }
                                final index =
                                    controller.errorMessage.value.isNotEmpty
                                        ? i - 1
                                        : i;
                                return _tile(t, controller.items[index]);
                              },
                            ),
                          ),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _emptyState(AppLocalizations t) {
    return SellerCard(
      margin: EdgeInsets.zero,
      padding: const EdgeInsets.fromLTRB(16, 28, 16, 24),
      child: Column(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: SellerColors.primarySoft,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Center(
              child: PhosphorIcon(
                PhosphorIconsRegular.bell,
                size: 26,
                color: SellerColors.primary,
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(t.notifEmptyTitle,
              style: sText(size: 15, weight: FontWeight.w800)),
          const SizedBox(height: 4),
          Text(
            t.notifEmptyBody,
            textAlign: TextAlign.center,
            style: sText(
                size: 12.5,
                weight: FontWeight.w500,
                color: SellerColors.muted,
                height: 1.4),
          ),
        ],
      ),
    );
  }

  Widget _tile(AppLocalizations t, SellerNotification notification) {
    final icon = notification.isNewOrder
        ? PhosphorIconsFill.shoppingBag
        : notification.isPayout
            ? PhosphorIconsFill.wallet
            : notification.isReview
                ? PhosphorIconsFill.star
                : notification.orderId != null
                    ? PhosphorIconsFill.receipt
                    : PhosphorIconsFill.bell;
    // The server stores new-order notifications in English; rebuild them from
    // their structured fields so they read in the seller's language.
    final number = notification.orderNumber;
    final amount = notification.amount;
    final isLocalizableOrder = notification.isNewOrder && number != null;
    final title =
        isLocalizableOrder ? t.notifNewOrderTitle : notification.title;
    final body = isLocalizableOrder
        ? (amount != null
            // In the order's currency when the server says which.
            ? t.notifNewOrderBody(
                number, Money.formatIn(amount, notification.currency))
            : t.notifNewOrderBodyNumber(number))
        : notification.body;

    return SellerCard(
      padding: const EdgeInsets.fromLTRB(14, 13, 14, 13),
      onTap: () => controller.open(notification),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: notification.isRead
                  ? SellerColors.field
                  : SellerColors.primarySoft,
              borderRadius: BorderRadius.circular(13),
            ),
            child: Center(
              child: PhosphorIcon(
                icon,
                size: 18,
                color: notification.isRead
                    ? SellerColors.muted
                    : SellerColors.primary,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: sText(
                          size: 14,
                          weight: notification.isRead
                              ? FontWeight.w600
                              : FontWeight.w800,
                        ),
                      ),
                    ),
                    if (!notification.isRead)
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: SellerColors.primary,
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 3),
                Text(
                  body,
                  style: sText(
                      size: 12.5,
                      weight: FontWeight.w500,
                      color: SellerColors.muted,
                      height: 1.35),
                ),
                const SizedBox(height: 6),
                Text(
                  notification.ago,
                  style: sText(
                      size: 11.5,
                      weight: FontWeight.w600,
                      color: SellerColors.muted),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
