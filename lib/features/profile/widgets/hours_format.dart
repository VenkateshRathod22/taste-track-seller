import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/models/store_hours.dart';

/// Turns opening hours into seller-facing copy: times follow the device's
/// 12/24-hour setting, weekday names come from intl, and every time is
/// wrapped in an LTR isolate so "09:00 – 22:00" reads correctly inside
/// Arabic text.
class HoursFormat {
  HoursFormat(
    this.t, {
    required this.use24,
    this.firstDayOfWeekIndex = 0,
  });

  factory HoursFormat.of(BuildContext context) => HoursFormat(
        context.l10n,
        use24: MediaQuery.alwaysUse24HourFormatOf(context),
        firstDayOfWeekIndex:
            MaterialLocalizations.of(context).firstDayOfWeekIndex,
      );

  final AppLocalizations t;
  final bool use24;

  /// 0 = Sunday … 6 = Saturday.
  final int firstDayOfWeekIndex;

  String get _locale => t.localeName;

  static String isolate(String text) => '\u2066$text\u2069';

  // Arabic and Urdu (Perso-Arabic punctuation) use the Arabic comma.
  String get listSeparator => Bidi.isRtlLanguage(_locale) ? '، ' : ', ';

  /// Day keys in the locale's week order.
  List<String> get orderedDays => WeeklyHours.orderedKeys(firstDayOfWeekIndex);

  /// 540 → "09:00" / "9:00 AM"; 1440 → "24:00" / "12:00 AM". Not isolated.
  String time(int minutes) {
    if (use24) return HoursRange.formatHm(minutes);
    final m = minutes % 1440;
    return DateFormat.jm(_locale).format(DateTime(2024, 1, 1, m ~/ 60, m % 60));
  }

  /// "09:00 – 22:00", or "18:00 – 02:00 (next day)" for overnight ranges.
  String range(HoursRange r) {
    final core = isolate('${time(r.open)} – ${time(r.close)}');
    return r.isOvernight ? t.hoursRangeNextDay(core) : core;
  }

  String ranges(List<HoursRange> list) {
    if (list.length == 1 && list.first.isAllDay) return t.hoursOpen24;
    return list.map(range).join(listSeparator);
  }

  /// "Monday" / "الاثنين" (or the short form).
  String weekday(String key, {bool short = false}) {
    final index = WeeklyHours.dayKeys.indexOf(key);
    // 1 Jan 2024 was a Monday.
    final date = DateTime(2024, 1, 1 + (index < 0 ? 0 : index));
    return (short ? DateFormat.E(_locale) : DateFormat.EEEE(_locale))
        .format(date);
  }

  /// Store settings row: "Not set · always open", or today's hours plus the
  /// days the store is closed ("Today 09:00 – 22:00 · Closed Sun").
  String summary(StoreHours hours, {DateTime? now}) {
    final weekly = hours.weekly;
    if (weekly == null) return t.hoursSummaryNotSet;
    if (weekly.isAlwaysOpen) return t.hoursSummaryAlwaysOpen;
    final today = WeeklyHours.keyForWeekday((now ?? DateTime.now()).weekday);
    final parts = [
      weekly.isClosed(today)
          ? t.hoursSummaryClosedToday
          : t.hoursSummaryToday(ranges(weekly[today])),
    ];
    final closed = [
      for (final day in orderedDays)
        if (day != today && weekly.isClosed(day)) weekday(day, short: true),
    ];
    if (closed.isNotEmpty) {
      parts.add(t.hoursSummaryClosedDays(closed.join(listSeparator)));
    }
    return parts.join(' · ');
  }

  /// "22:00" today, otherwise "Mon 09:00".
  String moment(DateTime at, {DateTime? now}) {
    final local = at.toLocal();
    final ref = now ?? DateTime.now();
    final clock = isolate(time(local.hour * 60 + local.minute));
    final sameDay = local.year == ref.year &&
        local.month == ref.month &&
        local.day == ref.day;
    if (sameDay) return clock;
    return '${DateFormat.E(_locale).format(local)} $clock';
  }

  /// The dashboard status line: "Open · until 22:00", "Closed · opens Mon
  /// 09:00" or "Paused · not taking new orders". The server's localized
  /// [StoreHours.label] is used as-is when present; the client only builds
  /// the line itself when it's missing.
  StoreStatusLine status(StoreHours hours, {bool? acceptingOrders}) {
    if (acceptingOrders == false) {
      return StoreStatusLine(
        StoreStatusTone.paused,
        t.hoursStatusPaused,
        t.hoursStatusPausedBody,
      );
    }
    final open = hours.isOpenNow ?? (hours.canOrder ?? true);
    final tone = open ? StoreStatusTone.open : StoreStatusTone.closed;
    // The server's label is already the whole line ("Open · until 22:00",
    // "Open 24 hours", "Closed · opens Mon 09:00").
    if (hours.label.isNotEmpty) return StoreStatusLine.split(tone, hours.label);
    if (open) {
      final detail = hours.closesAt != null
          ? t.hoursUntil(moment(hours.closesAt!))
          : (hours.isSet ? '' : t.hoursNoSetHours);
      return StoreStatusLine(tone, t.hoursOpen, detail);
    }
    final detail =
        hours.opensAt != null ? t.hoursOpensAt(moment(hours.opensAt!)) : '';
    return StoreStatusLine(tone, t.hoursClosed, detail);
  }
}

enum StoreStatusTone { open, closed, paused }

class StoreStatusLine {
  const StoreStatusLine(this.tone, this.title, this.detail);

  /// Splits a ready-made "Status · detail" line so the status can be bold.
  factory StoreStatusLine.split(StoreStatusTone tone, String line) {
    const separator = ' · ';
    final at = line.indexOf(separator);
    if (at < 0) return StoreStatusLine(tone, line, '');
    return StoreStatusLine(
        tone, line.substring(0, at), line.substring(at + separator.length));
  }

  final StoreStatusTone tone;
  final String title;
  final String detail;

  String get text => detail.isEmpty ? title : '$title · $detail';
}
