import 'package:get/get.dart';

import '../../../core/auth/auth_repository.dart';
import '../../../core/auth/session_guard.dart';
import '../../../core/navigation/app_nav.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/notifications/notification_service.dart';
import '../../../core/routes/app_routes.dart';

/// Decides where a launch goes. Never guesses: if the server can't be
/// reached the splash shows a retry instead of dropping an approved seller
/// into onboarding.
class SplashController extends GetxController {
  final failed = false.obs;
  final errorMessage = ''.obs;
  final isRetrying = false.obs;

  AuthRepository get _auth => Get.find<AuthRepository>();

  @override
  void onInit() {
    super.onInit();
    _bootstrap(firstRun: true);
  }

  Future<void> retry() async {
    if (isRetrying.value) return;
    isRetrying.value = true;
    try {
      await _bootstrap(firstRun: false);
    } finally {
      isRetrying.value = false;
    }
  }

  Future<void> signOut() => AppNav.signOut();

  Future<void> _bootstrap({required bool firstRun}) async {
    if (firstRun) {
      await Future.delayed(const Duration(milliseconds: 900));
    }
    if (isClosed) return;

    final auth = _auth;
    if (!auth.isLoggedIn) {
      AppNav.offNamed(AppRoutes.phoneAuth);
      return;
    }

    try {
      final user = await auth.refreshUser();
      if (isClosed) return;
      if (Get.isRegistered<NotificationService>()) {
        // Not awaited: a slow token call shouldn't hold the launch.
        Get.find<NotificationService>().registerCurrentToken();
      }
      // Signed in but never finished the account step (e.g. app killed
      // right after OTP): resume there.
      if (user.isNewUser) {
        AppNav.offNamed(AppRoutes.createAccount);
        return;
      }
      final onboarding = await auth.fetchOnboarding();
      if (isClosed) return;
      AppNav.goToOnboarding(onboarding, clearStack: true);
    } on ApiException catch (error) {
      if (isClosed) return;
      if (error.statusCode == 401) {
        // SessionGuard has already been told by the API client.
        return;
      }
      if (error.statusCode == 403) {
        switch (error.code) {
          case 'account_banned':
            return; // SessionGuard signs out with the reason.
          case 'seller_suspended':
            AppNav.toSuspended();
            return;
          case 'seller_not_approved':
            break; // Shouldn't happen on these endpoints; offer a retry.
          default:
            await SessionGuard.handleUnauthorized();
            return;
        }
      }
      _fail(error);
    } catch (error) {
      if (isClosed) return;
      _fail(error);
    }
  }

  void _fail(Object error) {
    errorMessage.value = friendlyError(error);
    failed.value = true;
  }
}
