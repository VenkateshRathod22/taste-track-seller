import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../i18n/l10n.dart';
import 'store_hours.dart';

export 'store_hours.dart';

/// The two business types the API accepts. Values are stored as-is; the
/// app always shows [label].
abstract final class BusinessType {
  static const individual = 'Individual';
  static const registered = 'Registered business';
  static const options = [individual, registered];

  static String label(AppLocalizations t, String? value) => switch (value) {
        individual => t.onbTypeIndividual,
        registered => t.onbTypeRegistered,
        null || '' => t.profSellerFallback,
        _ => value,
      };
}

/// Document types the seller uploads during onboarding.
abstract final class SellerDocType {
  static const identity = 'identity';
  static const selfie = 'selfie';
  static const businessLicense = 'business_license';
}

class SellerOnboarding {
  const SellerOnboarding({
    required this.id,
    this.storeName,
    this.description,
    this.logoUrl,
    this.coverUrl,
    this.primaryCategoryId,
    this.primaryCategory,
    this.businessType,
    this.status = 'draft',
    this.verificationStatus,
    this.onboardingStep = 'business_info',
    this.rejectionReason,
    this.address = const {},
    this.categoryIds = const [],
    this.documents = const [],
    this.bankAccount,
    this.avgRating = 0,
    this.reviewCount = 0,
    this.orderCount = 0,
    this.responseTimeMinutes,
    this.isAcceptingOrders,
    this.prepTimeMinutes,
    this.acceptsPickup = false,
    this.pickupInstructions,
    this.module,
    this.marketId,
    this.hours = const StoreHours(),
    this.pendingZoneChange,
  });

  final int id;
  final String? storeName;
  final String? description;
  final String? logoUrl;
  final String? coverUrl;
  final int? primaryCategoryId;
  final String? primaryCategory;
  final String? businessType;
  final String status;
  final String? verificationStatus;
  final String onboardingStep;
  final String? rejectionReason;
  final Map<String, dynamic> address;
  final List<int> categoryIds;
  final List<SellerDocument> documents;
  final SellerBankAccount? bankAccount;
  final double avgRating;
  final int reviewCount;
  final int orderCount;
  final int? responseTimeMinutes;

  /// Null when the server doesn't send it yet.
  final bool? isAcceptingOrders;
  final int? prepTimeMinutes;

  /// Customers may collect at the store (docs/POS_PLAN.md §8).
  final bool acceptsPickup;
  final String? pickupInstructions;

  /// The store's module (grocery, food, …) — categories are scoped to it.
  final String? module;
  final int? marketId;

  /// Weekly opening hours and the live open/closed state.
  final StoreHours hours;

  /// A live store's request to move to another zone, waiting for the team.
  final SellerZoneChange? pendingZoneChange;

  bool get isApproved => status == 'approved';
  bool get isPendingReview => status == 'pending_review';
  bool get isDraft => status == 'draft';
  bool get isSuspended => status == 'suspended';

  /// An application the team sent back: still a draft, with a reason.
  bool get isRejected =>
      isDraft &&
      ((rejectionReason?.trim().isNotEmpty ?? false) ||
          verificationStatus == 'rejected');

  /// The newest upload of [type] — re-uploads add rows, the latest counts.
  SellerDocument? latestDocument(String type) {
    SellerDocument? latest;
    for (final doc in documents) {
      if (doc.type != type) continue;
      if (latest == null || doc.id > latest.id) latest = doc;
    }
    return latest;
  }

  /// Uploaded and not rejected; a rejected document needs a new upload.
  bool hasValidDocument(String type) {
    final doc = latestDocument(type);
    return doc != null && !doc.isRejected;
  }

  bool get hasIdentityDoc => hasValidDocument(SellerDocType.identity);
  bool get hasSelfieDoc => hasValidDocument(SellerDocType.selfie);
  bool get hasBusinessDoc => hasValidDocument(SellerDocType.businessLicense);
  bool get hasBank => bankAccount != null && !bankAccount!.isRejected;

  bool get readyToSubmit =>
      hasIdentityDoc && hasSelfieDoc && hasBusinessDoc && hasBank;

  /// "1,234" / "12K" / "١٢ ألف" in the app language.
  String get orderCountLabel {
    final locale = Get.locale?.toLanguageTag() ?? 'en';
    if (orderCount < 1000) {
      return NumberFormat.decimalPattern(locale).format(orderCount);
    }
    return NumberFormat.compact(locale: locale).format(orderCount);
  }

  factory SellerOnboarding.fromJson(Map<String, dynamic> json) {
    return SellerOnboarding(
      id: (json['id'] as num).toInt(),
      storeName: json['store_name'] as String?,
      description: json['description'] as String?,
      logoUrl: _blankToNull(json['logo_url']),
      coverUrl: _blankToNull(json['cover_url']),
      primaryCategoryId: (json['primary_category_id'] as num?)?.toInt(),
      primaryCategory: json['primary_category'] as String?,
      businessType: json['business_type'] as String?,
      status: json['status'] as String? ?? 'draft',
      verificationStatus: json['verification_status'] as String?,
      onboardingStep: json['onboarding_step'] as String? ?? 'business_info',
      rejectionReason: _blankToNull(json['rejection_reason']),
      address: Map<String, dynamic>.from(json['address'] as Map? ?? {}),
      categoryIds: (json['category_ids'] as List?)
              ?.map((e) => (e as num).toInt())
              .toList() ??
          const [],
      documents: (json['documents'] as List?)
              ?.map((e) =>
                  SellerDocument.fromJson(Map<String, dynamic>.from(e as Map)))
              .toList() ??
          const [],
      bankAccount: json['bank_account'] is Map
          ? SellerBankAccount.fromJson(
              Map<String, dynamic>.from(json['bank_account'] as Map))
          : null,
      avgRating: (json['avg_rating'] as num?)?.toDouble() ?? 0,
      reviewCount: (json['review_count'] as num?)?.toInt() ?? 0,
      orderCount: (json['order_count'] as num?)?.toInt() ?? 0,
      responseTimeMinutes: (json['response_time_minutes'] as num?)?.toInt(),
      isAcceptingOrders: _toBool(json['is_accepting_orders']),
      prepTimeMinutes: (json['prep_time_minutes'] as num?)?.toInt(),
      acceptsPickup: json['accepts_pickup'] == true,
      pickupInstructions: json['pickup_instructions'] as String?,
      module: _blankToNull(json['module']),
      marketId: (json['market_id'] as num?)?.toInt(),
      hours: StoreHours.fromPayload(json),
      pendingZoneChange: SellerZoneChange.tryParse(json['pending_zone_change']),
    );
  }
}

/// A live store's zone move, reviewed by the team (it changes the store's
/// market: currency, tax, commission and who sees it).
class SellerZoneChange {
  const SellerZoneChange({
    required this.id,
    required this.status,
    this.zoneName,
    this.city,
    this.crossesMarkets = false,
    this.reviewNote,
    this.requestedAt,
  });

  final int id;

  /// pending, approved, rejected, cancelled.
  final String status;
  final String? zoneName;
  final String? city;
  final bool crossesMarkets;
  final String? reviewNote;
  final DateTime? requestedAt;

  bool get isPending => status == 'pending';

  /// "Zone · City", or whichever is known.
  String? get zoneLabel {
    final parts = [zoneName, city].whereType<String>().toList();
    return parts.isEmpty ? null : parts.join(' · ');
  }

  static SellerZoneChange? tryParse(Object? json) {
    if (json is! Map) return null;
    final id = (json['id'] as num?)?.toInt();
    if (id == null) return null;
    final zone = json['zone'];
    return SellerZoneChange(
      id: id,
      status: json['status']?.toString() ?? 'pending',
      zoneName: zone is Map ? _blankToNull(zone['name']) : null,
      city: zone is Map ? _blankToNull(zone['city']) : null,
      crossesMarkets: json['crosses_markets'] == true,
      reviewNote: _blankToNull(json['review_note']),
      requestedAt: DateTime.tryParse('${json['requested_at'] ?? ''}'),
    );
  }
}

String? _blankToNull(Object? value) {
  final text = value?.toString().trim() ?? '';
  return text.isEmpty ? null : text;
}

bool? _toBool(Object? value) {
  if (value == null) return null;
  if (value is bool) return value;
  if (value is num) return value != 0;
  return value.toString() == 'true' || value.toString() == '1';
}

class SellerDocument {
  const SellerDocument({
    required this.id,
    required this.type,
    required this.fileUrl,
    this.status,
    this.rejectionReason,
  });

  final int id;
  final String type;
  final String fileUrl;

  /// pending | approved | rejected
  final String? status;
  final String? rejectionReason;

  bool get isRejected => status == 'rejected';
  bool get isApproved => status == 'approved';

  factory SellerDocument.fromJson(Map<String, dynamic> json) {
    return SellerDocument(
      id: (json['id'] as num).toInt(),
      type: json['type'] as String? ?? 'other',
      fileUrl: json['file_url'] as String? ?? '',
      status: json['status'] as String?,
      rejectionReason: _blankToNull(json['rejection_reason']),
    );
  }
}

class SellerBankAccount {
  const SellerBankAccount({
    required this.id,
    required this.accountHolder,
    required this.bankName,
    this.accountNumberMasked,
    this.routingNumber,
    this.status,
  });

  final int id;
  final String accountHolder;
  final String bankName;
  final String? accountNumberMasked;
  final String? routingNumber;
  final String? status;

  bool get isRejected => status == 'rejected';

  factory SellerBankAccount.fromJson(Map<String, dynamic> json) {
    return SellerBankAccount(
      id: (json['id'] as num).toInt(),
      accountHolder: json['account_holder'] as String? ?? '',
      bankName: json['bank_name'] as String? ?? '',
      accountNumberMasked: json['account_number_masked'] as String?,
      routingNumber: json['routing_number'] as String?,
      status: json['status'] as String?,
    );
  }
}

class CatalogCategory {
  const CatalogCategory({
    required this.id,
    required this.name,
    required this.slug,
  });

  final int id;
  final String name;
  final String slug;

  factory CatalogCategory.fromJson(Map<String, dynamic> json) {
    return CatalogCategory(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String? ?? '',
      slug: json['slug'] as String? ?? '',
    );
  }
}
