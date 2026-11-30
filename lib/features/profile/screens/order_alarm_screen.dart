import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/alarm/alarm_settings.dart';
import '../../../core/alarm/order_alarm_service.dart';
import '../../../core/i18n/l10n.dart';
import '../../../core/theme/seller_colors.dart';
import '../../../core/widgets/seller_ui.dart';
import '../widgets/alarm_readiness_card.dart';

/// Profile → Order alarm: on/off, sound, volume, vibration and keeping the
/// screen awake while the store is open.
class OrderAlarmScreen extends StatelessWidget {
  const OrderAlarmScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final service = Get.find<OrderAlarmService>();
    final t = context.l10n;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SellerColors.overlay,
      child: Scaffold(
        backgroundColor: SellerColors.page,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SellerPageHeader(
              leading: SellerIconBtn(
                icon: context.isRtl
                    ? PhosphorIconsRegular.arrowRight
                    : PhosphorIconsRegular.arrowLeft,
                plain: true,
                onTap: Get.back,
              ),
              title: t.alarmSettingsTitle,
            ),
            Expanded(
              child: Obx(() {
                final s = service.settings.value;
                void save(AlarmSettings next) => service.updateSettings(next);
                return ListView(
                  padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
                  children: [
                    Text(
                      t.alarmSettingsIntro,
                      style: sText(
                          size: 13,
                          weight: FontWeight.w500,
                          color: SellerColors.muted,
                          height: 1.4),
                    ),
                    const SizedBox(height: 14),
                    if (s.enabled) const AlarmReadinessCard(),
                    _switchCard(
                      icon: PhosphorIconsRegular.bellRinging,
                      title: t.alarmSettingsEnabled,
                      body: t.alarmSettingsEnabledBody,
                      value: s.enabled,
                      onChanged: (v) => save(s.copyWith(enabled: v)),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(2, 18, 2, 8),
                      child: Text(
                        t.alarmSettingsSound,
                        style: sText(
                            size: 12,
                            weight: FontWeight.w700,
                            color: SellerColors.muted),
                      ),
                    ),
                    SellerCard(
                      margin: EdgeInsets.zero,
                      child: Column(
                        children: [
                          for (final sound in AlarmSound.values) ...[
                            if (sound != AlarmSound.values.first)
                              Divider(height: 1, color: SellerColors.border),
                            InkWell(
                              onTap: () => save(s.copyWith(sound: sound)),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 14, vertical: 12),
                                child: Row(
                                  children: [
                                    PhosphorIcon(
                                      s.sound == sound
                                          ? PhosphorIconsFill.radioButton
                                          : PhosphorIconsRegular.circle,
                                      size: 20,
                                      color: s.sound == sound
                                          ? SellerColors.primary
                                          : SellerColors.muted,
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Text(
                                        sound == AlarmSound.bell
                                            ? t.alarmSoundBell
                                            : t.alarmSoundChime,
                                        style: sText(
                                            size: 14.5,
                                            weight: FontWeight.w600),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    SellerCard(
                      margin: EdgeInsets.zero,
                      padding: const EdgeInsets.fromLTRB(14, 12, 10, 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              PhosphorIcon(PhosphorIconsRegular.speakerHigh,
                                  size: 20, color: SellerColors.ink),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(t.alarmSettingsVolume,
                                    style: sText(
                                        size: 14.5, weight: FontWeight.w600)),
                              ),
                              TextButton.icon(
                                onPressed: service.preview,
                                icon: const PhosphorIcon(
                                    PhosphorIconsRegular.play,
                                    size: 16),
                                label: Text(t.alarmSettingsTest),
                              ),
                            ],
                          ),
                          Slider(
                            value: s.volume,
                            min: 0.2,
                            max: 1.0,
                            divisions: 8,
                            activeColor: SellerColors.primary,
                            label: '${(s.volume * 100).round()}%',
                            onChanged: (v) =>
                                service.settings.value = s.copyWith(volume: v),
                            onChangeEnd: (v) => save(s.copyWith(volume: v)),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    _switchCard(
                      icon: PhosphorIconsRegular.vibrate,
                      title: t.alarmSettingsVibrate,
                      value: s.vibrate,
                      onChanged: (v) => save(s.copyWith(vibrate: v)),
                    ),
                    const SizedBox(height: 14),
                    _switchCard(
                      icon: PhosphorIconsRegular.sun,
                      title: t.alarmSettingsKeepAwake,
                      body: t.alarmSettingsKeepAwakeBody,
                      value: s.keepAwake,
                      onChanged: (v) => save(s.copyWith(keepAwake: v)),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      defaultTargetPlatform == TargetPlatform.iOS
                          ? t.alarmBackgroundNoteIos
                          : t.alarmBackgroundNoteAndroid,
                      style: sText(
                          size: 12,
                          weight: FontWeight.w500,
                          color: SellerColors.muted,
                          height: 1.4),
                    ),
                  ],
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _switchCard({
    required IconData icon,
    required String title,
    String? body,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return SellerCard(
      margin: EdgeInsets.zero,
      padding: const EdgeInsetsDirectional.fromSTEB(14, 12, 8, 12),
      child: Row(
        children: [
          PhosphorIcon(icon, size: 20, color: SellerColors.ink),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: sText(size: 14.5, weight: FontWeight.w600)),
                if (body != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    body,
                    style: sText(
                        size: 12,
                        weight: FontWeight.w500,
                        color: SellerColors.muted,
                        height: 1.35),
                  ),
                ],
              ],
            ),
          ),
          Switch.adaptive(
            value: value,
            onChanged: onChanged,
            activeTrackColor: SellerColors.primary,
          ),
        ],
      ),
    );
  }
}
