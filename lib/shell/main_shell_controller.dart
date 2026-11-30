import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../core/alarm/order_alarm_service.dart';
import '../core/notifications/notification_service.dart';
import '../core/realtime/seller_realtime_service.dart';
import '../features/dashboard/controllers/dashboard_controller.dart';
import '../features/earnings/controllers/earnings_controller.dart';
import '../features/orders/controllers/orders_controller.dart';
import '../features/products/controllers/products_controller.dart';

class MainShellController extends GetxController with WidgetsBindingObserver {
  static const homeTab = 0;
  static const productsTab = 1;
  static const ordersTab = 2;
  static const earningsTab = 3;

  /// Order polling: the fallback when pushes are denied or dropped. Runs on
  /// every tab and under pushed pages while the app is in front, so a new
  /// order is never missed (it rings the alarm).
  static const _pollEvery = Duration(seconds: 20);

  /// While the realtime feed is up, new orders arrive over it at once; the
  /// poll only backs it up.
  static const _livePollEvery = Duration(seconds: 60);

  SellerRealtimeService? get _realtime =>
      Get.isRegistered<SellerRealtimeService>()
          ? Get.find<SellerRealtimeService>()
          : null;
  Worker? _liveWorker;
  Duration? _pollInterval;

  final currentIndex = 0.obs;

  Timer? _poll;
  bool _foreground = true;

  @override
  void onInit() {
    super.onInit();
    final realtime = _realtime;
    if (realtime != null) {
      unawaited(realtime.start());
      _liveWorker = ever<bool>(realtime.isLive, (_) => _syncPolling());
    }
    WidgetsBinding.instance.addObserver(this);
    _syncPolling();
  }

  @override
  void onReady() {
    super.onReady();
    // Registered after this controller (MainBinding order).
    if (Get.isRegistered<DashboardController>()) {
      // Store open/closed drives "keep screen awake".
      ever(Get.find<DashboardController>().storeTick, (_) => _syncKeepAwake());
    }
    _syncKeepAwake();
    if (Get.isRegistered<SellerRealtimeBus>()) {
      // Pushes about products / money (admin lock, payout paid…): reload
      // the tab if it's showing, else on its next visit.
      final bus = Get.find<SellerRealtimeBus>();
      ever(bus.productsTick, (_) {
        if (!Get.isRegistered<ProductsController>()) return;
        final products = Get.find<ProductsController>();
        currentIndex.value == productsTab
            ? products.loadData()
            : products.markStale();
      });
      ever(bus.earningsTick, (_) {
        if (!Get.isRegistered<EarningsController>()) return;
        final earnings = Get.find<EarningsController>();
        currentIndex.value == earningsTab
            ? earnings.loadData()
            : earnings.markStale();
      });
    }
  }

  @override
  void onClose() {
    WidgetsBinding.instance.removeObserver(this);
    _poll?.cancel();
    _liveWorker?.dispose();
    super.onClose();
  }

  void onTabTapped(int index) {
    if (index == currentIndex.value) return;
    currentIndex.value = index;
    // Catch up immediately rather than waiting for the next poll.
    if (index == ordersTab || index == homeTab) _tick();
    // Balances and stock move with orders; reload when the tab is shown.
    if (index == earningsTab && Get.isRegistered<EarningsController>()) {
      Get.find<EarningsController>().refreshIfStale();
    }
    if (index == productsTab && Get.isRegistered<ProductsController>()) {
      Get.find<ProductsController>().refreshIfStale();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        _foreground = true;
        _refreshOnResume();
        _syncPolling();
      case AppLifecycleState.paused:
      case AppLifecycleState.hidden:
      case AppLifecycleState.detached:
        _foreground = false;
        _syncPolling();
        _syncKeepAwake();
      case AppLifecycleState.inactive:
        break;
    }
  }

  /// Orders, counts and the dashboard can all be stale after time in the
  /// background (pushes may be denied or dropped).
  void _refreshOnResume() {
    if (Get.isRegistered<OrdersController>()) {
      Get.find<OrdersController>().refreshAll();
    }
    if (Get.isRegistered<DashboardController>()) {
      Get.find<DashboardController>().loadData();
    }
    if (Get.isRegistered<EarningsController>()) {
      final earnings = Get.find<EarningsController>();
      currentIndex.value == earningsTab
          ? earnings.loadData()
          : earnings.markStale();
    }
    if (Get.isRegistered<ProductsController>()) {
      final products = Get.find<ProductsController>();
      currentIndex.value == productsTab
          ? products.loadData()
          : products.markStale();
    }
    _syncKeepAwake();
  }

  /// Polls order counts while the app is in the foreground, whatever tab or
  /// page is showing; stops in the background.
  void _syncPolling() {
    if (!_foreground) {
      _poll?.cancel();
      _poll = null;
      return;
    }
    final interval =
        (_realtime?.isLive.value ?? false) ? _livePollEvery : _pollEvery;
    if (_poll != null && _pollInterval == interval) return;
    _poll?.cancel();
    _pollInterval = interval;
    _poll = Timer.periodic(interval, (_) => _tick());
  }

  Future<void> _tick() async {
    if (!_foreground) return;
    if (!Get.isRegistered<OrdersController>()) return;
    final changed = await Get.find<OrdersController>().pollAll();
    if (changed) {
      if (Get.isRegistered<DashboardController>()) {
        Get.find<DashboardController>().loadData();
      }
      // Orders move money and stock: refresh those tabs next time.
      if (Get.isRegistered<EarningsController>()) {
        Get.find<EarningsController>().markStale();
      }
      if (Get.isRegistered<ProductsController>()) {
        Get.find<ProductsController>().markStale();
      }
    }
    _syncKeepAwake();
  }

  /// "Keep screen awake while the store is open" (alarm settings).
  void _syncKeepAwake() {
    if (!Get.isRegistered<OrderAlarmService>()) return;
    final open = Get.isRegistered<DashboardController>() &&
        Get.find<DashboardController>().canOrderNow;
    Get.find<OrderAlarmService>()
        .syncKeepAwake(foreground: _foreground, storeOpen: open);
  }
}
