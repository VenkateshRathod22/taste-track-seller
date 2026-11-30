import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../../core/alarm/order_alarm_service.dart';
import '../../../core/data/orders_repository.dart';
import '../../../core/models/seller_order.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/notifications/notification_service.dart';
import 'orders_controller.dart';

/// State for one order's detail page, registered per order id (tag).
class OrderDetailController extends GetxController with WidgetsBindingObserver {
  OrderDetailController(this.routeId, {OrdersRepository? repository})
      : _repo = repository ?? OrdersRepository();

  final String routeId;
  final OrdersRepository _repo;

  final order = Rxn<SellerOrder>();
  final isLoading = false.obs;
  final notFound = false.obs;
  final errorMessage = ''.obs;

  int? get orderId => int.tryParse(routeId);

  /// Rider progress and customer cancellations have no push of their own
  /// yet, so an open order refreshes itself — only while the app is in
  /// front (Android keeps the process alive in the background).
  static const refreshEvery = Duration(seconds: 20);
  Timer? _refresh;
  bool _foreground = true;

  @override
  void onInit() {
    super.onInit();
    final id = orderId;
    if (id == null) {
      notFound.value = true;
      return;
    }
    if (Get.isRegistered<OrdersController>()) {
      final orders = Get.find<OrdersController>();
      // Paint instantly from the list, then confirm with the server.
      order.value = orders.cached(id);
      ever<SellerOrder?>(orders.lastUpdated, (updated) {
        if (updated != null && updated.id == id) order.value = updated;
      });
    }
    if (Get.isRegistered<SellerRealtimeBus>()) {
      ever(Get.find<SellerRealtimeBus>().orderUpdateTick, (_) => load());
    }
    // Opening the order counts as seeing it: its alarm stops, and the alarm
    // card steps aside while the seller deals with it.
    if (Get.isRegistered<OrderAlarmService>()) {
      Get.find<OrderAlarmService>().viewOrder(id);
    }
    load();
    WidgetsBinding.instance.addObserver(this);
    _startRefresh();
  }

  @override
  void onClose() {
    WidgetsBinding.instance.removeObserver(this);
    _refresh?.cancel();
    final id = orderId;
    if (id != null && Get.isRegistered<OrderAlarmService>()) {
      Get.find<OrderAlarmService>().leaveOrder(id);
    }
    super.onClose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        if (_foreground) return;
        _foreground = true;
        if (!notFound.value) load();
        _startRefresh();
      case AppLifecycleState.paused:
      case AppLifecycleState.hidden:
      case AppLifecycleState.detached:
        _foreground = false;
        _refresh?.cancel();
        _refresh = null;
      case AppLifecycleState.inactive:
        break;
    }
  }

  void _startRefresh() {
    _refresh?.cancel();
    _refresh = Timer.periodic(refreshEvery, (_) {
      if (!_foreground) return;
      // Nothing more will change once it's closed (or gone).
      final current = order.value;
      if (notFound.value || (current != null && current.isClosed)) return;
      load();
    });
  }

  /// Whether the 20 s refresh is running (tests).
  @visibleForTesting
  bool get isPolling => _refresh?.isActive ?? false;

  Future<void> load() async {
    final id = orderId;
    if (id == null || isLoading.value) return;
    isLoading.value = true;
    errorMessage.value = '';
    try {
      order.value = await _repo.show(id);
      notFound.value = false;
    } on ApiException catch (e) {
      if (e.statusCode == 404) {
        notFound.value = true;
      } else {
        errorMessage.value = friendlyError(e);
      }
    } catch (e) {
      errorMessage.value = friendlyError(e);
    } finally {
      isLoading.value = false;
    }
  }
}
