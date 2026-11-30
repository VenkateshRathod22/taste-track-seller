import 'package:get/get.dart';
import 'package:rapidmart_ui/rapidmart_ui.dart';

import '../../../core/alarm/order_alarm_service.dart';
import '../../../core/data/orders_repository.dart';
import '../../../core/i18n/l10n.dart';
import '../../../core/models/seller_order.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/notifications/notification_service.dart';
import '../widgets/order_widgets.dart';

/// One order tab's server-paged list.
class OrderTabState {
  final orders = <SellerOrder>[].obs;
  final isLoading = false.obs;
  final isLoadingMore = false.obs;
  final error = ''.obs;
  final loadMoreFailed = false.obs;

  int page = 0;
  int lastPage = 1;
  bool loaded = false;

  /// Set when something changed elsewhere; the tab reloads next time it's
  /// shown.
  bool stale = false;

  /// Bumped per reload so a slow, older response can't overwrite a newer one.
  int generation = 0;

  bool get hasMore => page < lastPage;
}

class OrdersController extends GetxController {
  OrdersController({OrdersRepository? repository})
      : _repo = repository ?? OrdersRepository();

  final OrdersRepository _repo;

  final filter = SellerOrderStatus.neu.obs;
  final tabs = {
    for (final status in SellerOrderStatus.values) status: OrderTabState(),
  };
  final counts = const SellerOrderCounts().obs;

  /// Orders with an action in flight; their buttons are disabled.
  final busyIds = <int>{}.obs;

  /// The latest server copy of an order touched from this controller, so an
  /// open detail page can follow along.
  final lastUpdated = Rxn<SellerOrder>();

  OrderTabState get current => tabs[filter.value]!;

  @override
  void onInit() {
    super.onInit();
    loadTab(filter.value);
    refreshCounts();
    if (Get.isRegistered<SellerRealtimeBus>()) {
      final bus = Get.find<SellerRealtimeBus>();
      ever(bus.newOrderTick, (_) => refreshAll());
      ever(bus.orderUpdateTick, (_) => refreshAll());
    }
    if (Get.isRegistered<OrderAlarmService>()) {
      // A pushed order the alarm card can't describe yet: load the New tab.
      Get.find<OrderAlarmService>().detailsLoader =
          () => loadTab(SellerOrderStatus.neu);
    }
  }

  @override
  void onClose() {
    if (Get.isRegistered<OrderAlarmService>()) {
      Get.find<OrderAlarmService>().detailsLoader = null;
    }
    super.onClose();
  }

  int countFor(SellerOrderStatus status) => counts.value.forStatus(status);

  bool isBusy(int id) => busyIds.contains(id);

  void selectFilter(SellerOrderStatus status) {
    filter.value = status;
    final tab = tabs[status]!;
    if (!tab.loaded || tab.stale) loadTab(status);
  }

  /// Reloads the first page of [status].
  Future<void> loadTab(SellerOrderStatus status) async {
    final tab = tabs[status]!;
    final gen = ++tab.generation;
    tab.isLoading.value = true;
    tab.error.value = '';
    tab.loadMoreFailed.value = false;
    try {
      final page = await _repo.list(group: status.groupKey);
      if (gen != tab.generation) return;
      tab.orders.assignAll(page.orders);
      tab.page = page.page;
      tab.lastPage = page.lastPage;
      tab.loaded = true;
      tab.stale = false;
      if (status == SellerOrderStatus.neu) _syncAlarm(tab);
    } catch (e) {
      if (gen != tab.generation) return;
      tab.error.value = friendlyError(e);
    } finally {
      if (gen == tab.generation) tab.isLoading.value = false;
    }
  }

  /// Appends the next page of the visible tab (infinite scroll).
  Future<void> loadMore() async {
    final status = filter.value;
    final tab = tabs[status]!;
    if (!tab.loaded ||
        !tab.hasMore ||
        tab.isLoading.value ||
        tab.isLoadingMore.value) {
      return;
    }
    final gen = tab.generation;
    tab.isLoadingMore.value = true;
    tab.loadMoreFailed.value = false;
    try {
      final page = await _repo.list(group: status.groupKey, page: tab.page + 1);
      if (gen != tab.generation) return;
      final seen = tab.orders.map((o) => o.id).toSet();
      tab.orders.addAll(page.orders.where((o) => !seen.contains(o.id)));
      tab.page = page.page;
      tab.lastPage = page.lastPage;
    } catch (_) {
      if (gen == tab.generation) tab.loadMoreFailed.value = true;
    } finally {
      tab.isLoadingMore.value = false;
    }
  }

  /// Pull-to-refresh / push / resume / realtime: reload the visible tab, the
  /// New tab (it feeds the alarm, whatever tab is showing) and the badge
  /// counts, and mark the other tabs for reload when next opened.
  Future<void> refreshAll() async {
    for (final entry in tabs.entries) {
      if (entry.key != filter.value && entry.key != SellerOrderStatus.neu) {
        entry.value.stale = true;
      }
    }
    await Future.wait([
      loadTab(filter.value),
      if (filter.value != SellerOrderStatus.neu) loadTab(SellerOrderStatus.neu),
      refreshCounts(),
    ]);
  }

  Future<void> refreshCounts() async {
    try {
      counts.value = await _repo.counts();
    } catch (_) {}
  }

  /// The New tab feeds the new-order alarm: orders waiting there ring until
  /// handled; ones that left it stop.
  void _syncAlarm(OrderTabState tab) {
    if (!Get.isRegistered<OrderAlarmService>()) return;
    final pending = tab.orders.where((o) => o.isPending).toList();
    Get.find<OrderAlarmService>().syncPending(
      pending.map((o) => o.id),
      complete: !tab.hasMore,
      orders: pending,
    );
  }

  /// Polling fallback for every screen of the shell: refreshes the counts
  /// and, when they moved, the visible tab and the New tab (which rings the
  /// alarm for orders that arrived without a push). Returns whether
  /// anything changed.
  Future<bool> pollAll() async {
    try {
      final next = await _repo.counts();
      final previous = counts.value;
      if (next == previous) return false;
      counts.value = next;
      for (final entry in tabs.entries) {
        if (entry.key != filter.value) entry.value.stale = true;
      }
      await Future.wait([
        loadTab(filter.value),
        if (filter.value != SellerOrderStatus.neu &&
            (next.neu > 0 || previous.neu > 0))
          loadTab(SellerOrderStatus.neu),
      ]);
      return true;
    } catch (_) {
      return false;
    }
  }

  // ---------------------------------------------------------------------------
  // Actions

  Future<bool> accept(int id, {int? etaMinutes}) =>
      _run(id, () => _repo.accept(id, etaMinutes: etaMinutes));

  /// [code] is a reject reason code (`out_of_stock`, `too_busy`, …); the
  /// server renders it in the customer's language.
  Future<bool> reject(int id, {String? code, String? note}) =>
      _run(id, () => _repo.reject(id, code: code, note: note));

  /// Cancels an order the shop already accepted (an item ran out, the
  /// kitchen broke down…). [code] is one of the server's cancel reason
  /// codes; the customer is refunded and told why in their language.
  Future<bool> cancelAccepted(int id, {required String code, String? note}) =>
      _run(id, () => _repo.cancel(id, code: code, note: note));

  /// Reasons for cancelling an accepted order (the server's reject codes).
  List<CancelReasonOption> cancelReasons(AppLocalizations t) =>
      defaultCancelReasons(t);

  Future<bool> markPreparing(int id) => _run(id, () => _repo.preparing(id));

  Future<bool> markReady(int id) => _run(id, () => _repo.ready(id));

  Future<bool> markCollected(int id) => _run(id, () => _repo.collected(id));

  /// Runs one order action at a time per order, files the result under the
  /// right tab, and tells the seller (and resyncs the order) when it fails.
  Future<bool> _run(int id, Future<SellerOrder> Function() action) async {
    if (busyIds.contains(id)) return false;
    busyIds.add(id);
    try {
      final order = await action();
      _place(order);
      lastUpdated.value = order;
      if (!order.isPending && Get.isRegistered<OrderAlarmService>()) {
        Get.find<OrderAlarmService>().acknowledge(order.id);
      }
      _notifyChanged();
      await refreshCounts();
      return true;
    } catch (e) {
      RapidToast.error(friendlyError(e), title: l10n.ordActionFailed);
      // The order probably moved on (cancelled by the customer, already
      // accepted on another device…): show its real state.
      if (e is ApiException &&
          (e.statusCode == 409 || e.statusCode == 422 || e.statusCode == 404)) {
        await _resync(id, removeIfMissing: e.statusCode == 404);
      }
      return false;
    } finally {
      busyIds.remove(id);
    }
  }

  Future<void> _resync(int id, {bool removeIfMissing = false}) async {
    try {
      final order = await _repo.show(id);
      _place(order);
      lastUpdated.value = order;
    } on ApiException catch (e) {
      if (removeIfMissing || e.statusCode == 404) _remove(id);
    } catch (_) {}
    await refreshCounts();
  }

  void _notifyChanged() {
    if (Get.isRegistered<SellerRealtimeBus>()) {
      Get.find<SellerRealtimeBus>().notifyLocalOrderChange();
    }
  }

  void _remove(int id) {
    for (final tab in tabs.values) {
      tab.orders.removeWhere((o) => o.id == id);
    }
  }

  /// Moves [order] to the tab its status belongs to (newest first). Tabs that
  /// haven't loaded yet pick it up when opened.
  void _place(SellerOrder order) {
    for (final entry in tabs.entries) {
      final list = entry.value.orders;
      final index = list.indexWhere((o) => o.id == order.id);
      if (entry.key == order.status) {
        if (index >= 0) {
          list[index] = order;
        } else if (entry.value.loaded) {
          final at = list.indexWhere((o) => o.id < order.id);
          if (at >= 0) {
            list.insert(at, order);
          } else if (!entry.value.hasMore) {
            list.add(order);
          }
        }
      } else if (index >= 0) {
        list.removeAt(index);
      }
    }
  }

  /// An order already in memory, for an instant first paint of its detail.
  SellerOrder? cached(int id) {
    for (final tab in tabs.values) {
      for (final order in tab.orders) {
        if (order.id == id) return order;
      }
    }
    return null;
  }
}
