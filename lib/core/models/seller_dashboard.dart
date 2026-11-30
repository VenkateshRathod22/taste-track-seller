import 'package:flutter/widgets.dart' show StringCharacters;

import '../i18n/l10n.dart';
import '../money/money.dart';
import 'store_hours.dart';
import 'store_status.dart';

class LowStockProduct {
  const LowStockProduct({
    required this.id,
    required this.title,
    required this.stockQty,
    required this.price,
    required this.status,
    this.option,
  });

  final int id;
  final String title;
  final int stockQty;
  final double price;
  final String status;

  /// Set when the row is a tracked option running low (e.g. "Large"),
  /// rather than the product's own stock.
  final String? option;

  factory LowStockProduct.fromJson(Map<String, dynamic> json) {
    return LowStockProduct(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String? ?? '',
      stockQty: (json['stock_qty'] as num?)?.toInt() ?? 0,
      price: (json['price'] as num?)?.toDouble() ?? 0,
      status: json['status'] as String? ?? '',
    );
  }

  /// A row of `low_stock_options`: the option's stock, under its product.
  factory LowStockProduct.fromOptionJson(Map<String, dynamic> json) {
    return LowStockProduct(
      id: (json['product_id'] as num?)?.toInt() ?? 0,
      title: json['product_title'] as String? ?? '',
      stockQty: (json['stock_qty'] as num?)?.toInt() ?? 0,
      price: 0,
      status: '',
      option: json['value'] as String?,
    );
  }
}

class SellerDashboard {
  const SellerDashboard({
    required this.storeName,
    required this.storeInitial,
    required this.revenueToday,
    required this.ordersToday,
    required this.activeListings,
    required this.pendingCount,
    required this.insightTitle,
    required this.insightBody,
    required this.recentOrdersRaw,
    required this.lowStock,
    this.sellerStatus,
    this.verificationStatus,
    this.prepTimeMinutes,
    this.isAcceptingOrders,
    this.hours = const StoreHours(),
    this.storeStatus = const StoreLiveStatus(),
  });

  final String storeName;
  final String storeInitial;
  final double revenueToday;
  final int ordersToday;
  final int activeListings;
  final int pendingCount;
  final String insightTitle;
  final String insightBody;
  final List<Map<String, dynamic>> recentOrdersRaw;
  final List<LowStockProduct> lowStock;

  /// Seller profile status (`approved`, `pending_review`, `suspended`, …).
  final String? sellerStatus;

  /// Document verification state when the payload carries it.
  final String? verificationStatus;

  /// The store's usual preparation time, used to pre-select the accept sheet.
  final int? prepTimeMinutes;

  /// The store's pause switch; null when the payload doesn't carry it.
  final bool? isAcceptingOrders;

  /// Opening hours and whether the store is open right now.
  final StoreHours hours;

  /// Pause switch, timed pause and busy mode.
  final StoreLiveStatus storeStatus;

  /// Whether to show the verified tick; null when the payload says nothing.
  bool? get isVerified {
    if (sellerStatus != null && sellerStatus != 'approved') return false;
    if (verificationStatus != null) {
      return verificationStatus == 'verified' ||
          verificationStatus == 'approved';
    }
    return sellerStatus == null ? null : true;
  }

  /// Compact, locale-aware figure for the stat tile ("1.2K" / "1.2 ألف").
  String get revenueTodayLabel {
    final value = revenueToday;
    if (value.abs() >= 1000) return Money.compact(value);
    return Money.format(value,
        decimals: value.truncateToDouble() == value ? 0 : null);
  }

  factory SellerDashboard.fromJson(Map<String, dynamic> json) {
    final recent = json['recent_orders'];
    final low = json['low_stock'];
    final lowOptions = json['low_stock_options'];
    final storeName = (json['store_name'] as String?)?.trim();
    final initial = (json['store_initial'] as String?)?.trim();
    final verified = json['is_verified'] ?? json['verified'];
    final verification = json['verification_status'] ??
        (verified is bool ? (verified ? 'verified' : 'unverified') : null);
    final sellerStatus = json['seller_status'] ?? json['status'];
    // Prefer the seller's own share (after commission) over gross order value.
    final earnings = json['earnings_today'] ??
        json['seller_earning_today'] ??
        json['revenue_today'];
    return SellerDashboard(
      storeName: (storeName == null || storeName.isEmpty)
          ? l10n.dashStoreFallback
          : storeName,
      storeInitial: (initial != null && initial.isNotEmpty)
          ? initial
          : (storeName != null && storeName.isNotEmpty
              ? storeName.characters.first.toUpperCase()
              : ''),
      revenueToday: (earnings is num)
          ? earnings.toDouble()
          : double.tryParse('${earnings ?? ''}') ?? 0,
      sellerStatus: sellerStatus?.toString(),
      verificationStatus: verification?.toString(),
      prepTimeMinutes: (json['prep_time_minutes'] as num?)?.toInt(),
      isAcceptingOrders: StoreHours.parseBool(json['is_accepting_orders']),
      hours: StoreHours.fromPayload(json),
      storeStatus: StoreLiveStatus.fromPayload(json),
      ordersToday: (json['orders_today'] as num?)?.toInt() ?? 0,
      activeListings: (json['active_listings'] as num?)?.toInt() ?? 0,
      pendingCount: (json['pending_count'] as num?)?.toInt() ?? 0,
      insightTitle: json['insight_title'] as String? ?? '',
      insightBody: json['insight_body'] as String? ?? '',
      recentOrdersRaw: recent is List
          ? recent.map((e) => Map<String, dynamic>.from(e as Map)).toList()
          : const [],
      lowStock: [
        if (low is List)
          for (final e in low)
            LowStockProduct.fromJson(Map<String, dynamic>.from(e as Map)),
        if (lowOptions is List)
          for (final e in lowOptions)
            LowStockProduct.fromOptionJson(Map<String, dynamic>.from(e as Map)),
      ],
    );
  }
}
