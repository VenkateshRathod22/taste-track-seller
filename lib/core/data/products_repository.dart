import '../network/seller_api.dart';
import '../models/listing_draft.dart';
import '../models/seller_onboarding.dart';
import '../models/seller_product.dart';
import '../network/api_client.dart';

/// One page of the seller's products plus the paginator's totals.
class SellerProductPage {
  const SellerProductPage({
    required this.items,
    required this.page,
    required this.lastPage,
    required this.total,
  });

  final List<SellerProduct> items;
  final int page;
  final int lastPage;
  final int total;

  bool get hasMore => page < lastPage;
}

class ProductsRepository {
  ProductsRepository({ApiClient? apiClient})
      : _api = apiClient ?? SellerApi.client;

  final ApiClient _api;

  /// Server-filtered, paginated list. [status] may be a comma-separated set;
  /// [inStock] false means "stock is zero", whatever the status.
  Future<SellerProductPage> list({
    String? status,
    bool? inStock,
    String? search,
    int page = 1,
    int perPage = 30,
  }) async {
    final response = await _api.get(
      '/api/seller/products',
      auth: true,
      query: {
        if (status != null) 'status': status,
        if (inStock != null) 'in_stock': inStock ? '1' : '0',
        if (search != null && search.isNotEmpty) 'search': search,
        'page': '$page',
        'per_page': '$perPage',
      },
    );
    final data = response['data'];
    final meta = response['meta'];
    final items = data is List
        ? data
            .map((e) =>
                SellerProduct.fromJson(Map<String, dynamic>.from(e as Map)))
            .toList(growable: false)
        : const <SellerProduct>[];
    int metaInt(String key, int fallback) =>
        meta is Map ? (meta[key] as num?)?.toInt() ?? fallback : fallback;
    return SellerProductPage(
      items: items,
      page: metaInt('current_page', page),
      lastPage: metaInt('last_page', page),
      total: metaInt('total', items.length),
    );
  }

  /// How many products match a filter, read from the paginator's total.
  Future<int> count({String? status, bool? inStock}) async {
    final page = await list(status: status, inStock: inStock, perPage: 1);
    return page.total;
  }

  Future<SellerProduct> show(int id) async {
    final response = await _api.get('/api/seller/products/$id', auth: true);
    return SellerProduct.fromJson(response['data'] as Map<String, dynamic>);
  }

  Future<SellerProduct> create(Map<String, dynamic> body) async {
    final response =
        await _api.post('/api/seller/products', auth: true, body: body);
    return SellerProduct.fromJson(response['data'] as Map<String, dynamic>);
  }

  Future<SellerProduct> update(int id, Map<String, dynamic> body) async {
    final response =
        await _api.patch('/api/seller/products/$id', auth: true, body: body);
    return SellerProduct.fromJson(response['data'] as Map<String, dynamic>);
  }

  /// Quick switch from the list: available ⇄ out of stock. [untilTomorrow]
  /// turns it back on by itself at the store's next opening.
  Future<SellerProduct> setAvailability(int id,
      {required bool available, bool untilTomorrow = false}) async {
    final response = await _api.patch(
      '/api/seller/products/$id/availability',
      auth: true,
      body: {
        'available': available,
        if (!available && untilTomorrow) 'until': 'tomorrow',
      },
    );
    return SellerProduct.fromJson(response['data'] as Map<String, dynamic>);
  }

  /// Quick per-option switch (sold out / available).
  Future<SellerProduct> setOptionAvailable(int id, int optionId,
      {required bool available}) async {
    final response = await _api.patch(
      '/api/seller/products/$id/options/$optionId',
      auth: true,
      body: {'is_available': available},
    );
    return SellerProduct.fromJson(response['data'] as Map<String, dynamic>);
  }

  Future<void> delete(int id) async {
    await _api.delete('/api/seller/products/$id', auth: true);
  }

  /// Categories a product can be filed under: active, top-level, and — when
  /// the seller's module is known — only that module's (the server rejects
  /// anything else on save).
  Future<List<CatalogCategory>> categories() async {
    String? module;
    try {
      final onboarding = await _api.get('/api/seller/onboarding', auth: true);
      final data = onboarding['data'];
      if (data is Map) {
        final raw = data['module'];
        if (raw is String && raw.isNotEmpty) module = raw;
      }
    } catch (_) {
      // Fall back to the unfiltered list; the server still validates.
    }
    final response = await _api.get(
      '/api/categories',
      query: {if (module != null) 'module': module},
    );
    final data = response['data'];
    if (data is! List) return const [];
    return data
        .map((e) =>
            CatalogCategory.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList(growable: false);
  }

  /// Specifications [categoryId]'s products fill in (own + inherited).
  Future<List<SpecField>> specFields(int categoryId) async {
    final response =
        await _api.get('/api/seller/categories/$categoryId/specs', auth: true);
    final data = response['data'];
    if (data is! List) return const [];
    return [
      for (final f in data)
        if (f is Map) SpecField.fromJson(Map<String, dynamic>.from(f)),
    ].where((f) => f.key.isNotEmpty).toList(growable: false);
  }

  /// Sends the photo once, as base64. [locale] is `en` or `ar` so the copy
  /// comes back in the seller's language.
  Future<ListingDraft> generateListing({
    required String imageBase64,
    String mimeType = 'image/jpeg',
    String locale = 'en',
  }) async {
    final response = await _api.post(
      '/api/ai/generate-listing',
      auth: true,
      body: {
        'image': imageBase64,
        'mime_type': mimeType,
        'locale': locale,
      },
    );
    return ListingDraft.fromJson(response['data'] as Map<String, dynamic>);
  }
}
