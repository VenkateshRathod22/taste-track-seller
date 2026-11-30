import '../network/seller_api.dart';
import '../models/seller_review.dart';
import '../network/api_client.dart';

class ReviewsRepository {
  ReviewsRepository({ApiClient? apiClient})
      : _api = apiClient ?? SellerApi.client;

  final ApiClient _api;

  static const pageSize = 20;

  Future<({List<SellerReview> reviews, ReviewsMeta meta})> list({
    int? rating,
    bool withPhotos = false,
    int page = 1,
  }) async {
    final response = await _api.get(
      '/api/seller/reviews',
      auth: true,
      query: {
        if (rating != null) 'rating': '$rating',
        if (withPhotos) 'with_photos': '1',
        'page': '$page',
        'per_page': '$pageSize',
      },
    );
    final data = response['data'];
    final meta = ReviewsMeta.fromJson(
      Map<String, dynamic>.from(response['meta'] as Map? ?? {}),
    );
    final reviews = data is List
        ? data
            .whereType<Map>()
            .map((e) => SellerReview.fromJson(Map<String, dynamic>.from(e)))
            .toList(growable: false)
        : const <SellerReview>[];
    return (reviews: reviews, meta: meta);
  }

  /// Flags a review of this shop for the platform's moderators
  /// (reasons: spam, offensive, fake, irrelevant, personal_info, other).
  Future<SellerReview> report(
      {required int id, required String reason, String? note}) async {
    final response = await _api.post(
      '/api/seller/reviews/$id/report',
      auth: true,
      body: {
        'reason': reason,
        if (note != null && note.trim().isNotEmpty) 'note': note.trim(),
      },
    );
    return SellerReview.fromJson(
        Map<String, dynamic>.from(response['data'] as Map? ?? const {}));
  }

  Future<SellerReview> reply({required int id, required String reply}) async {
    final response = await _api.post(
      '/api/seller/reviews/$id/reply',
      auth: true,
      body: {'reply': reply},
    );
    return SellerReview.fromJson(
        Map<String, dynamic>.from(response['data'] as Map? ?? const {}));
  }
}
