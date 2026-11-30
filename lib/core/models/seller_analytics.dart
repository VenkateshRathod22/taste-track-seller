/// `GET /api/seller/analytics`: the Insights screen's figures for a range,
/// in the shop's timezone and currency.
class AnalyticsDay {
  const AnalyticsDay({
    required this.date,
    this.orders = 0,
    this.sales = 0,
    this.earnings = 0,
  });

  final DateTime date;
  final int orders;
  final double sales;
  final double earnings;
}

class AnalyticsHeatCell {
  const AnalyticsHeatCell(
      {required this.dow, required this.hour, required this.orders});

  /// Monday = 1 … Sunday = 7.
  final int dow;
  final int hour;
  final int orders;
}

class AnalyticsTopItem {
  const AnalyticsTopItem({
    this.productId,
    required this.title,
    this.imageUrl,
    this.qty = 0,
    this.sales = 0,
  });

  final int? productId;
  final String title;
  final String? imageUrl;
  final int qty;
  final double sales;
}

class AnalyticsRatingDay {
  const AnalyticsRatingDay(
      {required this.date, required this.rating, required this.reviews});

  final DateTime date;
  final double rating;
  final int reviews;
}

class SellerAnalytics {
  const SellerAnalytics({
    required this.range,
    required this.from,
    required this.to,
    this.days = 1,
    this.currency,
    this.orders = 0,
    this.ordersPlaced = 0,
    this.sales = 0,
    this.earnings = 0,
    this.avgOrderValue = 0,
    this.acceptanceRate,
    this.cancellationRate,
    this.avgPrepMinutes,
    this.ratingAvg,
    this.inStoreOrders = 0,
    this.inStoreSales = 0,
    this.reviewCount = 0,
    this.previousOrders = 0,
    this.previousSales = 0,
    this.daily = const [],
    this.hourly = const [],
    this.heatmap = const [],
    this.topItems = const [],
    this.ratings = const [],
  });

  final String range;
  final DateTime from;
  final DateTime to;
  final int days;
  final String? currency;
  final int orders;
  final int ordersPlaced;
  final double sales;
  final double earnings;
  final double avgOrderValue;

  /// Percentages (0–100); null when there was nothing to measure.
  final double? acceptanceRate;
  final double? cancellationRate;
  final double? avgPrepMinutes;
  final double? ratingAvg;

  /// Sales rung up at the store's till (docs/POS_PLAN.md §10); the rest of
  /// [orders] / [sales] came in online.
  final int inStoreOrders;
  final double inStoreSales;
  bool get hasInStore => inStoreOrders > 0;
  final int reviewCount;
  final int previousOrders;
  final double previousSales;
  final List<AnalyticsDay> daily;

  /// Orders per local hour (24 values).
  final List<int> hourly;
  final List<AnalyticsHeatCell> heatmap;
  final List<AnalyticsTopItem> topItems;
  final List<AnalyticsRatingDay> ratings;

  bool get isEmpty => ordersPlaced == 0 && reviewCount == 0;

  /// Sales change vs the same-length period before, in percent; null when
  /// there was nothing to compare with.
  double? get salesChangePct => previousSales <= 0
      ? null
      : ((sales - previousSales) / previousSales * 100);

  double? get ordersChangePct => previousOrders <= 0
      ? null
      : ((orders - previousOrders) / previousOrders * 100);

  /// Busiest cell of the heatmap (0 when empty), for colour scaling.
  int get heatMax =>
      heatmap.fold(0, (max, cell) => cell.orders > max ? cell.orders : max);

  int heatAt(int dow, int hour) {
    for (final cell in heatmap) {
      if (cell.dow == dow && cell.hour == hour) return cell.orders;
    }
    return 0;
  }

  static double _num(dynamic v) =>
      v is num ? v.toDouble() : double.tryParse('${v ?? ''}') ?? 0;

  static double? _numOrNull(dynamic v) =>
      v == null ? null : (v is num ? v.toDouble() : double.tryParse('$v'));

  static int _int(dynamic v) =>
      v is num ? v.toInt() : int.tryParse('${v ?? ''}') ?? 0;

  static DateTime _day(dynamic v) =>
      DateTime.tryParse('${v ?? ''}') ?? DateTime.now();

  static List<Map<String, dynamic>> _maps(dynamic v) => v is List
      ? v.whereType<Map>().map((e) => Map<String, dynamic>.from(e)).toList()
      : const [];

  factory SellerAnalytics.fromJson(Map<String, dynamic> json) {
    final previous = json['previous'];
    final hourly = json['hourly'];
    return SellerAnalytics(
      range: '${json['range'] ?? '7d'}',
      from: _day(json['from']),
      to: _day(json['to']),
      days: _int(json['days']).clamp(1, 366),
      currency: json['currency']?.toString(),
      orders: _int(json['orders']),
      ordersPlaced: _int(json['orders_placed']),
      sales: _num(json['sales']),
      earnings: _num(json['earnings']),
      avgOrderValue: _num(json['avg_order_value']),
      acceptanceRate: _numOrNull(json['acceptance_rate']),
      cancellationRate: _numOrNull(json['cancellation_rate']),
      avgPrepMinutes: _numOrNull(json['avg_prep_minutes']),
      inStoreOrders: ((json['channels'] as Map?)?['in_store']
              as Map?)?['orders'] is num
          ? (((json['channels'] as Map)['in_store'] as Map)['orders'] as num)
              .toInt()
          : 0,
      inStoreSales:
          (((json['channels'] as Map?)?['in_store'] as Map?)?['sales'] as num?)
                  ?.toDouble() ??
              0,
      ratingAvg: _numOrNull(json['rating_avg']),
      reviewCount: _int(json['review_count']),
      previousOrders: previous is Map ? _int(previous['orders']) : 0,
      previousSales: previous is Map ? _num(previous['sales']) : 0,
      daily: _maps(json['daily'])
          .map((e) => AnalyticsDay(
                date: _day(e['date']),
                orders: _int(e['orders']),
                sales: _num(e['sales']),
                earnings: _num(e['earnings']),
              ))
          .toList(growable: false),
      hourly: hourly is List
          ? List<int>.generate(
              24, (i) => i < hourly.length ? _int(hourly[i]) : 0)
          : List<int>.filled(24, 0),
      heatmap: _maps(json['heatmap'])
          .map((e) => AnalyticsHeatCell(
                dow: _int(e['dow']),
                hour: _int(e['hour']),
                orders: _int(e['orders']),
              ))
          .toList(growable: false),
      topItems: _maps(json['top_items'])
          .map((e) => AnalyticsTopItem(
                productId: e['product_id'] is num
                    ? (e['product_id'] as num).toInt()
                    : null,
                title: '${e['title'] ?? ''}',
                imageUrl: e['image_url']?.toString(),
                qty: _int(e['qty']),
                sales: _num(e['sales']),
              ))
          .toList(growable: false),
      ratings: _maps(json['ratings'])
          .map((e) => AnalyticsRatingDay(
                date: _day(e['date']),
                rating: _num(e['rating']),
                reviews: _int(e['reviews']),
              ))
          .toList(growable: false),
    );
  }
}
