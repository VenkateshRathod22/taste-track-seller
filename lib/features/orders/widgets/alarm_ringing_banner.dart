import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/alarm/order_alarm_service.dart';
import '../../../core/i18n/l10n.dart';
import '../../../core/theme/seller_colors.dart';
import '../../../core/widgets/seller_ui.dart';

/// On an open order while other new orders still ring: the alarm card has
/// stepped aside, so this strip says how many are waiting and lets the
/// seller see them (the card) or silence the alarm.
class AlarmRingingBanner extends StatelessWidget {
  const AlarmRingingBanner({super.key, required this.viewingOrderId});

  final int viewingOrderId;

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<OrderAlarmService>()) return const SizedBox.shrink();
    final alarm = Get.find<OrderAlarmService>();
    final t = context.l10n;
    return Obx(() {
      final count = alarm.ringingCount.value;
      if (count == 0) return const SizedBox.shrink();
      return Container(
        key: const ValueKey('alarm-ringing-banner'),
        margin: const EdgeInsets.fromLTRB(20, 4, 20, 12),
        padding: const EdgeInsets.fromLTRB(14, 10, 8, 10),
        decoration: BoxDecoration(
          color: SellerColors.primarySoft,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            PhosphorIcon(PhosphorIconsFill.bellRinging,
                size: 18, color: SellerColors.primary),
            const SizedBox(width: 10),
            Expanded(
              child: Text(t.alarmMoreWaiting(count),
                  style: sText(size: 13, weight: FontWeight.w700)),
            ),
            TextButton(
              onPressed: () => alarm.leaveOrder(viewingOrderId),
              child: Text(t.alarmShow),
            ),
            IconButton(
              tooltip: t.alarmSilence,
              onPressed: alarm.silence,
              icon: PhosphorIcon(PhosphorIconsBold.speakerSlash,
                  size: 18, color: SellerColors.ink),
            ),
          ],
        ),
      );
    });
  }
}
