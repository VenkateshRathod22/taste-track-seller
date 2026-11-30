import '../models/store_status.dart';
import '../network/api_client.dart';
import '../network/seller_api.dart';

/// The dashboard's "Busy" controls (SellerStoreController).
class StoreRepository {
  StoreRepository({ApiClient? apiClient})
      : _api = apiClient ?? SellerApi.client;

  final ApiClient _api;

  Future<StoreLiveStatus> status() async =>
      _parse(await _api.get('/api/seller/store/status', auth: true));

  /// Pause for [minutes] (5–1440), or until tomorrow's opening.
  Future<StoreLiveStatus> pause(
      {int? minutes, bool untilNextOpening = false}) async {
    final response = await _api.post(
      '/api/seller/store/pause',
      auth: true,
      body: {
        if (minutes != null) 'minutes': minutes,
        if (untilNextOpening) 'until': 'next_opening',
      },
    );
    return _parse(response);
  }

  Future<StoreLiveStatus> resume() async =>
      _parse(await _api.delete('/api/seller/store/pause', auth: true));

  /// +[extraMinutes] prep time for [durationMinutes].
  Future<StoreLiveStatus> busy(
      {int extraMinutes = 15, int durationMinutes = 60}) async {
    final response = await _api.post(
      '/api/seller/store/busy',
      auth: true,
      body: {
        'extra_minutes': extraMinutes,
        'duration_minutes': durationMinutes
      },
    );
    return _parse(response);
  }

  Future<StoreLiveStatus> clearBusy() async =>
      _parse(await _api.delete('/api/seller/store/busy', auth: true));

  StoreLiveStatus _parse(Map<String, dynamic> response) {
    final data = response['data'];
    return StoreLiveStatus.fromPayload(
        data is Map ? Map<String, dynamic>.from(data) : const {});
  }
}
