import 'store_hours.dart';

/// The store's live trading state: the pause switch, a timed pause ("back
/// at 14:30"), busy mode (+N min prep) and the opening hours status. Read
/// from the dashboard, store settings and `/api/seller/store/*` payloads.
class StoreLiveStatus {
  const StoreLiveStatus({
    this.isAcceptingOrders,
    this.prepTimeMinutes,
    this.effectivePrepMinutes,
    this.hours = const StoreHours(),
    this.pausedUntil,
    this.busyUntil,
    this.busyExtraMinutes,
  });

  /// The manual pause switch (store settings); null when unknown.
  final bool? isAcceptingOrders;
  final int? prepTimeMinutes;

  /// Usual prep time plus any busy-mode bump.
  final int? effectivePrepMinutes;
  final StoreHours hours;

  /// End of a timed pause; null when not paused.
  final DateTime? pausedUntil;
  final DateTime? busyUntil;
  final int? busyExtraMinutes;

  /// A timed pause still running at [now]. Ends by itself.
  bool isPausedAt(DateTime now) =>
      pausedUntil != null && pausedUntil!.isAfter(now);

  bool get isPaused => isPausedAt(DateTime.now());

  bool isBusyAt(DateTime now) =>
      busyUntil != null &&
      busyUntil!.isAfter(now) &&
      (busyExtraMinutes ?? 0) > 0;

  bool get isBusy => isBusyAt(DateTime.now());

  /// Time left on the timed pause (zero when none).
  Duration pauseRemaining(DateTime now) =>
      isPausedAt(now) ? pausedUntil!.difference(now) : Duration.zero;

  Duration busyRemaining(DateTime now) =>
      isBusyAt(now) ? busyUntil!.difference(now) : Duration.zero;

  /// Taking orders right now: switch on, no timed pause, open by the hours.
  bool canOrderAt(DateTime now) =>
      (isAcceptingOrders ?? true) &&
      !isPausedAt(now) &&
      (hours.isOpenNow ?? hours.canOrder ?? true);

  static DateTime? _date(dynamic value) =>
      value is String && value.isNotEmpty ? DateTime.tryParse(value) : null;

  static int? _int(dynamic value) {
    if (value is num) return value.toInt();
    if (value is String) return int.tryParse(value);
    return null;
  }

  factory StoreLiveStatus.fromPayload(Map<String, dynamic> json) {
    return StoreLiveStatus(
      isAcceptingOrders: StoreHours.parseBool(json['is_accepting_orders']),
      prepTimeMinutes: _int(json['prep_time_minutes']),
      effectivePrepMinutes: _int(json['effective_prep_minutes']),
      hours: StoreHours.fromPayload(json),
      pausedUntil: _date(json['paused_until']),
      busyUntil: _date(json['busy_until']),
      busyExtraMinutes: _int(json['busy_extra_minutes']),
    );
  }
}
