import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../core/auth/auth_repository.dart';
import '../../../core/auth/session_guard.dart';
import '../../../core/auth/session_store.dart';
import '../../../core/i18n/l10n.dart';
import '../../../core/models/phone_verification_session.dart';
import '../../../core/network/api_client.dart';
import '../controllers/account_deletion_controller.dart';
import 'account_deletion.dart';

/// "12 Oct 2026" in the app's language.
String formatDeletionDate(DateTime date) =>
    DateFormat.yMMMd(Get.locale?.toLanguageTag()).format(date.toLocal());

/// `/api/account/delete-request` + Firebase re-auth (docs/ACCOUNT_DELETION.md).
class AccountDeletionRepository implements AccountDeletionGateway {
  AccountDeletionRepository({AuthRepository? auth, ApiClient? apiClient})
      : _auth = auth ?? Get.find<AuthRepository>(),
        _api = apiClient ?? ApiClient();

  final AuthRepository _auth;
  final ApiClient _api;

  static const _path = '/api/account/delete-request';

  ApiClient get _client {
    final store =
        Get.isRegistered<SessionStore>() ? Get.find<SessionStore>() : null;
    _api.setToken(store?.accessToken ?? _auth.accessToken);
    return _api;
  }

  DateTime? _scheduledFor;

  AccountDeletionSummary _parse(Map<String, dynamic> response) =>
      AccountDeletionSummary.fromJson(
          Map<String, dynamic>.from(response['data'] as Map));

  @override
  Future<AccountDeletionSummary> fetchSummary() async =>
      _parse(await _client.get(_path, auth: true));

  @override
  Future<AccountDeletionSummary> requestDeletion(
      {required bool forfeitWallet, String? reason}) async {
    final idToken = await _auth.freshIdToken();
    final summary = _parse(await _client.post(_path, auth: true, body: {
      'id_token': idToken,
      'forfeit_wallet': forfeitWallet,
      if (reason != null && reason.trim().isNotEmpty) 'reason': reason.trim(),
    }));
    _scheduledFor = summary.scheduledFor;
    return summary;
  }

  @override
  Future<AccountDeletionSummary> cancelDeletion() async {
    final summary = _parse(await _client.delete(_path, auth: true));
    try {
      await _auth.refreshUser();
    } catch (_) {}
    return summary;
  }

  @override
  Future<PhoneVerificationSession?> startReauthentication() =>
      _auth.startReauthentication();

  @override
  Future<void> confirmReauthentication(String verificationId, String smsCode) =>
      _auth.confirmReauthentication(
          verificationId: verificationId, smsCode: smsCode);

  /// Signs out and lands on sign-in with the deletion date as the message.
  @override
  Future<void> signOut() => SessionGuard.signOut(
        message: _scheduledFor == null
            ? null
            : l10n.accountDeleteScheduledToast(
                formatDeletionDate(_scheduledFor!)),
      );

  @override
  String describeError(Object error) => _auth.mapAuthError(error);
}
