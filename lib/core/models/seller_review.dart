import 'package:intl/intl.dart';

import '../i18n/l10n.dart';
import '../network/media_url.dart';

class SellerReview {
  const SellerReview({
    required this.id,
    required this.name,
    required this.rating,
    required this.body,
    required this.product,
    this.reply,
    this.photos = const [],
    this.createdAt,
    this.productImage,
    this.avatar,
    this.isHidden = false,
    this.replyHidden = false,
    this.reportedByMe = false,
  });

  final int id;
  final String name;
  final int rating;
  final String body;
  final String product;
  final String? reply;
  final List<String> photos;
  final DateTime? createdAt;

  /// Product thumbnail, when the server includes one.
  final String? productImage;

  /// Customer avatar URL, when the server includes one.
  final String? avatar;

  /// Hidden by the platform's moderators: customers don't see it and it
  /// doesn't count towards the store rating (docs/ENGAGEMENT.md).
  final bool isHidden;

  /// The shop's reply was hidden by moderators (a new reply is shown again).
  final bool replyHidden;

  /// The shop already reported this review to the moderators.
  final bool reportedByMe;

  bool get hasPhotos => photos.isNotEmpty;

  SellerReview copyWith({bool? reportedByMe}) => SellerReview(
        id: id,
        name: name,
        rating: rating,
        body: body,
        product: product,
        reply: reply,
        photos: photos,
        createdAt: createdAt,
        productImage: productImage,
        avatar: avatar,
        isHidden: isHidden,
        replyHidden: replyHidden,
        reportedByMe: reportedByMe ?? this.reportedByMe,
      );

  /// Localized relative time, computed on read so it follows the app locale.
  String get ago => _ago(createdAt);

  factory SellerReview.fromJson(Map<String, dynamic> json) {
    final createdAt = json['created_at'] != null
        ? DateTime.tryParse(json['created_at'] as String)?.toLocal()
        : null;
    return SellerReview(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: json['customer_name'] as String? ?? l10n.revCustomerFallback,
      rating: (json['rating'] as num?)?.toInt() ?? 0,
      body: json['body'] as String? ?? '',
      product: json['product_title'] as String? ?? l10n.revProductFallback,
      reply: json['seller_reply'] as String?,
      photos: (json['photos'] as List?)?.map((e) => e.toString()).toList() ??
          const [],
      createdAt: createdAt,
      productImage: _url(json['product_image_url'] ??
          json['product_image'] ??
          (json['product'] is Map
              ? (json['product'] as Map)['image_url'] ??
                  (json['product'] as Map)['hero_image_url']
              : null)),
      avatar: _url(json['customer_avatar']),
      isHidden: json['is_hidden'] == true,
      replyHidden: json['reply_hidden'] == true,
      reportedByMe: json['reported_by_me'] == true,
    );
  }

  static String? _url(Object? v) => mediaUrl(v?.toString());

  static String _ago(DateTime? at) {
    if (at == null) return '';
    final diff = DateTime.now().difference(at);
    if (diff.inMinutes < 1) return l10n.revAgoNow;
    if (diff.inMinutes < 60) return l10n.revAgoMinutesV2(diff.inMinutes);
    if (diff.inHours < 24) return l10n.revAgoHoursV2(diff.inHours);
    if (diff.inDays < 7) return l10n.revAgoDaysV2(diff.inDays);
    if (diff.inDays < 35) return l10n.revAgoWeeksV2((diff.inDays / 7).floor());
    // Older than a month: an absolute, locale-formatted date reads better.
    return DateFormat.yMMMd(l10n.localeName).format(at);
  }
}

class ReviewsMeta {
  const ReviewsMeta({
    required this.avgRating,
    required this.reviewCount,
    required this.distribution,
    this.currentPage = 1,
    this.lastPage = 1,
  });

  final double avgRating;
  final int reviewCount;
  final Map<String, int> distribution;
  final int currentPage;
  final int lastPage;

  bool get hasMore => currentPage < lastPage;

  factory ReviewsMeta.fromJson(Map<String, dynamic> json) {
    final dist = json['distribution'];
    return ReviewsMeta(
      avgRating: (json['avg_rating'] as num?)?.toDouble() ?? 0,
      reviewCount: (json['review_count'] as num?)?.toInt() ?? 0,
      distribution: dist is Map
          ? dist
              .map((k, v) => MapEntry(k.toString(), (v as num?)?.toInt() ?? 0))
          : const {},
      currentPage: (json['current_page'] as num?)?.toInt() ?? 1,
      lastPage: (json['last_page'] as num?)?.toInt() ??
          (json['current_page'] as num?)?.toInt() ??
          1,
    );
  }
}
