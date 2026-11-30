import 'package:get/get.dart';

import '../auth/session_store.dart';
import '../network/api_client.dart';

/// Shared API client that always syncs the Sanctum token from SessionStore.
class SellerApi {
  SellerApi._();

  static final ApiClient _client = ApiClient();

  static ApiClient get client {
    if (Get.isRegistered<SessionStore>()) {
      _client.setToken(Get.find<SessionStore>().accessToken);
    }
    return _client;
  }
}
