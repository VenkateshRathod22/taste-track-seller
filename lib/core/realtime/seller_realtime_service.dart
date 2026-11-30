import 'dart:async';

import 'package:get/get.dart';
import 'package:rapidmart_realtime/rapidmart_realtime.dart';

import '../alarm/order_alarm_service.dart';
import '../auth/session_store.dart';
import '../config/api_config.dart';
import '../network/api_client.dart';
import '../network/http_client.dart';
import '../notifications/notification_service.dart';

/// The shop's live order feed (docs/REALTIME.md): `private-seller.{id}.orders`
/// over Reverb or Pusher, through the shared `rapidmart_realtime` client.
///
/// - `order.placed` rings the alarm at once and reloads the lists — no FCM or
///   20 s poll needed while the app is open;
/// - an order leaving `pending` anywhere else (accepted on another device,
///   cancelled by the customer, timed out) stops its alarm;
/// - every other order event reloads the lists and an open order page
///   ([SellerRealtimeBus]);
/// - after a reconnect (or coming back to the app) everything reloads, in
///   case events were missed.
///
/// The shell keeps polling as a backstop — slower while [isLive].
class SellerRealtimeService extends GetxService {
  SellerRealtimeService({RealtimeClient? client, SessionStore? sessionStore}) {
    final store = sessionStore ?? Get.find<SessionStore>();
    this.client = client ??
        RealtimeClient(
          loadConfig: _fetchConfig,
          accessToken: () => store.accessToken,
          httpClient: newHttpClient(),
        );
  }

  late final RealtimeClient client;
  late final RealtimeUserFeed _feed =
      RealtimeUserFeed(client, onEvent: handleEvent);
  late final RealtimeLifecycleObserver _lifecycle =
      RealtimeLifecycleObserver(client);
  StreamSubscription<void>? _reconnects;
  Timer? _updateDebounce;

  /// True while the socket is up (the shell polls less).
  final isLive = false.obs;

  static Future<RealtimeConfig> _fetchConfig() async {
    try {
      final json = await ApiClient().get('/api/realtime/config', auth: true);
      return RealtimeConfig.fromJson(json, apiBaseUrl: ApiConfig.baseUrl);
    } catch (_) {
      return const RealtimeConfig.disabled();
    }
  }

  @override
  void onInit() {
    super.onInit();
    client.state.addListener(_syncLive);
    _reconnects = client.reconnected.listen((_) => _bus?.notifyOrderUpdate());
    _lifecycle.attach();
  }

  void _syncLive() => isLive.value = client.isConnected;

  SellerRealtimeBus? get _bus => Get.isRegistered<SellerRealtimeBus>()
      ? Get.find<SellerRealtimeBus>()
      : null;

  OrderAlarmService? get _alarm => Get.isRegistered<OrderAlarmService>()
      ? Get.find<OrderAlarmService>()
      : null;

  /// Signed in and in the shell: open the shop's feed.
  Future<void> start() => _feed.start();

  /// Sign-out: close everything so the next seller starts clean.
  Future<void> stop() async {
    await _feed.stop();
    await client.disconnect();
    isLive.value = false;
  }

  /// One event off the shop's feed (public for tests).
  void handleEvent(RealtimeEvent event) {
    final id = event.intField('id');
    switch (event.name) {
      case RealtimeEvents.orderPlaced:
        if (id != null) _alarm?.onPushedOrder(id);
        _bus?.notifyNewOrder();
        return;
      case RealtimeEvents.orderStatusChanged:
        final from = event.stringField('from');
        final status = event.stringField('status');
        // No longer waiting for this shop: stop ringing for it.
        if (id != null &&
            from == 'pending' &&
            status != null &&
            status != 'pending') {
          _alarm?.onOrderTaken(id);
        }
      default:
        if (!event.isOrderEvent) return;
    }
    // A burst (accept → ready, rider steps) costs one reload.
    _updateDebounce?.cancel();
    _updateDebounce = Timer(
        const Duration(milliseconds: 400), () => _bus?.notifyOrderUpdate());
  }

  @override
  void onClose() {
    _updateDebounce?.cancel();
    unawaited(_reconnects?.cancel());
    client.state.removeListener(_syncLive);
    _lifecycle.detach();
    unawaited(stop());
    super.onClose();
  }
}
