import 'package:flutter/material.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/device/alarm_readiness.dart';
import '../../../core/i18n/l10n.dart';
import '../../../core/theme/seller_colors.dart';
import '../../../core/widgets/seller_ui.dart';

/// Order alarm screen: what on this phone could keep the alarm from being
/// heard (notifications off, the alarm channel muted, battery optimisation,
/// full-screen alerts), each with a Fix button. Re-checks when the seller
/// comes back from the settings app. Hidden when everything is fine.
class AlarmReadinessCard extends StatefulWidget {
  const AlarmReadinessCard({super.key, AlarmReadiness? readiness})
      : _readiness = readiness;

  final AlarmReadiness? _readiness;

  @override
  State<AlarmReadinessCard> createState() => _AlarmReadinessCardState();
}

class _AlarmReadinessCardState extends State<AlarmReadinessCard>
    with WidgetsBindingObserver {
  late final AlarmReadiness _readiness = widget._readiness ?? AlarmReadiness();
  AlarmReadinessReport? _report;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _check();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _check();
  }

  Future<void> _check() async {
    final report = await _readiness.check();
    if (mounted) setState(() => _report = report);
  }

  Future<void> _fix(AlarmReadinessItem item) async {
    await _readiness.fix(item);
    await _check();
  }

  @override
  Widget build(BuildContext context) {
    final problems = _report?.problems ?? const [];
    if (problems.isEmpty) return const SizedBox.shrink();
    final t = context.l10n;
    return SellerCard(
      key: const ValueKey('alarm-readiness'),
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.fromLTRB(14, 12, 8, 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              PhosphorIcon(PhosphorIconsFill.warning,
                  size: 18, color: SellerColors.warning),
              const SizedBox(width: 8),
              Expanded(
                child: Text(t.alarmReadyTitle,
                    style: sText(size: 14.5, weight: FontWeight.w800)),
              ),
            ],
          ),
          const SizedBox(height: 4),
          for (final problem in problems)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      switch (problem.item) {
                        AlarmReadinessItem.notifications =>
                          t.alarmReadyNotifications,
                        AlarmReadinessItem.alarmChannel => t.alarmReadyChannel,
                        AlarmReadinessItem.battery => t.alarmReadyBattery,
                        AlarmReadinessItem.fullScreen => t.alarmReadyFullScreen,
                      },
                      style: sText(
                          size: 12.5,
                          weight: FontWeight.w500,
                          color: SellerColors.muted,
                          height: 1.35),
                    ),
                  ),
                  TextButton(
                    onPressed: () => _fix(problem.item),
                    child: Text(t.alarmReadyFix),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
