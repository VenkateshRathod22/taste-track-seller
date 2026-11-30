import 'dart:async';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../../core/auth/auth_repository.dart';
import '../../../core/navigation/app_nav.dart';

/// Waits for the team's decision. Re-checks every 30 s, whenever the app
/// comes back to the foreground, and on any push (e.g. the approval
/// notification), then moves on by itself.
class UnderReviewController extends GetxController with WidgetsBindingObserver {
  static const pollInterval = Duration(seconds: 30);

  /// How long the screen shows "You're approved!" before moving on.
  static const approvedHandOff = Duration(milliseconds: 2600);

  final isRefreshing = false.obs;

  /// Set once the team approves the store; the screen animates the hand-off.
  final approved = false.obs;
  final errorMessage = ''.obs;

  Timer? _poll;
  final _subscriptions = <StreamSubscription<RemoteMessage>>[];
  bool _left = false;

  AuthRepository get _auth => Get.find<AuthRepository>();

  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addObserver(this);
    _poll = Timer.periodic(pollInterval, (_) => refreshStatus(silent: true));
    _subscriptions
      ..add(FirebaseMessaging.onMessage
          .listen((_) => refreshStatus(silent: true)))
      ..add(FirebaseMessaging.onMessageOpenedApp
          .listen((_) => refreshStatus(silent: true)));
    refreshStatus(silent: true);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) refreshStatus(silent: true);
  }

  /// [silent] background checks don't flash "Checking…" or show errors.
  Future<void> refreshStatus({bool silent = false}) async {
    if (isRefreshing.value || _left || isClosed) return;
    if (!silent) {
      isRefreshing.value = true;
      errorMessage.value = '';
    }
    try {
      final onboarding = await _auth.fetchOnboarding();
      if (_left || isClosed) return;
      if (onboarding.isPendingReview) return;
      _left = true;
      if (onboarding.isApproved) {
        // Let the screen play its "approved" moment before moving on.
        isRefreshing.value = false;
        approved.value = true;
        await Future<void>.delayed(approvedHandOff);
        if (isClosed) return;
      }
      AppNav.goToOnboarding(onboarding, clearStack: true);
    } catch (error) {
      if (!silent && !isClosed) errorMessage.value = _auth.mapAuthError(error);
    } finally {
      if (!isClosed) isRefreshing.value = false;
    }
  }

  void viewDocuments() => AppNav.toDocuments();

  Future<void> signOut() => AppNav.signOut();

  @override
  void onClose() {
    WidgetsBinding.instance.removeObserver(this);
    _poll?.cancel();
    for (final sub in _subscriptions) {
      sub.cancel();
    }
    super.onClose();
  }
}
