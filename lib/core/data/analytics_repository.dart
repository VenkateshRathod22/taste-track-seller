import 'package:intl/intl.dart';

import '../models/seller_analytics.dart';
import '../network/api_client.dart';
import '../network/seller_api.dart';

class AnalyticsRepository {
  AnalyticsRepository({ApiClient? apiClient})
      : _api = apiClient ?? SellerApi.client;

  final ApiClient _api;

  static final _day = DateFormat('yyyy-MM-dd', 'en');

  /// [range] is `today`, `7d`, `30d` or `custom` (with [from]/[to]).
  Future<SellerAnalytics> load({
    required String range,
    DateTime? from,
    DateTime? to,
  }) async {
    final response = await _api.get(
      '/api/seller/analytics',
      auth: true,
      query: {
        'range': range,
        if (range == 'custom' && from != null) 'from': _day.format(from),
        if (range == 'custom' && to != null) 'to': _day.format(to),
      },
    );
    final data = response['data'];
    return SellerAnalytics.fromJson(
        data is Map ? Map<String, dynamic>.from(data) : const {});
  }
}
