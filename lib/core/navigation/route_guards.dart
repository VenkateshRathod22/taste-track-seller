import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../auth/auth_repository.dart';

/// Keeps seller-only pages (order detail, notifications) from opening when
/// nobody is signed in — e.g. tapping a stale push notification after
/// sign-out. GetX can't cancel a navigation from a middleware, so the push
/// is redirected to an invisible page that removes itself.
class SignedInGuard extends GetMiddleware {
  static const _ignoredRoute = '/_ignored';

  static final ignoredPage = GetPage<void>(
    name: _ignoredRoute,
    page: () => const _DismissSelf(),
    opaque: false,
    transition: Transition.noTransition,
    transitionDuration: Duration.zero,
  );

  @override
  RouteSettings? redirect(String? route) {
    final signedIn = Get.isRegistered<AuthRepository>() &&
        Get.find<AuthRepository>().isLoggedIn;
    return signedIn ? null : const RouteSettings(name: _ignoredRoute);
  }
}

class _DismissSelf extends StatefulWidget {
  const _DismissSelf();

  @override
  State<_DismissSelf> createState() => _DismissSelfState();
}

class _DismissSelfState extends State<_DismissSelf> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) Navigator.of(context).maybePop();
    });
  }

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}
