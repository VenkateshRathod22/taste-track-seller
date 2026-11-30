/// Weekly opening hours, as stored on the seller profile and sent to
/// PATCH /api/seller/store as `hours: {weekly: {...}}` (`hours: null` clears
/// them, which means "always open").
///
/// Times are "HH:MM" 24h. A close of "24:00" means midnight at the end of the
/// day; a close at or before the open means the range runs past midnight
/// into the next day.
library;

/// One opening range. Minutes since midnight: [open] 0–1439, [close] 1–1440
/// (1440 = "24:00").
class HoursRange {
  const HoursRange(this.open, this.close);

  /// 00:00 – 24:00.
  static const allDay = HoursRange(0, 1440);

  final int open;
  final int close;

  /// Runs past midnight into the next day (e.g. 18:00 – 02:00).
  bool get isOvernight => close <= open;

  bool get isAllDay => open == 0 && close == 1440;

  /// End on this day's timeline, past 1440 when the range is overnight.
  int get end => isOvernight ? close + 1440 : close;

  String get openText => formatHm(open);
  String get closeText => formatHm(close);

  Map<String, String> toJson() => {'open': openText, 'close': closeText};

  HoursRange copyWith({int? open, int? close}) =>
      HoursRange(open ?? this.open, close ?? this.close);

  /// Null when [json] isn't a usable range.
  static HoursRange? tryParse(Object? json) {
    if (json is! Map) return null;
    final open = parseHm(json['open']);
    final close = parseHm(json['close'], allowEndOfDay: true);
    if (open == null || close == null || open >= 1440) return null;
    return HoursRange(open, close);
  }

  /// "09:00" → 540. "24:00" only when [allowEndOfDay]. Null when malformed.
  static int? parseHm(Object? value, {bool allowEndOfDay = false}) {
    final match = RegExp(r'^(\d{1,2}):(\d{2})(?::\d{2})?$')
        .firstMatch('${value ?? ''}'.trim());
    if (match == null) return null;
    final h = int.parse(match.group(1)!);
    final m = int.parse(match.group(2)!);
    if (m > 59) return null;
    if (h == 24 && m == 0) return allowEndOfDay ? 1440 : null;
    if (h > 23) return null;
    return h * 60 + m;
  }

  /// 540 → "09:00", 1440 → "24:00".
  static String formatHm(int minutes) {
    final h = (minutes ~/ 60).toString().padLeft(2, '0');
    final m = (minutes % 60).toString().padLeft(2, '0');
    return '$h:$m';
  }

  @override
  bool operator ==(Object other) =>
      other is HoursRange && other.open == open && other.close == close;

  @override
  int get hashCode => Object.hash(open, close);

  @override
  String toString() => '$openText–$closeText';
}

/// What's wrong with a day or a range; the screen turns it into copy.
enum HoursIssue {
  /// Overlaps another range of the same day.
  overlap,

  /// More than [WeeklyHours.maxRangesPerDay] ranges.
  tooMany,
}

/// The seven days, each with zero (closed all day) to three ranges.
class WeeklyHours {
  WeeklyHours(Map<String, List<HoursRange>> days)
      : days = {
          for (final key in dayKeys)
            key: List<HoursRange>.unmodifiable(days[key] ?? const []),
        };

  /// Monday first, matching `DateTime.weekday - 1`.
  static const dayKeys = ['mon', 'tue', 'wed', 'thu', 'fri', 'sat', 'sun'];
  static const maxRangesPerDay = 3;

  /// What a new schedule starts from: 09:00 – 22:00 every day.
  factory WeeklyHours.defaults() => WeeklyHours({
        for (final key in dayKeys) key: const [HoursRange(540, 1320)],
      });

  final Map<String, List<HoursRange>> days;

  List<HoursRange> operator [](String day) => days[day] ?? const [];

  /// The day key for a [DateTime.weekday] (1 = Monday).
  static String keyForWeekday(int weekday) => dayKeys[(weekday - 1) % 7];

  /// Day keys starting from the locale's first day of the week, where
  /// [firstDayOfWeekIndex] is 0 = Sunday … 6 = Saturday (as in
  /// MaterialLocalizations).
  static List<String> orderedKeys(int firstDayOfWeekIndex) {
    // Sunday (0) is index 6 in [dayKeys].
    final start = (firstDayOfWeekIndex + 6) % 7;
    return [for (var i = 0; i < 7; i++) dayKeys[(start + i) % 7]];
  }

  bool isClosed(String day) => this[day].isEmpty;

  bool get isAlwaysOpen =>
      dayKeys.every((d) => this[d].length == 1 && this[d].first.isAllDay);

  WeeklyHours withDay(String day, List<HoursRange> ranges) =>
      WeeklyHours({...days, day: ranges});

  /// Request body for `hours.weekly`.
  Map<String, dynamic> toJson() => {
        for (final key in dayKeys) key: [for (final r in this[key]) r.toJson()],
      };

  /// Accepts `{mon: [...], …}`; missing days are closed and unusable ranges
  /// are dropped. Null when [json] isn't a map.
  static WeeklyHours? tryParse(Object? json) {
    if (json is! Map) return null;
    return WeeklyHours({
      for (final key in dayKeys)
        key: [
          if (json[key] is List)
            for (final raw in json[key] as List)
              if (HoursRange.tryParse(raw) case final range?) range,
        ],
    });
  }

  /// Maps a 422 field key from the API ("hours.weekly.mon.0.open") to the
  /// key [validate] uses ("mon.0", or "mon" for a day-level error). Null
  /// when the error isn't about a specific day.
  static String? fieldKeyFor(String serverKey) {
    final parts = serverKey.split('.');
    if (parts.length < 3 || parts[0] != 'hours' || parts[1] != 'weekly') {
      return null;
    }
    final day = parts[2];
    if (!dayKeys.contains(day)) return null;
    final index = parts.length > 3 ? int.tryParse(parts[3]) : null;
    return index == null ? day : '$day.$index';
  }

  /// Client-side checks mirroring the API (StoreHours::errors): at most
  /// [maxRangesPerDay] ranges a day, and no two ranges of the same day may
  /// overlap (touching is fine; an overnight range extends past 24:00 on its
  /// own day). As on the server, ranges are swept in opening order and the
  /// later-opening one of an overlapping pair is flagged. A range spilling
  /// into the next day is not checked against that day — the server merges
  /// them into one opening.
  ///
  /// Keys are `"mon"` for a day-level problem and `"mon.1"` for a range;
  /// empty when valid.
  Map<String, HoursIssue> validate() {
    final issues = <String, HoursIssue>{};
    for (final day in dayKeys) {
      final ranges = this[day];
      if (ranges.length > maxRangesPerDay) {
        issues[day] = HoursIssue.tooMany;
        continue;
      }
      final order = [for (var i = 0; i < ranges.length; i++) i]..sort((a, b) {
          final byStart = ranges[a].open.compareTo(ranges[b].open);
          return byStart != 0 ? byStart : a.compareTo(b);
        });
      int? maxEnd;
      for (final i in order) {
        if (maxEnd != null && ranges[i].open < maxEnd) {
          issues['$day.$i'] = HoursIssue.overlap;
        }
        final end = ranges[i].end;
        maxEnd = maxEnd == null || end > maxEnd ? end : maxEnd;
      }
    }
    return issues;
  }

  @override
  bool operator ==(Object other) {
    if (other is! WeeklyHours) return false;
    for (final key in dayKeys) {
      final a = this[key];
      final b = other[key];
      if (a.length != b.length) return false;
      for (var i = 0; i < a.length; i++) {
        if (a[i] != b[i]) return false;
      }
    }
    return true;
  }

  @override
  int get hashCode => Object.hashAll([
        for (final key in dayKeys) Object.hashAll(this[key]),
      ]);
}

/// Opening hours plus the server's live open/closed view of them, read from
/// the onboarding and dashboard payloads.
class StoreHours {
  const StoreHours({
    this.weekly,
    this.timezone,
    this.isOpenNow,
    this.opensAt,
    this.closesAt,
    this.label = '',
    this.canOrder,
  });

  /// Null = hours not set, the store counts as always open.
  final WeeklyHours? weekly;
  final String? timezone;

  /// Null when the server didn't say.
  final bool? isOpenNow;

  /// Next opening, when closed.
  final DateTime? opensAt;

  /// Next closing, when open.
  final DateTime? closesAt;

  /// Server-localized summary; '' when hours aren't set.
  final String label;

  /// Accepting orders and open now.
  final bool? canOrder;

  bool get isSet => weekly != null;

  StoreHours copyWith({WeeklyHours? weekly, bool clearWeekly = false}) =>
      StoreHours(
        weekly: clearWeekly ? null : (weekly ?? this.weekly),
        timezone: timezone,
        isOpenNow: isOpenNow,
        opensAt: opensAt,
        closesAt: closesAt,
        label: label,
        canOrder: canOrder,
      );

  /// Reads `hours`, `is_open_now`, `opens_at`, `closes_at`, `hours_label`
  /// and `can_order` from a seller payload.
  factory StoreHours.fromPayload(Map<String, dynamic> json) {
    final hours = json['hours'];
    WeeklyHours? weekly;
    String? timezone;
    if (hours is Map) {
      if (hours.containsKey('weekly')) {
        weekly = WeeklyHours.tryParse(hours['weekly']);
      } else if (WeeklyHours.dayKeys.any(hours.containsKey)) {
        // Bare `{mon: [...]}` without the wrapper.
        weekly = WeeklyHours.tryParse(hours);
      }
      final tz = '${hours['timezone'] ?? ''}'.trim();
      timezone = tz.isEmpty ? null : tz;
    }
    final label = json['hours_label'];
    return StoreHours(
      weekly: weekly,
      timezone: timezone,
      isOpenNow: parseBool(json['is_open_now']),
      opensAt: _date(json['opens_at']),
      closesAt: _date(json['closes_at']),
      label: label is String ? label.trim() : '',
      canOrder: parseBool(json['can_order']),
    );
  }

  static bool? parseBool(Object? value) {
    if (value == null) return null;
    if (value is bool) return value;
    if (value is num) return value != 0;
    final text = value.toString().toLowerCase();
    if (text == 'true' || text == '1') return true;
    if (text == 'false' || text == '0') return false;
    return null;
  }

  static DateTime? _date(Object? value) {
    if (value is! String || value.trim().isEmpty) return null;
    return DateTime.tryParse(value.trim());
  }
}
