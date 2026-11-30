import 'dart:io';

import '../../../core/network/api_client.dart';
import '../../../core/network/seller_api.dart';
import '../models/support_ticket.dart';

/// `/api/support/*` for sellers (Profile → Help & support): categories,
/// tickets, replies, close / reopen. Photos go through the private upload
/// (`support-attachments`).
class SupportRepository {
  SupportRepository({ApiClient? apiClient})
      : _api = apiClient ?? SellerApi.client;

  final ApiClient _api;

  SupportTicket _ticket(Map<String, dynamic> response) =>
      SupportTicket.fromJson(
          Map<String, dynamic>.from(response['data'] as Map));

  Future<List<SupportCategory>> categories() async =>
      ((await _api.get('/api/support/categories', auth: true))['data']
                  as List? ??
              const [])
          .whereType<Map>()
          .map((c) => SupportCategory.fromJson(Map<String, dynamic>.from(c)))
          .toList(growable: false);

  Future<SupportTicketPage> tickets({int page = 1}) async =>
      SupportTicketPage.fromJson(
          await _api.get('/api/support/tickets',
              auth: true, query: {'page': '$page'}),
          page: page);

  /// Tickets with a support reply the seller hasn't read.
  Future<int> unreadCount() async {
    final response =
        await _api.get('/api/support/tickets/unread-count', auth: true);
    final data = response['data'];
    return data is Map ? (data['count'] as num?)?.toInt() ?? 0 : 0;
  }

  Future<SupportTicket> ticket(int id) async =>
      _ticket(await _api.get('/api/support/tickets/$id', auth: true));

  Future<SupportTicket> open({
    required String category,
    required String message,
    int? orderId,
    List<String> attachments = const [],
  }) async =>
      _ticket(await _api.post('/api/support/tickets', auth: true, body: {
        'category': category,
        'message': message,
        if (orderId != null) 'order_id': orderId,
        if (attachments.isNotEmpty) 'attachments': attachments,
      }));

  Future<SupportTicket> reply(int id, String body) async =>
      _ticket(await _api.post('/api/support/tickets/$id/messages',
          auth: true, body: {'body': body}));

  Future<SupportTicket> close(int id) async =>
      _ticket(await _api.post('/api/support/tickets/$id/close', auth: true));

  Future<SupportTicket> reopen(int id) async =>
      _ticket(await _api.post('/api/support/tickets/$id/reopen', auth: true));

  /// Uploads a photo privately; the returned (signed) URL is accepted back.
  Future<String> uploadPhoto(File file) async {
    final response = await _api.uploadFile('/api/uploads',
        file: file, folder: 'support-attachments', auth: true);
    final data = Map<String, dynamic>.from(response['data'] as Map);
    return (data['path'] ?? data['url']) as String;
  }
}
