import '../network/api_client.dart';
import '../network/seller_api.dart';
import '../models/seller_notification.dart';

class NotificationsRepository {
  NotificationsRepository({ApiClient? apiClient})
      : _api = apiClient ?? SellerApi.client;

  final ApiClient _api;

  Future<({List<SellerNotification> items, int unreadCount, bool hasMore})>
      list({int page = 1}) async {
    final response = await _api
        .get('/api/seller/notifications', auth: true, query: {'page': '$page'});
    final data = response['data'];
    final meta = response['meta'] as Map<String, dynamic>? ?? {};
    final items = data is List
        ? data
            .map((e) => SellerNotification.fromJson(
                Map<String, dynamic>.from(e as Map)))
            .toList(growable: false)
        : const <SellerNotification>[];
    final current = (meta['current_page'] as num?)?.toInt() ?? page;
    final last = (meta['last_page'] as num?)?.toInt() ?? current;
    return (
      items: items,
      unreadCount: (meta['unread_count'] as num?)?.toInt() ?? 0,
      hasMore: current < last,
    );
  }

  Future<int> unreadCount() async {
    final response =
        await _api.get('/api/seller/notifications/unread-count', auth: true);
    final data = response['data'] as Map<String, dynamic>? ?? {};
    return (data['unread_count'] as num?)?.toInt() ?? 0;
  }

  Future<SellerNotification> markRead(String id) async {
    final response =
        await _api.post('/api/seller/notifications/$id/read', auth: true);
    return SellerNotification.fromJson(
        response['data'] as Map<String, dynamic>);
  }

  Future<void> markAllRead() async {
    await _api.post('/api/seller/notifications/read-all', auth: true);
  }
}
