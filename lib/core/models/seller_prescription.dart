// Prescriptions as a pharmacy sees them (docs/PRESCRIPTIONS.md).

class SellerPrescriptionFile {
  const SellerPrescriptionFile(
      {required this.id, required this.url, this.mimeType});

  factory SellerPrescriptionFile.fromJson(Map<String, dynamic> json) =>
      SellerPrescriptionFile(
        id: (json['id'] as num?)?.toInt() ?? 0,
        url: json['file_url']?.toString() ?? '',
        mimeType: json['mime_type']?.toString(),
      );

  final int id;

  /// Short-lived signed URL.
  final String url;
  final String? mimeType;

  bool get isPdf =>
      mimeType == 'application/pdf' ||
      url.toLowerCase().split('?').first.endsWith('.pdf');
}

/// A prescription attached to an order (SellerOrderResource.prescriptions).
class OrderPrescription {
  const OrderPrescription({
    required this.id,
    required this.status,
    this.patientName,
    this.notes,
    this.validUntil,
    this.files = const [],
  });

  factory OrderPrescription.fromJson(Map<String, dynamic> json) =>
      OrderPrescription(
        id: (json['id'] as num?)?.toInt() ?? 0,
        status: json['status']?.toString() ?? 'pending_review',
        patientName: json['patient_name']?.toString(),
        notes: json['notes']?.toString(),
        validUntil: DateTime.tryParse(json['valid_until']?.toString() ?? ''),
        files: _files(json['files']),
      );

  final int id;
  final String status;
  final String? patientName;
  final String? notes;
  final DateTime? validUntil;
  final List<SellerPrescriptionFile> files;

  bool get isApproved => status == 'approved';
}

List<SellerPrescriptionFile> _files(Object? raw) => raw is List
    ? raw
        .whereType<Map>()
        .map((e) =>
            SellerPrescriptionFile.fromJson(Map<String, dynamic>.from(e)))
        .toList(growable: false)
    : const [];

/// One line of a pharmacy quote.
class QuoteLine {
  const QuoteLine({
    required this.title,
    required this.qty,
    required this.status,
    this.productId,
    this.unitPrice = 0,
    this.substituteFor,
    this.note,
  });

  factory QuoteLine.fromJson(Map<String, dynamic> json) => QuoteLine(
        productId: (json['product_id'] as num?)?.toInt(),
        title: json['title']?.toString() ?? '',
        qty: (json['qty'] as num?)?.toInt() ?? 1,
        status: json['status']?.toString() ?? 'available',
        unitPrice: (json['unit_price'] as num?)?.toDouble() ?? 0,
        substituteFor: json['substitute_for']?.toString(),
        note: json['note']?.toString(),
      );

  final int? productId;
  final String title;
  final int qty;

  /// available | substitute | unavailable
  final String status;
  final double unitPrice;
  final String? substituteFor;
  final String? note;

  bool get isUnavailable => status == 'unavailable';

  QuoteLine copyWith({int? qty, String? status, String? substituteFor}) =>
      QuoteLine(
        productId: productId,
        title: title,
        qty: qty ?? this.qty,
        status: status ?? this.status,
        unitPrice: unitPrice,
        substituteFor: substituteFor ?? this.substituteFor,
        note: note,
      );

  Map<String, dynamic> toJson() => {
        if (productId != null) 'product_id': productId,
        'title': title,
        'qty': qty,
        'status': status,
        if (status == 'substitute' &&
            substituteFor != null &&
            substituteFor!.trim().isNotEmpty)
          'substitute_for': substituteFor!.trim(),
        if (note != null && note!.trim().isNotEmpty) 'note': note!.trim(),
      };
}

class SellerQuote {
  const SellerQuote({
    required this.id,
    required this.status,
    required this.subtotal,
    required this.currency,
    this.lines = const [],
    this.notes,
    this.validUntil,
  });

  factory SellerQuote.fromJson(Map<String, dynamic> json) => SellerQuote(
        id: (json['id'] as num?)?.toInt() ?? 0,
        status: json['status']?.toString() ?? 'sent',
        subtotal: (json['subtotal'] as num?)?.toDouble() ?? 0,
        currency: json['currency']?.toString(),
        notes: json['notes']?.toString(),
        validUntil: DateTime.tryParse(json['valid_until']?.toString() ?? ''),
        lines: json['items'] is List
            ? (json['items'] as List)
                .whereType<Map>()
                .map((e) => QuoteLine.fromJson(Map<String, dynamic>.from(e)))
                .toList(growable: false)
            : const [],
      );

  final int id;

  /// sent | accepted | declined | expired | superseded
  final String status;
  final double subtotal;
  final String? currency;
  final List<QuoteLine> lines;
  final String? notes;
  final DateTime? validUntil;
}

/// A quote request (or any prescription this pharmacy can see).
class SellerPrescription {
  const SellerPrescription({
    required this.id,
    required this.status,
    required this.kind,
    this.notes,
    this.customerName,
    this.patientName,
    this.patientRelation,
    this.patientDob,
    this.openToNearby = false,
    this.rejectionReason,
    this.createdAt,
    this.files = const [],
    this.quote,
    this.patientInitials,
    this.patientAgeBand,
    this.assignedToMe = false,
    this.serverCanClaim,
    this.serverDetailsHidden,
    this.claimed = false,
    this.fileCount,
  });

  factory SellerPrescription.fromJson(Map<String, dynamic> json) {
    final patient = json['patient'];
    final quote = json['quote'];
    return SellerPrescription(
      id: (json['id'] as num?)?.toInt() ?? 0,
      status: json['status']?.toString() ?? 'pending_review',
      kind: json['kind']?.toString() ?? 'quote',
      notes: json['notes']?.toString(),
      customerName: json['customer_name']?.toString(),
      patientName: patient is Map ? patient['name']?.toString() : null,
      patientRelation: patient is Map ? patient['relation']?.toString() : null,
      patientDob: patient is Map
          ? DateTime.tryParse(patient['dob']?.toString() ?? '')
          : null,
      openToNearby: json['open_to_nearby'] == true,
      rejectionReason: json['rejection_reason']?.toString(),
      createdAt: DateTime.tryParse(json['created_at']?.toString() ?? ''),
      files: _files(json['files']),
      quote: quote is Map
          ? SellerQuote.fromJson(Map<String, dynamic>.from(quote))
          : null,
      patientInitials: patient is Map ? _text(patient['initials']) : null,
      patientAgeBand: patient is Map ? _text(patient['age_band']) : null,
      assignedToMe:
          json['assigned_to_me'] == true || json['claimed_by_me'] == true,
      // `claim_required`: still in the zone pool — images, note and names
      // come only with a claim (POST …/claim).
      serverCanClaim: json['can_claim'] is bool
          ? json['can_claim'] as bool
          : json['claim_required'] is bool
              ? json['claim_required'] as bool
              : null,
      serverDetailsHidden: json['details_hidden'] is bool
          ? json['details_hidden'] as bool
          : json['claim_required'] is bool
              ? json['claim_required'] as bool
              : null,
      claimed: json['claimed'] == true,
      fileCount: (json['file_count'] as num?)?.toInt(),
    );
  }

  static String? _text(Object? value) {
    final s = value?.toString().trim() ?? '';
    return s.isEmpty ? null : s;
  }

  final int id;
  final String status;
  final String kind;
  final String? notes;
  final String? customerName;
  final String? patientName;
  final String? patientRelation;
  final DateTime? patientDob;
  final bool openToNearby;
  final String? rejectionReason;
  final DateTime? createdAt;
  final List<SellerPrescriptionFile> files;
  final SellerQuote? quote;

  /// While an open request is unclaimed, the server shows only initials
  /// and an age band (patient privacy); the name and date of birth come
  /// once this pharmacy claims it.
  final String? patientInitials;
  final String? patientAgeBand;

  /// Sent to (or claimed by) this pharmacy.
  final bool assignedToMe;
  final bool? serverCanClaim;
  final bool? serverDetailsHidden;

  /// Taken from the zone pool by this pharmacy (it lapses back to the pool
  /// if not quoted in time; it can be handed back while unquoted).
  final bool claimed;

  /// How many files the prescription has (also while they're hidden).
  final int? fileCount;

  /// A claimed request not quoted yet can be handed back to the pool.
  bool get canRelease =>
      claimed &&
      status == 'pending_review' &&
      (quote == null ||
          quote!.status == 'declined' ||
          quote!.status == 'expired');

  /// The patient's identity is withheld until this pharmacy claims it.
  bool get detailsHidden =>
      serverDetailsHidden ?? (patientName == null && patientInitials != null);

  /// An open request this pharmacy can take before quoting.
  bool get canClaim =>
      serverCanClaim ?? (openToNearby && !assignedToMe && detailsHidden);

  bool get isPendingReview => status == 'pending_review';

  /// Can still be (re)quoted: awaiting review, or approved with no open
  /// or accepted quote.
  bool get canQuote =>
      !detailsHidden &&
      (status == 'pending_review' || status == 'approved') &&
      (quote == null ||
          quote!.status == 'declined' ||
          quote!.status == 'expired');
}

/// A reason a pharmacy can give for rejecting (GET /seller/prescriptions/reasons).
class RxRejectReason {
  const RxRejectReason(
      {required this.code,
      required this.label,
      this.rejectsPrescription = false});

  factory RxRejectReason.fromJson(Map<String, dynamic> json) => RxRejectReason(
        code: json['code']?.toString() ?? 'other',
        label: json['label']?.toString() ?? '',
        rejectsPrescription: json['rejects_prescription'] == true,
      );

  final String code;
  final String label;
  final bool rejectsPrescription;
}
