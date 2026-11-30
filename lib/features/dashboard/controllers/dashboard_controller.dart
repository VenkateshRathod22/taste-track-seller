import 'package:get/get.dart';

import '../../../core/data/notifications_repository.dart';
import '../../../core/data/orders_repository.dart';
import '../../../core/data/store_repository.dart';
import '../../../core/models/seller_dashboard.dart';
import '../../../core/models/seller_order.dart';
import '../../../core/models/store_hours.dart';
import '../../../core/models/store_status.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/notifications/notification_service.dart';
import '../../profile/controllers/profile_controller.dart';

class DashboardController extends GetxController {
  DashboardController({
    OrdersRepository? repository,
    NotificationsRepository? notifications,
    StoreRepository? store,
  })  : _repo = repository ?? OrdersRepository(),
        _notifications = notifications ?? NotificationsRepository(),
        _store = store ?? StoreRepository();

  final OrdersRepository _repo;
  final NotificationsRepository _notifications;
  final StoreRepository _store;

  /// Pause switch, timed pause and busy mode, refreshed with the dashboard
  /// and after each Busy action.
  StoreLiveStatus storeStatus = const StoreLiveStatus();

  /// A Busy action is in flight.
  bool isUpdatingStore = false;

  /// Bumped whenever [storeStatus] changes (keep-awake follows it).
  final storeTick = 0.obs;

  bool isLoading = false;

  /// True once a dashboard payload has arrived, so zeros are never shown as
  /// real figures before (or instead of) the first successful load.
  bool hasLoaded = false;
  String errorMessage = '';
  String? storeName;
  String storeInitial = '';

  /// Today's seller earnings (after commission), compact and localized.
  String revenueToday = '';
  int ordersToday = 0;
  int activeListings = 0;
  int pendingCount = 0;
  int unreadNotifications = 0;
  int? _prepTimeMinutes;
  bool? _verified;
  bool? _acceptingOrders;

  /// Opening hours and the live open/closed state, refreshed with the
  /// dashboard.
  StoreHours hours = const StoreHours();
  final recentOrders = <SellerOrder>[].obs;
  final lowStock = <LowStockProduct>[].obs;

  bool _reloadQueued = false;

  /// The store's usual prep time (dashboard payload, else the profile), used
  /// to pre-select the accept sheet.
  int? get prepTimeMinutes {
    if (_prepTimeMinutes != null) return _prepTimeMinutes;
    if (Get.isRegistered<ProfileController>()) {
      return Get.find<ProfileController>().onboarding?.prepTimeMinutes;
    }
    return null;
  }

  /// What the accept sheet pre-selects: the usual prep time plus any busy
  /// bump, else the plain prep time.
  int? get effectivePrepMinutes =>
      storeStatus.isBusy ? storeStatus.effectivePrepMinutes : prepTimeMinutes;

  /// Taking orders right now (switch on, not on a timed pause, open).
  bool get canOrderNow => storeStatus.canOrderAt(DateTime.now());

  /// Runs a Busy action (pause, resume, +prep) and repaints from its answer.
  /// Returns an error message, or null on success.
  Future<String?> updateStore(
      Future<StoreLiveStatus> Function(StoreRepository repo) action) async {
    if (isUpdatingStore) return null;
    isUpdatingStore = true;
    update();
    try {
      final status = await action(_store);
      storeStatus = status;
      hours = status.hours;
      _acceptingOrders = status.isAcceptingOrders ?? _acceptingOrders;
      storeTick.value++;
      return null;
    } catch (e) {
      return friendlyError(e);
    } finally {
      isUpdatingStore = false;
      update();
    }
  }

  /// Shows the verified tick only when the seller really is verified: from
  /// the dashboard payload, else from the loaded profile.
  bool get isVerified {
    final verified = _verified;
    if (verified != null) return verified;
    if (Get.isRegistered<ProfileController>()) {
      return Get.find<ProfileController>().isVerified;
    }
    return false;
  }

  /// The pause switch: from the dashboard payload, else the loaded profile.
  bool? get isAcceptingOrders {
    if (_acceptingOrders != null) return _acceptingOrders;
    if (Get.isRegistered<ProfileController>()) {
      return Get.find<ProfileController>().onboarding?.isAcceptingOrders;
    }
    return null;
  }

  @override
  void onInit() {
    super.onInit();
    loadData();
    if (Get.isRegistered<SellerRealtimeBus>()) {
      final bus = Get.find<SellerRealtimeBus>();
      ever(bus.newOrderTick, (_) => loadData());
      ever(bus.orderUpdateTick, (_) => loadData());
      ever(bus.localOrderChangeTick, (_) => loadData());
    }
  }

  Future<void> loadData() async {
    if (isLoading) {
      // Coalesce bursts (push + local action) into one follow-up load.
      _reloadQueued = true;
      return;
    }
    isLoading = true;
    errorMessage = '';
    update();
    try {
      final data = await _repo.dashboard();
      storeName = data.storeName;
      storeInitial = data.storeInitial;
      revenueToday = data.revenueTodayLabel;
      ordersToday = data.ordersToday;
      activeListings = data.activeListings;
      pendingCount = data.pendingCount;
      _prepTimeMinutes = data.prepTimeMinutes ?? _prepTimeMinutes;
      _verified = data.isVerified;
      _acceptingOrders = data.isAcceptingOrders;
      hours = data.hours;
      storeStatus = data.storeStatus;
      storeTick.value++;
      recentOrders.assignAll(
        data.recentOrdersRaw.map(SellerOrder.fromJson).toList(growable: false),
      );
      lowStock.assignAll(data.lowStock);
      hasLoaded = true;
      try {
        unreadNotifications = await _notifications.unreadCount();
      } catch (_) {}
    } catch (e) {
      errorMessage = friendlyError(e);
    } finally {
      isLoading = false;
      update();
    }
    if (_reloadQueued) {
      _reloadQueued = false;
      await loadData();
    }
  }
}
