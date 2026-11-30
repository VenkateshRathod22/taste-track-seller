import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';
import 'package:rapidmart_ui/rapidmart_ui.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/widgets/load_error.dart';
import '../../../core/models/store_hours.dart';
import '../../../core/theme/seller_colors.dart';
import '../../../core/widgets/seller_ui.dart';
import '../controllers/opening_hours_controller.dart';
import '../widgets/hours_format.dart';

class OpeningHoursScreen extends GetView<OpeningHoursController> {
  const OpeningHoursScreen({super.key});

  Future<void> _requestBack(BuildContext context) async {
    if (controller.isSaving.value) return;
    if (!controller.isDirty || await _confirmDiscard(context)) Get.back();
  }

  Future<bool> _confirmDiscard(BuildContext context) async {
    final t = context.l10n;
    final discard = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: SellerColors.surface,
        title: Text(t.hoursDiscardTitle,
            style: sText(size: 17, weight: FontWeight.w800)),
        content: Text(
          t.hoursDiscardBody,
          style: sText(
              size: 13.5,
              weight: FontWeight.w500,
              color: SellerColors.muted,
              height: 1.45),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(t.hoursKeepEditing,
                style: sText(size: 14, color: SellerColors.ink)),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(t.hoursDiscard,
                style: sText(
                    size: 14,
                    weight: FontWeight.w800,
                    color: SellerColors.danger)),
          ),
        ],
      ),
    );
    return discard == true;
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return Obx(() {
      // Read so the pop guard rebuilds as edits happen.
      final dirty = controller.isDirty;
      return PopScope(
        canPop: !dirty && !controller.isSaving.value,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) _requestBack(context);
        },
        child: AnnotatedRegion<SystemUiOverlayStyle>(
          value: SellerColors.overlay,
          child: Scaffold(
            backgroundColor: SellerColors.page,
            body: Column(
              children: [
                SellerPageHeader(
                  child: Row(
                    children: [
                      SellerIconBtn(
                        icon: context.isRtl
                            ? PhosphorIconsRegular.arrowRight
                            : PhosphorIconsRegular.arrowLeft,
                        plain: true,
                        onTap: () => _requestBack(context),
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(t.hoursTitle,
                            style: sText(size: 18, weight: FontWeight.w800)),
                      ),
                    ],
                  ),
                ),
                Expanded(child: _body(context)),
                if (!controller.isLoading.value && !controller.loadFailed.value)
                  _footer(context),
              ],
            ),
          ),
        ),
      );
    });
  }

  Widget _body(BuildContext context) {
    final t = context.l10n;
    if (controller.isLoading.value) {
      return Center(
        child: CircularProgressIndicator(color: SellerColors.primary),
      );
    }
    if (controller.loadFailed.value) {
      return LoadErrorPage(onRetry: controller.load);
    }
    final format = HoursFormat.of(context);
    final enabled = controller.enabled.value;
    final week = controller.week.value;
    final zone = controller.timezone;
    // Read here so the Obx above tracks error changes.
    final errors = Map<String, String>.of(controller.errors);
    return ListView(
      padding: const EdgeInsetsDirectional.fromSTEB(20, 8, 20, 24),
      children: [
        _EnableCard(
          enabled: enabled,
          onChanged: controller.isSaving.value ? null : controller.setEnabled,
        ),
        if (enabled) ...[
          if (zone != null && zone.isNotEmpty)
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(4, 12, 4, 0),
              child: Text(
                t.hoursTimezone(HoursFormat.isolate(zone)),
                style: sText(
                    size: 12,
                    weight: FontWeight.w500,
                    color: SellerColors.muted),
              ),
            ),
          const SizedBox(height: 12),
          for (final day in format.orderedDays)
            _DayCard(
              key: ValueKey(day),
              day: day,
              ranges: week[day],
              errors: errors,
              format: format,
              controller: controller,
            ),
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(4, 2, 4, 0),
            child: Text(
              t.hoursMaxRanges(WeeklyHours.maxRangesPerDay),
              style: sText(
                  size: 12, weight: FontWeight.w500, color: SellerColors.muted),
            ),
          ),
        ],
      ],
    );
  }

  Widget _footer(BuildContext context) {
    final t = context.l10n;
    final error = controller.errorMessage.value;
    final saving = controller.isSaving.value;
    return SellerStickyFooter(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (error.isNotEmpty)
            Padding(
              padding: const EdgeInsetsDirectional.only(bottom: 10),
              child: Text(error,
                  style: sText(size: 13, color: SellerColors.danger)),
            ),
          SellerPrimaryBtn(
            label: saving ? t.commonSaving : t.commonSave,
            loading: saving,
            onPressed: () => controller.save(ModalRoute.of(context)),
          ),
        ],
      ),
    );
  }
}

class _EnableCard extends StatelessWidget {
  const _EnableCard({required this.enabled, required this.onChanged});

  final bool enabled;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(14, 12, 10, 12),
      decoration: BoxDecoration(
        color: SellerColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: SellerColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: SellerColors.primarySoft,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: PhosphorIcon(PhosphorIconsRegular.clock,
                  size: 19, color: SellerColors.primaryStrong),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(t.hoursSetSwitch,
                    style: sText(size: 14.5, weight: FontWeight.w700)),
                const SizedBox(height: 2),
                Text(
                  enabled ? t.hoursSetSwitchOn : t.hoursSetSwitchOff,
                  style: sText(
                      size: 12,
                      weight: FontWeight.w500,
                      color: SellerColors.muted),
                ),
              ],
            ),
          ),
          Switch.adaptive(
            value: enabled,
            activeTrackColor: SellerColors.primary,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}

class _DayCard extends StatelessWidget {
  const _DayCard({
    super.key,
    required this.day,
    required this.ranges,
    required this.errors,
    required this.format,
    required this.controller,
  });

  final String day;
  final List<HoursRange> ranges;
  final Map<String, String> errors;
  final HoursFormat format;
  final OpeningHoursController controller;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final open = ranges.isNotEmpty;
    final dayError = errors[day];
    final hasErrors =
        errors.keys.any((key) => key == day || key.startsWith('$day.'));
    final allDay = ranges.length == 1 && ranges.first.isAllDay;
    return Container(
      margin: const EdgeInsetsDirectional.only(bottom: 10),
      padding: const EdgeInsetsDirectional.fromSTEB(14, 10, 10, 12),
      decoration: BoxDecoration(
        color: SellerColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: hasErrors ? SellerColors.danger : SellerColors.border,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(format.weekday(day),
                        style: sText(size: 14.5, weight: FontWeight.w800)),
                    Text(open ? format.ranges(ranges) : t.hoursClosedAllDay,
                        style: sText(
                            size: 12,
                            weight: FontWeight.w500,
                            color: SellerColors.muted)),
                  ],
                ),
              ),
              Text(
                open ? t.hoursOpen : t.hoursClosed,
                style: sText(
                  size: 12.5,
                  weight: FontWeight.w700,
                  color: open ? SellerColors.successInk : SellerColors.muted,
                ),
              ),
              Switch.adaptive(
                value: open,
                activeTrackColor: SellerColors.primary,
                onChanged: (v) => controller.setDayOpen(day, v),
              ),
            ],
          ),
          if (open) ...[
            const SizedBox(height: 4),
            for (var i = 0; i < ranges.length; i++)
              _RangeRow(
                range: ranges[i],
                format: format,
                error: errors['$day.$i'],
                canRemove: true,
                onChanged: (r) => controller.setRange(day, i, r),
                onRemove: () => controller.removeRange(day, i),
              ),
          ],
          if (dayError != null)
            Padding(
              padding: const EdgeInsetsDirectional.only(top: 4),
              child: Text(dayError,
                  style: sText(
                      size: 12,
                      weight: FontWeight.w600,
                      color: SellerColors.danger)),
            ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              if (open &&
                  ranges.length < WeeklyHours.maxRangesPerDay &&
                  !allDay)
                _DayAction(
                  icon: PhosphorIconsBold.plus,
                  label: t.hoursAddRange,
                  onTap: () => controller.addRange(day),
                ),
              if (!allDay)
                _DayAction(
                  icon: PhosphorIconsRegular.sun,
                  label: t.hoursOpen24,
                  onTap: () => controller.setAllDay(day),
                ),
              _DayAction(
                icon: PhosphorIconsRegular.copy,
                label: t.hoursCopyToAll,
                onTap: () {
                  controller.copyToAll(day);
                  RapidToast.success(t.hoursCopiedToAll(format.weekday(day)));
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RangeRow extends StatelessWidget {
  const _RangeRow({
    required this.range,
    required this.format,
    required this.error,
    required this.canRemove,
    required this.onChanged,
    required this.onRemove,
  });

  final HoursRange range;
  final HoursFormat format;
  final String? error;
  final bool canRemove;
  final ValueChanged<HoursRange> onChanged;
  final VoidCallback onRemove;

  Future<int?> _pick(BuildContext context, int minutes) async {
    final picked = await showTimePicker(
      context: context,
      initialTime:
          TimeOfDay(hour: (minutes % 1440) ~/ 60, minute: minutes % 60),
      initialEntryMode: TimePickerEntryMode.dial,
    );
    if (picked == null) return null;
    return picked.hour * 60 + picked.minute;
  }

  Future<void> _pickOpen(BuildContext context) async {
    final value = await _pick(context, range.open);
    if (value != null) onChanged(range.copyWith(open: value));
  }

  Future<void> _pickClose(BuildContext context) async {
    final value = await _pick(context, range.close);
    // Closing at 00:00 means midnight at the end of the day.
    if (value == null) return;
    onChanged(range.copyWith(close: value == 0 ? 1440 : value));
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return Padding(
      padding: const EdgeInsetsDirectional.only(top: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _TimeField(
                  label: t.hoursOpens,
                  value: format.time(range.open),
                  invalid: error != null,
                  onTap: () => _pickOpen(context),
                ),
              ),
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(8, 22, 8, 0),
                child: Text('–',
                    style: sText(size: 15, color: SellerColors.muted)),
              ),
              Expanded(
                child: _TimeField(
                  label: t.hoursCloses,
                  value: format.time(range.close),
                  caption: range.isOvernight ? t.hoursNextDayShort : null,
                  invalid: error != null,
                  onTap: () => _pickClose(context),
                ),
              ),
              if (canRemove)
                Padding(
                  padding: const EdgeInsetsDirectional.only(start: 4, top: 14),
                  child: IconButton(
                    tooltip: t.hoursRemoveRange,
                    onPressed: onRemove,
                    icon: PhosphorIcon(PhosphorIconsRegular.x,
                        size: 18, color: SellerColors.muted),
                  ),
                ),
            ],
          ),
          if (error != null)
            Padding(
              padding: const EdgeInsetsDirectional.only(top: 4),
              child: Text(error!,
                  style: sText(
                      size: 12,
                      weight: FontWeight.w600,
                      color: SellerColors.danger)),
            ),
        ],
      ),
    );
  }
}

class _TimeField extends StatelessWidget {
  const _TimeField({
    required this.label,
    required this.value,
    required this.invalid,
    required this.onTap,
    this.caption,
  });

  final String label;
  final String value;
  final String? caption;
  final bool invalid;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: '$label $value${caption == null ? '' : ' ($caption)'}',
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 2, bottom: 4),
            child: Text(label,
                style: sText(
                    size: 11.5,
                    weight: FontWeight.w700,
                    color: SellerColors.muted)),
          ),
          Material(
            color: SellerColors.field,
            borderRadius: BorderRadius.circular(12),
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(12),
              child: Container(
                padding: const EdgeInsetsDirectional.symmetric(
                    horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: invalid ? SellerColors.danger : SellerColors.border,
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            value,
                            textDirection: TextDirection.ltr,
                            style: sText(size: 15, weight: FontWeight.w700),
                          ),
                          if (caption != null)
                            Text(caption!,
                                style: sText(
                                    size: 11,
                                    weight: FontWeight.w600,
                                    color: SellerColors.warning)),
                        ],
                      ),
                    ),
                    PhosphorIcon(PhosphorIconsRegular.caretDown,
                        size: 14, color: SellerColors.muted),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DayAction extends StatelessWidget {
  const _DayAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: SellerColors.field,
      borderRadius: BorderRadius.circular(999),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: Padding(
          padding: const EdgeInsetsDirectional.symmetric(
              horizontal: 11, vertical: 7),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              PhosphorIcon(icon, size: 13, color: SellerColors.primaryStrong),
              const SizedBox(width: 5),
              Flexible(
                child: Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  style: sText(
                      size: 12,
                      weight: FontWeight.w700,
                      color: SellerColors.primaryStrong),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
