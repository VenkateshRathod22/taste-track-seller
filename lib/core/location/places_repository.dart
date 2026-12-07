import '../network/api_client.dart';
import '../network/seller_api.dart';
import 'place_models.dart';

class PlacesRepository {
  PlacesRepository({ApiClient? apiClient})
      : _api = apiClient ?? SellerApi.client;

  final ApiClient _api;

  Future<List<PlacePrediction>> autocomplete(
    String input, {
    double? lat,
    double? lng,
    String? country,
  }) async {
    if (input.trim().length < 2) return const [];

    final response = await _api.get(
      '/api/places/autocomplete',
      auth: true,
      query: {
        'input': input.trim(),
        if (lat != null) 'lat': lat.toString(),
        if (lng != null) 'lng': lng.toString(),
        if (country != null) 'country': country,
      },
    );

    final data = response['data'];
    if (data is! List) return const [];

    return data
        .map((item) =>
            PlacePrediction.fromJson(Map<String, dynamic>.from(item as Map)))
        .where((item) => item.placeId.isNotEmpty)
        .toList(growable: false);
  }

  Future<ResolvedPlace> placeDetails(String placeId) async {
    final response = await _api.get(
      '/api/places/${Uri.encodeComponent(placeId)}',
      auth: true,
    );
    return ResolvedPlace.fromJson(
        Map<String, dynamic>.from(response['data'] as Map));
  }

//* call api sent current location to address
  Future<ResolvedPlace> reverseGeocode({
    required double lat,
    required double lng,
  }) async {
    final response = await _api.get(
      '/api/geocode/reverse',
      auth: true,
      query: {
        'lat': lat.toString(),
        'lng': lng.toString(),
      },
    );

    final data = response['data'];

    if (data is! Map) {
      throw const FormatException(
        'Invalid reverse geocoding response',
      );
    }

    return ResolvedPlace.fromJson(
      Map<String, dynamic>.from(data),
    );
  }
}
