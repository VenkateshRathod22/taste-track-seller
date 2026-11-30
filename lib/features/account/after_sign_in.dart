import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';
import 'package:rapidmart_ui/rapidmart_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/auth/auth_repository.dart';
import '../../core/device/alarm_readiness.dart';
import '../../core/i18n/l10n.dart';
import '../../core/notifications/push_permission_prompt.dart';
import 'data/account_deletion_repository.dart';

bool _offeredThisRun = false;

/// Once the seller reaches the main shell: a deletion still in its grace
/// period is offered for cancelling, then the notification explainer.
Future<void> runAfterSignIn() async {
  final scheduled = Get.isRegistered<AuthRepository>()
      ? Get.find<AuthRepository>().user?.deletionScheduledFor
      : null;
  if (scheduled != null && !_offeredThisRun) {
    _offeredThisRun = true;
    await _offerToKeepAccount(scheduled);
  }
  await PushPermissionPrompt.maybeAsk();
  await _maybeAskBatteryExemption();
}

const _batteryAskedKey = 'alarm_battery_prompt_shown';

/// Android, once per install: ask to exempt the app from battery
/// optimisation, so Doze doesn't hold back new-order pushes while the
/// phone sits idle on the counter. Profile → Order alarm can fix it later.
Future<void> _maybeAskBatteryExemption() async {
  try {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getBool(_batteryAskedKey) ?? false) return;
    final readiness = AlarmReadiness();
    if (!await readiness.needsBatteryExemption()) return;
    await prefs.setBool(_batteryAskedKey, true);
    final context = Get.context;
    if (context == null || !context.mounted) return;
    final choice = await RapidDialog.alert(
      context: context,
      title: l10n.alarmBatteryPromptTitle,
      icon: PhosphorIconsRegular.batteryCharging,
      body: Text(l10n.alarmBatteryPromptBody, style: RapidTextStyles.body),
      primaryLabel: l10n.alarmBatteryPromptAllow,
      linkLabel: l10n.alarmBatteryPromptLater,
    );
    if (choice == 0) await readiness.fix(AlarmReadinessItem.battery);
  } catch (_) {}
}

Future<void> _offerToKeepAccount(DateTime scheduled) async {
  final context = Get.context;
  if (context == null || !context.mounted) return;

  final choice = await RapidDialog.alert(
    context: context,
    title: l10n.accountDeletePromptTitle,
    icon: PhosphorIconsRegular.userMinus,
    body: Text(l10n.accountDeletePromptBody(formatDeletionDate(scheduled)),
        style: RapidTextStyles.body),
    primaryLabel: l10n.accountDeleteKeepButton,
    linkLabel: l10n.accountDeleteContinueButton,
  );
  if (choice != 0) return;

  try {
    await AccountDeletionRepository().cancelDeletion();
    RapidToast.success(l10n.accountDeleteCancelled);
  } catch (error) {
    RapidToast.error(Get.find<AuthRepository>().mapAuthError(error));
  }
}
