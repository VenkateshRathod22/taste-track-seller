import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../features/account/after_sign_in.dart';
import '../core/i18n/l10n.dart';
import '../core/navigation/shell_presence.dart';
import '../core/notifications/notification_service.dart';
import '../core/theme/seller_colors.dart';
import '../core/widgets/seller_ui.dart';
import '../features/dashboard/screens/dashboard_screen.dart';
import '../features/earnings/screens/earnings_screen.dart';
import '../features/orders/controllers/orders_controller.dart';
import '../features/orders/screens/orders_screen.dart';
import '../features/products/screens/products_screen.dart';
import '../features/profile/screens/profile_screen.dart';
import 'main_shell_controller.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  MainShellController get controller => Get.find<MainShellController>();

  @override
  void initState() {
    super.initState();
    // The alarm card and push taps may now open over any page of the shell.
    ShellPresence.enter();
    // A notification tapped on a cold start (or while signed out) waits
    // until the shell is on screen.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (Get.isRegistered<NotificationService>()) {
        Get.find<NotificationService>().consumePendingNotification();
      }
      runAfterSignIn();
    });
  }

  @override
  void dispose() {
    ShellPresence.leave();
    super.dispose();
  }

  static List<(IconData, IconData, String)> _tabs(AppLocalizations t) => [
        (
          PhosphorIconsRegular.squaresFour,
          PhosphorIconsFill.squaresFour,
          t.navHome
        ),
        (
          PhosphorIconsRegular.package,
          PhosphorIconsFill.package,
          t.navProducts
        ),
        (PhosphorIconsRegular.receipt, PhosphorIconsFill.receipt, t.navOrders),
        (PhosphorIconsRegular.wallet, PhosphorIconsFill.wallet, t.navEarnings),
        (PhosphorIconsRegular.user, PhosphorIconsFill.user, t.navProfile),
      ];

  @override
  Widget build(BuildContext context) {
    final tabs = _tabs(context.l10n);
    return Scaffold(
      backgroundColor: SellerColors.page,
      body: Obx(
        () => IndexedStack(
          index: controller.currentIndex.value,
          children: const [
            DashboardScreen(),
            ProductsScreen(),
            OrdersScreen(),
            EarningsScreen(),
            ProfileScreen(),
          ],
        ),
      ),
      bottomNavigationBar: Obx(() {
        final index = controller.currentIndex.value;
        return Container(
          height: 66 + MediaQuery.paddingOf(context).bottom,
          decoration: BoxDecoration(
            color: SellerColors.surface,
            border: Border(top: BorderSide(color: SellerColors.border)),
          ),
          padding:
              EdgeInsets.only(bottom: MediaQuery.paddingOf(context).bottom),
          child: Row(
            children: List.generate(tabs.length, (i) {
              final tab = tabs[i];
              final active = i == index;
              return Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => controller.onTabTapped(i),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          PhosphorIcon(
                            active ? tab.$2 : tab.$1,
                            size: 22,
                            color: active
                                ? SellerColors.primary
                                : SellerColors.muted,
                          ),
                          if (i == MainShellController.ordersTab)
                            PositionedDirectional(
                              top: -4,
                              end: -10,
                              child: _newOrdersBadge(),
                            ),
                        ],
                      ),
                      const SizedBox(height: 3),
                      Text(
                        tab.$3,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: sText(
                          size: 10,
                          weight: active ? FontWeight.w700 : FontWeight.w600,
                          color: active
                              ? SellerColors.primary
                              : SellerColors.muted,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        );
      }),
    );
  }

  /// Count of orders waiting to be accepted, on the Orders tab icon.
  Widget _newOrdersBadge() {
    if (!Get.isRegistered<OrdersController>()) return const SizedBox.shrink();
    final orders = Get.find<OrdersController>();
    return Obx(() {
      final count = orders.counts.value.neu;
      if (count <= 0) return const SizedBox.shrink();
      return Container(
        constraints: const BoxConstraints(minWidth: 16),
        height: 16,
        padding: const EdgeInsets.symmetric(horizontal: 4),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: SellerColors.danger,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: SellerColors.surface, width: 1.5),
        ),
        child: Text(
          count > 99 ? '99+' : '$count',
          style: sText(
              size: 9, weight: FontWeight.w800, color: SellerColors.onPrimary),
        ),
      );
    });
  }
}
