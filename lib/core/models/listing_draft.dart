class ListingDraft {
  const ListingDraft({
    required this.title,
    required this.description,
    required this.categoryHints,
    required this.tags,
    this.suggestedPrice,
    this.confidence,
    this.imageUrl,
  });

  final String title;
  final String description;

  /// Null when the AI did not return a price; never invent one.
  final double? suggestedPrice;
  final List<String> categoryHints;
  final List<String> tags;

  /// 0..1, null when the AI did not report a confidence.
  final double? confidence;

  /// Stored copy of the analysed photo, when the server keeps one; lets the
  /// app skip a second upload.
  final String? imageUrl;

  factory ListingDraft.fromJson(Map<String, dynamic> json) {
    return ListingDraft(
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      suggestedPrice: (json['suggested_price'] as num?)?.toDouble(),
      categoryHints: (json['category_hints'] as List?)
              ?.map((e) => e.toString())
              .toList() ??
          const [],
      tags: (json['tags'] as List?)?.map((e) => e.toString()).toList() ??
          const [],
      confidence: (json['confidence'] as num?)?.toDouble(),
      imageUrl: (json['image_url'] ?? json['hero_image_url']) as String?,
    );
  }
}
