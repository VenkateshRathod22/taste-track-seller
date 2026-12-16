import '../i18n/l10n.dart';
import '../money/money.dart';

enum SellerProductStatus { active, outOfStock, paused, draft }

class SellerProductImage {
  const SellerProductImage({
    required this.url,
    required this.isHero,
  });

  final String url;
  final bool isHero;

  factory SellerProductImage.fromJson(Map<String, dynamic> json) {
    return SellerProductImage(
      url: json['url']?.toString() ?? '',
      isHero: json['is_hero'] == true,
    );
  }
}

class SellerProductOption {
  const SellerProductOption({
    this.id,
    required this.value,
    this.priceDelta = 0,
    this.stockQty,
    this.isAvailable = true,
    this.sku,
  });

  final int? id;
  final String value;
  final double priceDelta;

  /// Units left; null when the seller doesn't track this option's stock
  /// (it then never runs out).
  final int? stockQty;
  final bool isAvailable;
  final String? sku;

  bool get tracksStock => stockQty != null;

  /// Tracked and at zero: customers see it as sold out.
  bool get isOutOfStock => stockQty != null && stockQty! <= 0;

  factory SellerProductOption.fromJson(Map<String, dynamic> json) {
    return SellerProductOption(
      id: (json['id'] as num?)?.toInt(),
      value: json['value'] as String? ?? '',
      priceDelta: (json['price_delta'] as num?)?.toDouble() ?? 0,
      stockQty: (json['stock_qty'] as num?)?.toInt(),
      isAvailable: json['is_available'] as bool? ?? true,
      sku: json['sku'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        if (id != null) 'id': id,
        'value': value,
        'price_delta': priceDelta,
        'stock_qty': stockQty,
        'is_available': isAvailable,
        if (sku != null && sku!.isNotEmpty) 'sku': sku,
      };
}

class SellerProductOptionGroup {
  const SellerProductOptionGroup({
    this.id,
    required this.name,
    this.selectionType = 'single',
    this.isRequired = false,
    this.minSelect = 0,
    this.maxSelect,
    this.options = const [],
  });

  final int? id;
  final String name;
  final String selectionType;
  final bool isRequired;
  final int minSelect;
  final int? maxSelect;
  final List<SellerProductOption> options;

  bool get isMultiple => selectionType == 'multiple';

  factory SellerProductOptionGroup.fromJson(Map<String, dynamic> json) {
    final options = json['options'];
    return SellerProductOptionGroup(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String? ?? '',
      selectionType: json['selection_type'] as String? ?? 'single',
      isRequired: json['is_required'] as bool? ?? false,
      minSelect: (json['min_select'] as num?)?.toInt() ?? 0,
      maxSelect: (json['max_select'] as num?)?.toInt(),
      options: options is List
          ? options
              .map((e) => SellerProductOption.fromJson(
                  Map<String, dynamic>.from(e as Map)))
              .toList(growable: false)
          : const [],
    );
  }

  Map<String, dynamic> toJson() => {
        if (id != null) 'id': id,
        'name': name,
        'selection_type': selectionType,
        'is_required': isRequired,
        'min_select': minSelect,
        if (maxSelect != null) 'max_select': maxSelect,
        'options': options.map((e) => e.toJson()).toList(),
      };
}

/// One specification the product's category asks for
/// (`/api/seller/categories/{id}/specs`).
class SpecField {
  const SpecField({
    required this.key,
    required this.name,
    required this.type,
    this.unit,
    this.options = const [],
  });

  final String key;
  final String name;

  /// text | number | select | boolean
  final String type;
  final String? unit;
  final List<String> options;

  factory SpecField.fromJson(Map<String, dynamic> json) => SpecField(
        key: json['key']?.toString() ?? '',
        name: json['name']?.toString() ?? '',
        type: json['type']?.toString() ?? 'text',
        unit: (json['unit'] as String?)?.trim().isEmpty ?? true
            ? null
            : (json['unit'] as String).trim(),
        options: [
          for (final o in json['options'] as List? ?? const []) o.toString(),
        ],
      );
}

class SellerProduct {
  const SellerProduct({
    required this.id,
    required this.title,
    required this.price,
    required this.stock,
    required this.status,
    this.adminLocked = false,
    this.adminLockReason,
    this.availableAgainAt,
    this.description,
    this.heroImageUrl,
    this.images = const [], // ADD THIS
    this.categoryId,
    this.categoryName,
    this.ai = false,
    this.tags = const [],
    this.compareAtPrice,
    this.sku,
    this.optionGroups = const [],
    this.requiresPrescription = false,
    this.specs = const {},
    this.barcode,
    this.scaleCode,
    this.soldByWeight = false,
  });

  /// For the till (docs/POS_PLAN.md §19): the barcode it scans, the scale
  /// code on scale labels, and whether the price is per kilogram.
  final String? barcode;
  final String? scaleCode;
  final bool soldByWeight;

  /// Specification values by key.
  final Map<String, String> specs;

  final int id;
  final String title;
  final double price;

  /// Pharmacy only: a prescription-only medicine (docs/PRESCRIPTIONS.md).
  final bool requiresPrescription;

  /// Units left; null when the seller doesn't track this product's stock
  /// (it never sells out by count — typical for restaurant dishes).
  final int? stock;
  final SellerProductStatus status;

  /// An admin took it off sale; the seller can't put it back on.
  final bool adminLocked;
  final String? adminLockReason;

  /// Switched off "until tomorrow": goes back on sale by itself then.
  final DateTime? availableAgainAt;
  final String? description;
  final String? heroImageUrl;

  /// All product images returned by the API.
  final List<SellerProductImage> images;
  final int? categoryId;
  final String? categoryName;
  final bool ai;
  final List<String> tags;
  final double? compareAtPrice;
  final String? sku;
  final List<SellerProductOptionGroup> optionGroups;

  String get priceLabel => Money.format(price,
      decimals: price.truncateToDouble() == price ? 0 : null);

  bool get tracksStock => stock != null;

  String get stockLabel {
    final units = stock;
    if (units == null) return l10n.quickStockUntracked;
    if (units <= 0) return l10n.prodOutOfStock;
    if (units <= 5) return l10n.prodStockLeft(units);
    return l10n.prodInStock(units);
  }

  /// Tracked and at zero.
  bool get isOutOfStock => stock != null && stock! <= 0;

  /// Customers can order it right now (status-wise).
  bool get isAvailable => status == SellerProductStatus.active && !isOutOfStock;

  /// Live (customers see it) but switched off or sold out.
  bool get isUnavailable =>
      status == SellerProductStatus.outOfStock ||
      (status == SellerProductStatus.active && isOutOfStock);

  bool get hasImage =>
      (heroImageUrl != null && heroImageUrl!.isNotEmpty) ||
      images.any((image) => image.url.isNotEmpty);
  static SellerProductStatus statusFrom(String raw) {
    return switch (raw) {
      'active' => SellerProductStatus.active,
      'out_of_stock' => SellerProductStatus.outOfStock,
      'paused' => SellerProductStatus.paused,
      _ => SellerProductStatus.draft,
    };
  }

  String get statusApiValue => switch (status) {
        SellerProductStatus.active => 'active',
        SellerProductStatus.outOfStock => 'out_of_stock',
        SellerProductStatus.paused => 'paused',
        SellerProductStatus.draft => 'draft',
      };

  factory SellerProduct.fromJson(Map<String, dynamic> json) {
    final category = json['category'];
    final groups = json['option_groups'];
    final rawImages = json['images'];

    final images = rawImages is List
        ? rawImages
            .whereType<Map>()
            .map(
              (item) => SellerProductImage.fromJson(
                Map<String, dynamic>.from(item),
              ),
            )
            .where((image) => image.url.trim().isNotEmpty)
            .toList(growable: false)
        : const <SellerProductImage>[];

// Find the image marked as hero.
    String? heroFromImages;

    for (final image in images) {
      if (image.isHero) {
        heroFromImages = image.url;
        break;
      }
    }

// Prefer hero_image_url from the API.
// Fall back to the marked hero image if it is unavailable.
    final rawHeroUrl = json['hero_image_url']?.toString();

    final resolvedHeroUrl = rawHeroUrl != null && rawHeroUrl.trim().isNotEmpty
        ? rawHeroUrl
        : heroFromImages ?? (images.isNotEmpty ? images.first.url : null);
    return SellerProduct(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String? ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0,
      stock: (json['stock_qty'] as num?)?.toInt(),
      status: statusFrom(json['status'] as String? ?? 'draft'),
      adminLocked: json['admin_locked'] as bool? ?? false,
      adminLockReason: json['admin_lock_reason'] as String?,
      availableAgainAt: json['available_again_at'] is String
          ? DateTime.tryParse(json['available_again_at'] as String)
          : null,
      description: json['description'] as String?,
      heroImageUrl: resolvedHeroUrl,
      images: images,
      categoryId: (json['category_id'] as num?)?.toInt() ??
          (category is Map ? (category['id'] as num?)?.toInt() : null),
      categoryName: category is Map ? category['name'] as String? : null,
      ai: json['ai_generated'] as bool? ?? false,
      tags: (json['tags'] as List?)?.map((e) => e.toString()).toList() ??
          const [],
      compareAtPrice: (json['compare_at_price'] as num?)?.toDouble(),
      sku: json['sku'] as String?,
      barcode: json['barcode'] as String?,
      scaleCode: json['scale_code'] as String?,
      soldByWeight: json['sold_by_weight'] == true,
      requiresPrescription: json['requires_prescription'] == true,
      specs: {
        if (json['specs'] is Map)
          for (final e in (json['specs'] as Map).entries)
            e.key.toString(): e.value.toString(),
      },
      optionGroups: groups is List
          ? groups
              .map((e) => SellerProductOptionGroup.fromJson(
                  Map<String, dynamic>.from(e as Map)))
              .toList(growable: false)
          : const [],
    );
  }
}
