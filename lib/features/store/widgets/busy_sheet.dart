import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';
import 'package:rapidmart_ui/rapidmart_ui.dart';

import '../../../core/data/store_repository.dart';
import '../../../core/i18n/l10n.dart';
import '../../../core/models/store_status.dart';
import '../../../core/theme/seller_colors.dart';
import '../../../core/widgets/seller_ui.dart';
import '../../dashboard/controllers/dashboard_controller.dart';
import '../../profile/widgets/hours_format.dart';

/// The dashboard's one-tap "Busy" sheet: pause new orders for a while (they
/// come back by themselves) or add prep time.
Future<void> showBusySheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: SellerColors.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (_) => const SafeArea(top: false, child: _BusySheet()),
  );
}

class _BusySheet extends StatelessWidget {
  const _BusySheet();

  Future<void> _run(BuildContext context,
      Future<StoreLiveStatus> Function(StoreRepository repo) action,
      {bool close = true}) async {
    final controller = Get.find<DashboardController>();
    final navigator = Navigator.of(context);
    final error = await controller.updateStore(action);
    if (error != null) {
      RapidToast.error(error);
      return;
    }
    if (close && navigator.canPop()) navigator.pop();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final format = HoursFormat.of(context);
    return GetBuilder<DashboardController>(builder: (c) {
      final status = c.storeStatus;
      final now = DateTime.now();
      final paused = status.isPausedAt(now);
      final busy = status.isBusyAt(now);
      final switchOff = status.isAcceptingOrders == false;
      return Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 38,
                height: 4,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: SellerColors.border,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            Text(t.busyTitle, style: sText(size: 18, weight: FontWeight.w800)),
            const SizedBox(height: 4),
            Text(t.busyBody,
                style: sText(size: 13, color: SellerColors.muted, height: 1.4)),
            const SizedBox(height: 16),
            if (switchOff)
              _note(PhosphorIconsRegular.pause, t.busySwitchOff)
            else if (paused) ...[
              _note(PhosphorIconsFill.pauseCircle,
                  t.busyPausedUntil(format.moment(status.pausedUntil!))),
              const SizedBox(height: 10),
              SellerPrimaryBtn(
                label: t.busyResumeNow,
                icon: PhosphorIconsBold.play,
                loading: c.isUpdatingStore,
                onPressed: () => _run(context, (r) => r.resume()),
              ),
            ] else ...[
              Text(t.busyPauseHeader,
                  style: sText(
                      size: 13,
                      weight: FontWeight.w700,
                      color: SellerColors.muted)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final minutes in const [15, 30, 60])
                    _chip(t.busyPauseMinutes(minutes), c.isUpdatingStore,
                        () => _run(context, (r) => r.pause(minutes: minutes))),
                  _chip(
                      t.busyPauseTomorrow,
                      c.isUpdatingStore,
                      () => _run(
                          context, (r) => r.pause(untilNextOpening: true))),
                ],
              ),
            ],
            const SizedBox(height: 18),
            Divider(height: 1, color: SellerColors.border),
            const SizedBox(height: 14),
            Row(
              children: [
                PhosphorIcon(PhosphorIconsRegular.timer,
                    size: 20, color: SellerColors.ink),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(t.busyPrepTitle,
                          style: sText(size: 14, weight: FontWeight.w700)),
                      Text(
                        busy
                            ? t.busyPrepActive(status.busyExtraMinutes ?? 0,
                                format.moment(status.busyUntil!))
                            : t.busyPrepBody,
                        style: sText(
                            size: 12, color: SellerColors.muted, height: 1.35),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                SellerPrimaryBtn(
                  label: busy ? t.busyPrepEnd : t.busyPrepStart,
                  small: true,
                  expand: false,
                  ghost: busy,
                  loading: c.isUpdatingStore,
                  onPressed: () => _run(
                    context,
                    (r) => busy
                        ? r.clearBusy()
                        : r.busy(extraMinutes: 15, durationMinutes: 60),
                    close: false,
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    });
  }

  Widget _note(IconData icon, String text) => Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: SellerColors.warningSoft,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            PhosphorIcon(icon, size: 18, color: SellerColors.warning),
            const SizedBox(width: 10),
            Expanded(
              child: Text(text,
                  style: sText(
                      size: 13,
                      weight: FontWeight.w700,
                      color: SellerColors.warning)),
            ),
          ],
        ),
      );

  Widget _chip(String label, bool busy, VoidCallback onTap) => SellerTabChip(
        label: label,
        active: false,
        onTap: busy ? () {} : onTap,
      );
}
