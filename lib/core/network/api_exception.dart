import 'dart:convert';

import '../i18n/l10n.dart';

export 'friendly_error.dart';

class ApiException implements Exception {
  const ApiException(
    this.message, {
    this.statusCode,
    this.fieldErrors,
    this.code,
    this.data = const {},
    this.retryAfter,
  });

  /// Already user-facing: the server's (Accept-Language localized) message,
  /// or a localized fallback when the server sent none.
  final String message;
  final int? statusCode;
  final Map<String, List<String>>? fieldErrors;

  /// Machine-readable reason from the server, e.g. `seller_not_approved`,
  /// `seller_suspended`, `wrong_role`, `account_banned`. Match on this, never
  /// on [message].
  final String? code;

  /// The decoded error body, for extra fields next to [code].
  final Map<String, dynamic> data;

  /// From a 429's `Retry-After`: how long before trying again makes sense.
  final Duration? retryAfter;

  bool get isUnauthorized => statusCode == 401;
  bool get isServerError => (statusCode ?? 0) >= 500;

  /// The server throttled the request. [message] is its localized
  /// explanation — show it; never a reason to sign out.
  bool get isRateLimited => statusCode == 429;

  factory ApiException.fromResponse(int statusCode, String body,
      {Duration? retryAfter}) {
    // A 5xx body is a framework message ("Server Error") in English; never
    // show it.
    if (statusCode >= 500) {
      return ApiException(_fallback(statusCode),
          statusCode: statusCode, code: _codeOf(body));
    }
    try {
      final decoded = jsonDecode(body);
      if (decoded is Map<String, dynamic>) {
        final errors = decoded['errors'];
        Map<String, List<String>>? fieldErrors;
        if (errors is Map) {
          fieldErrors = errors.map(
            (key, value) => MapEntry(
              key.toString(),
              value is List
                  ? value.map((e) => e.toString()).toList()
                  : [value.toString()],
            ),
          );
        }

        final serverMessage = decoded['message']?.toString().trim();
        final message = (serverMessage != null && serverMessage.isNotEmpty)
            ? serverMessage
            : fieldErrors?.values.firstOrNull?.firstOrNull ??
                _fallback(statusCode);

        return ApiException(
          message,
          statusCode: statusCode,
          fieldErrors: fieldErrors,
          code: decoded['code']?.toString(),
          data: decoded,
          retryAfter: retryAfter,
        );
      }
    } catch (_) {
      // Fall through to the localized generic message.
    }

    return ApiException(_fallback(statusCode),
        statusCode: statusCode, retryAfter: retryAfter);
  }

  static String? _codeOf(String body) {
    try {
      final decoded = jsonDecode(body);
      if (decoded is Map) return decoded['code']?.toString();
    } catch (_) {}
    return null;
  }

  static String _fallback(int statusCode) {
    if (statusCode >= 500) return l10n.common2ServerError;
    if (statusCode == 429) return l10n.authTooManyRequests;
    return l10n.commonError;
  }

  @override
  String toString() => message;
}
