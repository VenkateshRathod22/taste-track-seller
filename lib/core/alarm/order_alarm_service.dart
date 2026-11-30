import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../i18n/l10n.dart';
import '../models/seller_order.dart';
import '../navigation/app_nav.dart';
import '../navigation/shell_presence.dart';
import '../routes/app_routes.dart';
import '../theme/seller_colors.dart';
import '../widgets/seller_ui.dart';
import 'alarm_settings.dart';
import 'background_alarm.dart';
import 'order_alarm_machine.dart';

/// The loud new-order alarm.
///
/// While any new order is unhandled ([OrderAlarmMachine]) it loops the
/// chosen sound at alarm volume, vibrates and shows a full-screen card over
/// whatever the seller is doing, until each order is accepted, rejected,
/// opened, taken elsewhere, or the seller taps Silence.
///
/// Inputs (all safe to call from anywhere, any number of times):
///  * [onPushedOrder] — a new-order push or realtime event;
///  * [onOrderTaken] — the order no longer waits for this shop (accepted or
///    rejected on another device, cancelled, timed out);
///  * [syncPending] — the New tab's list (polling / refresh);
///  * [viewOrder] / [leaveOrder] — an order's detail page opens / closes.
///
/// The card lists every ringing order. Opening one closes the card while
/// the seller looks at it; it comes back when they leave the order if
/// others still ring (or at once if a brand new order arrives). Back on the
/// card means Silence. The card is one tracked route: it is removed by
/// identity, never by popping whatever is on top.
///
/// In the background the in-app sound stops and, on Android, an insistent
/// full-screen notification takes over ([BackgroundOrderAlarm]).
///
/// Also owns "keep the screen awake while the store is open".
class OrderAlarmService extends GetxService with WidgetsBindingObserver {
  OrderAlarmService(this._prefs, {this.platformEffects = true});

  final SharedPreferences _prefs;

  /// False in widget tests: no audio, wakelock or OS notifications.
  final bool platformEffects;

  final machine = OrderAlarmMachine();

  final settings = const AlarmSettings().obs;

  /// Orders ringing right now (drives the overlay).
  final ringingCount = 0.obs;

  /// Ringing order ids, newest first (the card's list).
  final ringingIds = <int>[].obs;

  /// What the app knows about waiting orders (from the New tab), so the
  /// card can show their number, items and total.
  final orderDetails = <int, SellerOrder>{}.obs;

  /// Loads the New tab, for a pushed order the card knows nothing about
  /// yet. Set by the orders controller.
  Future<void> Function()? detailsLoader;

  AudioPlayer? _player;
  Timer? _buzz;
  bool _playing = false;
  bool _wakeForStore = false;
  bool _foreground = true;

  Route<void>? _cardRoute;
  bool _cardSyncScheduled = false;

  /// The card's route, while it is on the navigator (tests).
  @visibleForTesting
  Route<void>? get cardRoute => _cardRoute;

  @override
  void onInit() {
    super.onInit();
    settings.value = AlarmSettings.read(_prefs);
    machine.enabled = settings.value.enabled;
    WidgetsBinding.instance.addObserver(this);
    ShellPresence.addListener(_onShellUp);
  }

  @override
  void onClose() {
    WidgetsBinding.instance.removeObserver(this);
    ShellPresence.removeListener(_onShellUp);
    _stopPlayback();
    _player?.dispose();
    super.onClose();
  }

  // ---------------------------------------------------------------- input

  /// A new-order push (or realtime event) arrived.
  void onPushedOrder(int orderId) {
    if (machine.add(orderId)) {
      _apply();
      if (!orderDetails.containsKey(orderId)) detailsLoader?.call();
    }
  }

  /// The order no longer waits for this shop: accepted or rejected on
  /// another device, cancelled, or timed out (`order_taken` /
  /// `order_closed` push, realtime status change). It stops ringing here.
  void onOrderTaken(int orderId) {
    machine.close(orderId);
    orderDetails.remove(orderId);
    _apply();
  }

  /// Same as [onOrderTaken].
  void onOrderClosed(int orderId) => onOrderTaken(orderId);

  /// The New tab's current orders. [complete] false when it is only the
  /// first page. [orders] give the card something to show.
  void syncPending(Iterable<int> pendingIds,
      {bool complete = true, Iterable<SellerOrder> orders = const []}) {
    final pending = pendingIds.toSet();
    machine.sync(pending, complete: complete);
    for (final order in orders) {
      if (pending.contains(order.id)) orderDetails[order.id] = order;
    }
    if (complete) orderDetails.removeWhere((id, _) => !pending.contains(id));
    _apply();
  }

  /// The seller opened, accepted or rejected the order.
  void acknowledge(int orderId) {
    machine.acknowledge(orderId);
    _apply();
  }

  /// An order's detail page opened: that order stops ringing and the card
  /// steps aside until [leaveOrder].
  void viewOrder(int orderId) {
    machine.view(orderId);
    _apply();
  }

  /// The detail page of [orderId] closed (or the seller asked to see the
  /// card again): anything still ringing shows the card.
  void leaveOrder(int orderId) {
    machine.stopViewing(orderId);
    _apply();
  }

  void silence() {
    machine.silenceAll();
    _apply();
  }

  /// Signed out: stop and forget.
  void reset() {
    machine.reset();
    orderDetails.clear();
    _apply();
    _setWakelock(false);
    if (platformEffects) {
      BackgroundOrderAlarm.clear(FlutterLocalNotificationsPlugin()).ignore();
    }
  }

  /// App start / back in front: the background notification (Android)
  /// stops and the in-app alarm takes over. Orders closed elsewhere
  /// meanwhile don't ring; ones that rang in the background ring here until
  /// the New tab confirms them.
  Future<void> takeOverBackground() async {
    if (!platformEffects) return;
    final handed =
        await BackgroundOrderAlarm.takeOver(FlutterLocalNotificationsPlugin());
    for (final id in handed.closed) {
      machine.close(id);
      orderDetails.remove(id);
    }
    if (settings.value.enabled) {
      for (final id in handed.ringing.difference(handed.closed)) {
        machine.add(id);
      }
    }
    _apply();
  }

  Future<void> updateSettings(AlarmSettings next) async {
    settings.value = next;
    machine.enabled = next.enabled;
    await next.write(_prefs);
    if (_playing) {
      // Restart so a new sound or volume takes effect immediately.
      await _stopPlayback();
    }
    _apply();
    _refreshWakelock();
  }

  /// Plays the chosen sound once (settings screen preview).
  Future<void> preview() async {
    if (!platformEffects) return;
    final player = _player ??= AudioPlayer();
    try {
      await player.stop();
      await player.setAudioContext(_audioContext());
      await player.setReleaseMode(ReleaseMode.stop);
      await player.setVolume(settings.value.volume);
      await player.play(AssetSource(settings.value.sound.asset));
    } catch (_) {}
  }

  // ------------------------------------------------------------ lifecycle

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        if (_foreground) return;
        _foreground = true;
        takeOverBackground();
        _apply();
      case AppLifecycleState.paused:
      case AppLifecycleState.hidden:
      case AppLifecycleState.detached:
        if (!_foreground) return;
        _foreground = false;
        // The looping player would keep going in the pocket with no way
        // to stop it; the OS notification (with its own timeout and the
        // "order taken" pushes) carries on instead.
        _stopPlayback();
        if (machine.isRinging && platformEffects) {
          BackgroundOrderAlarm.handOver(
                  FlutterLocalNotificationsPlugin(), machine.ringingIds)
              .ignore();
        }
      case AppLifecycleState.inactive:
        break;
    }
  }

  // ------------------------------------------------------------ wakelock

  /// Called by the shell with the store's live state: the screen stays on
  /// while the setting is on, the app is in front and the store is open.
  void syncKeepAwake({required bool foreground, required bool storeOpen}) {
    _wakeForStore = foreground && storeOpen && settings.value.keepAwake;
    _refreshWakelock();
  }

  void _refreshWakelock() =>
      _setWakelock(_wakeForStore || (machine.isRinging && _foreground));

  void _setWakelock(bool on) {
    if (!platformEffects) return;
    try {
      WakelockPlus.toggle(enable: on).catchError((_) {});
    } catch (_) {}
  }

  // --------------------------------------------------------------- output

  bool _applyQueued = false;

  void _apply() {
    // Inputs also come from widget lifecycles (a detail page's controller
    // is created while its route builds, and closed while it's torn down):
    // updating the card's observables then would rebuild widgets in the
    // middle of a build. Finish the frame's work first.
    if (SchedulerBinding.instance.schedulerPhase ==
        SchedulerPhase.persistentCallbacks) {
      if (!_applyQueued) {
        _applyQueued = true;
        scheduleMicrotask(() {
          _applyQueued = false;
          _apply();
        });
      }
      return;
    }
    final ringing = machine.isRinging;
    ringingCount.value = ringing ? machine.ringingCount : 0;
    final ids = ringing ? machine.ringingNewestFirst : const <int>[];
    if (!listEquals(ids, ringingIds)) ringingIds.assignAll(ids);
    if (ringing && _foreground) {
      _startPlayback();
    } else {
      _stopPlayback();
    }
    _scheduleCardSync();
    _refreshWakelock();
  }

  AudioContext _audioContext() => AudioContext(
        android: const AudioContextAndroid(
          usageType: AndroidUsageType.alarm,
          contentType: AndroidContentType.sonification,
          audioFocus: AndroidAudioFocus.gainTransientMayDuck,
          stayAwake: true,
        ),
        iOS: AudioContextIOS(
          category: AVAudioSessionCategory.playback,
          options: const {AVAudioSessionOptions.duckOthers},
        ),
      );

  Future<void> _startPlayback() async {
    if (_playing) return;
    _playing = true;
    final current = settings.value;
    if (platformEffects) {
      final player = _player ??= AudioPlayer();
      try {
        await player.setAudioContext(_audioContext());
        await player.setReleaseMode(ReleaseMode.loop);
        await player.setVolume(current.volume);
        await player.play(AssetSource(current.sound.asset));
      } catch (_) {
        // No audio (a missing asset…): vibration and the card still work.
      }
    }
    if (current.vibrate && platformEffects) {
      _buzz?.cancel();
      HapticFeedback.vibrate();
      _buzz = Timer.periodic(const Duration(milliseconds: 1400), (_) {
        HapticFeedback.vibrate();
      });
    }
  }

  Future<void> _stopPlayback() async {
    _buzz?.cancel();
    _buzz = null;
    if (!_playing) return;
    _playing = false;
    try {
      await _player?.stop();
    } catch (_) {}
  }

  // ----------------------------------------------------------------- card

  void _onShellUp() => _scheduleCardSync();

  /// Card changes wait for the end of the frame: inputs can arrive while a
  /// route is being built (a detail page's controller), when the navigator
  /// can't be touched.
  void _scheduleCardSync() {
    if (_cardSyncScheduled) return;
    _cardSyncScheduled = true;
    final binding = WidgetsBinding.instance;
    binding.addPostFrameCallback((_) {
      _cardSyncScheduled = false;
      _syncCard();
    });
    binding.scheduleFrame();
  }

  void _syncCard() {
    if (machine.showsCard) {
      _showCard();
    } else {
      _closeCard();
    }
  }

  /// The full-screen "New order" card, over any page of the shell
  /// (including Profile → Documents), never over sign-in or onboarding.
  void _showCard() {
    if (_cardRoute != null) return;
    final navigator = Get.key.currentState;
    if (navigator == null || !ShellPresence.isUp) return;
    final route = RawDialogRoute<void>(
      barrierDismissible: false,
      barrierColor: const Color(0xCC000000),
      pageBuilder: (_, __, ___) => _AlarmOverlay(service: this),
    );
    _cardRoute = route;
    navigator.push(route).whenComplete(() {
      // Closed by [_closeCard]: nothing to do.
      if (!identical(_cardRoute, route)) return;
      // Popped by something else (a Get.back() meant for the page below):
      // orders still ringing put it back.
      _cardRoute = null;
      if (machine.showsCard) _scheduleCardSync();
    });
  }

  void _closeCard() {
    final route = _cardRoute;
    if (route == null) return;
    _cardRoute = null;
    final navigator = route.navigator;
    if (navigator == null || !route.isActive) return;
    if (route.isCurrent) {
      navigator.pop();
    } else {
      navigator.removeRoute(route);
    }
  }

  /// A row (or the single order) on the card: stops its alarm and opens it.
  void openOrder(int orderId) {
    viewOrder(orderId);
    if (Get.currentRoute != AppRoutes.orderDetailWithId('$orderId')) {
      AppNav.toOrderDetail('$orderId');
    }
  }

  /// "Open order" with one order ringing (the newest otherwise).
  void openNewest() {
    final id = machine.newestRinging;
    if (id != null) openOrder(id);
  }
}

class _AlarmOverlay extends StatelessWidget {
  const _AlarmOverlay({required this.service});

  final OrderAlarmService service;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return PopScope(
      canPop: false,
      // Back on the card = Silence: the orders stay in the New tab.
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) service.silence();
      },
      child: Material(
        color: Colors.transparent,
        child: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Obx(() {
                final ids = service.ringingIds.toList();
                final details = Map.of(service.orderDetails);
                final count = ids.length;
                return Container(
                  width: double.infinity,
                  constraints: BoxConstraints(
                      maxHeight: MediaQuery.sizeOf(context).height * 0.85),
                  padding: const EdgeInsets.fromLTRB(22, 28, 22, 20),
                  decoration: BoxDecoration(
                    color: SellerColors.surface,
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 76,
                        height: 76,
                        decoration: BoxDecoration(
                          color: SellerColors.primarySoft,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: PhosphorIcon(PhosphorIconsFill.bellRinging,
                              size: 38, color: SellerColors.primary),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        count > 1
                            ? t.alarmNewOrdersTitle(count)
                            : t.alarmNewOrderTitle,
                        textAlign: TextAlign.center,
                        style: sText(size: 22, weight: FontWeight.w800),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        t.alarmBody,
                        textAlign: TextAlign.center,
                        style: sText(
                            size: 14,
                            weight: FontWeight.w500,
                            color: SellerColors.muted,
                            height: 1.4),
                      ),
                      const SizedBox(height: 16),
                      if (count == 1) ...[
                        if (details[ids.first] != null)
                          _AlarmOrderRow(order: details[ids.first]!),
                        const SizedBox(height: 6),
                        SellerPrimaryBtn(
                          label: t.alarmOpenOrder,
                          icon: PhosphorIconsBold.arrowRight,
                          onPressed: () => service.openOrder(ids.first),
                        ),
                      ] else if (count > 1)
                        Flexible(
                          child: ListView.separated(
                            shrinkWrap: true,
                            itemCount: ids.length,
                            separatorBuilder: (_, __) =>
                                Divider(height: 1, color: SellerColors.border),
                            itemBuilder: (_, i) => _AlarmOrderRow(
                              order: details[ids[i]],
                              onOpen: () => service.openOrder(ids[i]),
                            ),
                          ),
                        ),
                      const SizedBox(height: 10),
                      SellerPrimaryBtn(
                        label: t.alarmSilence,
                        icon: PhosphorIconsBold.speakerSlash,
                        ghost: true,
                        onPressed: service.silence,
                      ),
                    ],
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}

/// One waiting order on the card: number, items, total (when the New tab
/// has loaded it), with an Open button in the multi-order list.
class _AlarmOrderRow extends StatelessWidget {
  const _AlarmOrderRow({required this.order, this.onOpen});

  final SellerOrder? order;
  final VoidCallback? onOpen;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final order = this.order;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  order == null
                      ? t.alarmNewOrderTitle
                      : t.ordNumber(order.number),
                  style: sText(size: 15, weight: FontWeight.w800),
                ),
                if (order != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    order.itemsSummaryOf(t),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: sText(
                        size: 12.5,
                        weight: FontWeight.w500,
                        color: SellerColors.muted),
                  ),
                ],
              ],
            ),
          ),
          if (order != null) ...[
            const SizedBox(width: 8),
            Text(order.formatMoney(order.total),
                style: sMono(size: 13.5, weight: FontWeight.w700)),
          ],
          if (onOpen != null) ...[
            const SizedBox(width: 10),
            SellerPrimaryBtn(
              label: t.alarmOpen,
              small: true,
              expand: false,
              onPressed: onOpen,
            ),
          ],
        ],
      ),
    );
  }
}
