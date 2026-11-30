import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rapidmart_ui/rapidmart_ui.dart';

import '../../../core/auth/auth_repository.dart';
import '../../../core/i18n/l10n.dart';
import '../../../core/models/store_hours.dart';
import '../../../core/navigation/app_nav.dart';
import '../../../core/network/api_exception.dart';
import '../../dashboard/controllers/dashboard_controller.dart';

/// Edits the store's weekly opening hours and saves them on their own
/// (PATCH /api/seller/store with just `hours`).
///
/// Route argument: the current [StoreHours] (optional — loaded otherwise).
/// Pops with the saved [StoreHours].
class OpeningHoursController extends GetxController {
  OpeningHoursController({StoreHours? initial}) : _initial = initial;

  final StoreHours? _initial;

  final isLoading = false.obs;
  final loadFailed = false.obs;
  final isSaving = false.obs;

  /// Load failure, or a save error that isn't about one day.
  final errorMessage = ''.obs;

  /// "Set opening hours": off = not set, always open.
  final enabled = false.obs;
  final week = Rx<WeeklyHours>(WeeklyHours.defaults());

  /// Inline errors keyed like [WeeklyHours.validate]: "mon" or "mon.0".
  final errors = <String, String>{}.obs;

  String? timezone;

  /// Last saved state, to know whether leaving loses anything.
  final _savedEnabled = false.obs;
  final _savedWeek = Rxn<WeeklyHours>();

  /// Ranges a day had before it was switched to closed, restored when it's
  /// switched back on.
  final Map<String, List<HoursRange>> _closedCache = {};

  /// Validate as the seller edits once a save has been tried.
  bool _liveValidation = false;

  AuthRepository get _auth => Get.find<AuthRepository>();

  bool get isDirty {
    if (enabled.value != _savedEnabled.value) return true;
    if (!enabled.value) return false;
    return week.value != _savedWeek.value;
  }

  @override
  void onInit() {
    super.onInit();
    final args = _initial ?? Get.arguments;
    if (args is StoreHours) {
      _apply(args);
    } else {
      load();
    }
  }

  Future<void> load() async {
    isLoading.value = true;
    loadFailed.value = false;
    errorMessage.value = '';
    try {
      final onboarding = await _auth.fetchOnboarding();
      _apply(onboarding.hours);
    } catch (e) {
      loadFailed.value = true;
      errorMessage.value = friendlyError(e);
    } finally {
      isLoading.value = false;
    }
  }

  void _apply(StoreHours hours) {
    timezone = hours.timezone;
    final weekly = hours.weekly;
    _savedEnabled.value = weekly != null;
    _savedWeek.value = weekly;
    enabled.value = weekly != null;
    week.value = weekly ?? WeeklyHours.defaults();
    errors.clear();
    _liveValidation = false;
  }

  // ---- Editing ------------------------------------------------------------

  void setEnabled(bool value) {
    enabled.value = value;
    errorMessage.value = '';
    _afterEdit();
  }

  void setDayOpen(String day, bool open) {
    final current = week.value[day];
    if (open) {
      final restored = _closedCache.remove(day);
      _setDay(day, restored ?? const [HoursRange(540, 1320)]); // 09:00 – 22:00
    } else {
      if (current.isNotEmpty) _closedCache[day] = current;
      _setDay(day, const []);
    }
  }

  void setRange(String day, int index, HoursRange range) {
    final ranges = [...week.value[day]];
    if (index < 0 || index >= ranges.length) return;
    ranges[index] = range;
    _setDay(day, ranges);
  }

  /// Adds a range after the day's last one (a two-hour slot an hour later).
  void addRange(String day) {
    final ranges = [...week.value[day]];
    if (ranges.length >= WeeklyHours.maxRangesPerDay) return;
    if (ranges.isEmpty) {
      ranges.add(const HoursRange(540, 1320));
    } else {
      final last = ranges.last;
      final after = last.isOvernight ? last.open : last.close;
      final open = (after + 60).clamp(0, 22 * 60);
      final close = (open + 120).clamp(open + 30, 1440);
      ranges.add(HoursRange(open, close));
    }
    _setDay(day, ranges);
  }

  void removeRange(String day, int index) {
    final ranges = [...week.value[day]];
    if (index < 0 || index >= ranges.length) return;
    ranges.removeAt(index);
    _setDay(day, ranges);
  }

  void setAllDay(String day) => _setDay(day, const [HoursRange.allDay]);

  /// Applies [day]'s ranges to every day.
  void copyToAll(String day) {
    final ranges = week.value[day];
    week.value = WeeklyHours({
      for (final key in WeeklyHours.dayKeys) key: ranges,
    });
    _closedCache.clear();
    errors.clear();
    _afterEdit();
  }

  void _setDay(String day, List<HoursRange> ranges) {
    week.value = week.value.withDay(day, ranges);
    // A server error for this day no longer matches what's on screen.
    errors.removeWhere((key, _) => key == day || key.startsWith('$day.'));
    _afterEdit();
  }

  void _afterEdit() {
    if (_liveValidation) _validate();
  }

  /// Runs the client checks; true when the week is valid.
  bool _validate() {
    final issues = week.value.validate();
    errors.assignAll({
      for (final entry in issues.entries) entry.key: issueText(entry.value),
    });
    return issues.isEmpty;
  }

  static String issueText(HoursIssue issue) => switch (issue) {
        HoursIssue.overlap => l10n.hoursErrOverlap,
        HoursIssue.tooMany => l10n.hoursErrTooMany(WeeklyHours.maxRangesPerDay),
      };

  // ---- Saving -------------------------------------------------------------

  /// [route] is the editor's own route, closed with the saved hours.
  Future<void> save([Route<Object?>? route]) async {
    if (isSaving.value) return;
    errorMessage.value = '';
    if (enabled.value) {
      _liveValidation = true;
      if (!_validate()) {
        errorMessage.value = l10n.hoursFixErrors;
        return;
      }
    } else {
      errors.clear();
    }
    isSaving.value = true;
    try {
      final updated = await _auth.updateStore({
        'hours': enabled.value ? {'weekly': week.value.toJson()} : null,
      });
      final saved = enabled.value
          ? updated.hours.copyWith(weekly: updated.hours.weekly ?? week.value)
          : updated.hours.copyWith(clearWeekly: true);
      _savedEnabled.value = enabled.value;
      _savedWeek.value = enabled.value ? week.value : null;
      if (Get.isRegistered<DashboardController>()) {
        Get.find<DashboardController>().loadData();
      }
      AppNav.closeRoute(route, saved);
      RapidToast.success(l10n.hoursSaved);
    } on ApiException catch (e) {
      _applyServerErrors(e);
    } catch (e) {
      errorMessage.value = friendlyError(e);
    } finally {
      isSaving.value = false;
    }
  }

  void _applyServerErrors(ApiException e) {
    final fields = e.fieldErrors ?? const <String, List<String>>{};
    final mapped = <String, String>{};
    String? general;
    for (final entry in fields.entries) {
      final message = entry.value.firstOrNull ?? '';
      if (message.isEmpty) continue;
      final key = WeeklyHours.fieldKeyFor(entry.key);
      if (key != null) {
        mapped.putIfAbsent(key, () => message);
      } else {
        general ??= message;
      }
    }
    errors.assignAll(mapped);
    if (general != null) {
      errorMessage.value = general;
    } else if (mapped.isNotEmpty) {
      errorMessage.value = l10n.hoursFixErrors;
    } else {
      errorMessage.value = friendlyError(e);
    }
  }
}
