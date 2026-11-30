import 'package:get/get.dart';

import '../../../core/data/notifications_repository.dart';
import '../../../core/models/seller_notification.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/notifications/seller_notification_target.dart';

class NotificationsController extends GetxController {
  NotificationsController({NotificationsRepository? repository})
      : _repo = repository ?? NotificationsRepository();

  final NotificationsRepository _repo;

  final items = <SellerNotification>[].obs;
  final unreadCount = 0.obs;
  final isLoading = false.obs;
  final isMarking = false.obs;
  final errorMessage = ''.obs;

  /// Older pages (the server pages the inbox, 30 a page).
  final hasMore = false.obs;
  final isLoadingMore = false.obs;
  int _page = 1;

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load() async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      final result = await _repo.list();
      items.assignAll(result.items);
      unreadCount.value = result.unreadCount;
      _page = 1;
      hasMore.value = result.hasMore;
    } catch (e) {
      errorMessage.value = friendlyError(e);
    } finally {
      isLoading.value = false;
    }
  }

  /// Infinite scroll: appends the next page.
  Future<void> loadMore() async {
    if (!hasMore.value || isLoading.value || isLoadingMore.value) return;
    isLoadingMore.value = true;
    try {
      final result = await _repo.list(page: _page + 1);
      final seen = items.map((n) => n.id).toSet();
      items.addAll(result.items.where((n) => !seen.contains(n.id)));
      _page++;
      hasMore.value = result.hasMore;
    } catch (_) {
      // Leave hasMore set: the next scroll retries.
    } finally {
      isLoadingMore.value = false;
    }
  }

  Future<void> markAllRead() async {
    if (unreadCount.value == 0 || isMarking.value) return;
    isMarking.value = true;
    try {
      await _repo.markAllRead();
      items.assignAll(items.map((n) => n.asRead()).toList());
      unreadCount.value = 0;
    } catch (e) {
      errorMessage.value = friendlyError(e);
    } finally {
      isMarking.value = false;
    }
  }

  Future<void> open(SellerNotification notification) async {
    if (!notification.isRead) {
      // Mark read optimistically; navigation shouldn't wait on it.
      final index = items.indexWhere((n) => n.id == notification.id);
      if (index >= 0) {
        items[index] = items[index].asRead();
        unreadCount.value = (unreadCount.value - 1).clamp(0, 9999);
      }
      _repo.markRead(notification.id).ignore();
    }

    SellerNotificationRouter(const AppSellerNotificationNavigator())
        .route(notification.toTarget());
  }
}
