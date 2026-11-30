import '../network/api_client.dart';
import '../network/seller_api.dart';

/// A delivery zone a store pin falls in.
class ResolvedZone {
  const ResolvedZone({required this.id, required this.name});

  final int id;
  final String name;
}

/// `GET /api/zones/resolve` — which delivery zone a point is in.
class ZonesRepository {
  ZonesRepository({ApiClient? apiClient})
      : _api = apiClient ?? SellerApi.client;

  final ApiClient _api;

  /// Null when the point is outside every active zone.
  Future<ResolvedZone?> resolve(double lat, double lng) async {
    final response = await _api.get(
      '/api/zones/resolve',
      query: {'lat': '$lat', 'lng': '$lng'},
    );
    final data = response['data'];
    if (data is! Map || data['id'] is! num) return null;
    return ResolvedZone(
      id: (data['id'] as num).toInt(),
      name: '${data['name'] ?? ''}',
    );
  }
}
