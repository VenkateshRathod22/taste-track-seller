import 'package:get/get.dart';

import '../alarm/order_alarm_service.dart';
import '../../features/dashboard/controllers/dashboard_controller.dart';
import '../../features/earnings/controllers/earnings_controller.dart';
import '../../features/earnings/controllers/ledger_controller.dart';
import '../../features/notifications/controllers/notifications_controller.dart';
import '../../features/orders/controllers/order_detail_controller.dart';
import '../../features/orders/controllers/orders_controller.dart';
import '../../features/products/controllers/product_edit_controller.dart';
import '../../features/products/controllers/products_controller.dart';
import '../../features/profile/controllers/profile_controller.dart';
import '../../features/profile/screens/payout_settings_screen.dart';
import '../../features/profile/screens/store_settings_screen.dart';
import '../../features/reviews/controllers/reviews_controller.dart';
import '../../features/snap/controllers/snap_to_list_controller.dart';
import '../../shell/main_shell_controller.dart';
import '../routes/app_routes.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(MainShellController(), permanent: true);
    Get.put(DashboardController(), permanent: true);
    Get.put(ProductsController(), permanent: true);
    Get.put(OrdersController(), permanent: true);
    Get.put(EarningsController(), permanent: true);
    Get.put(ProfileController(), permanent: true);
  }

  /// Drops every seller-scoped controller (the permanent tab controllers
  /// above plus any screen controller still registered) so the next seller
  /// on this device starts clean — call after leaving the main shell
  /// (sign-out, expired session, account gate).
  ///
  /// Runs once the route transition is over, so widgets still animating out
  /// never touch a disposed controller; skipped if the seller is already
  /// back in the shell by then.
  static void reset() {
    Future.delayed(const Duration(milliseconds: 800), () {
      if (Get.currentRoute == AppRoutes.main) return;
      deleteAll();
    });
  }

  static void deleteAll() {
    // The next seller on this device must not hear this one's orders.
    if (Get.isRegistered<OrderAlarmService>()) {
      Get.find<OrderAlarmService>().reset();
    }
    _drop<MainShellController>();
    _drop<DashboardController>();
    _drop<ProductsController>();
    _drop<OrdersController>();
    _drop<EarningsController>();
    _drop<ProfileController>();
    _drop<OrderDetailController>();
    _drop<LedgerController>();
    _drop<ProductEditController>();
    _drop<SnapToListController>();
    _drop<ReviewsController>();
    _drop<NotificationsController>();
    _drop<StoreSettingsController>();
    _drop<PayoutSettingsController>();
  }

  static void _drop<T>() {
    if (Get.isRegistered<T>()) Get.delete<T>(force: true);
  }
}
