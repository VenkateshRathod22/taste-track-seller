// import 'dart:async';
// import 'dart:convert';
// import 'dart:io';

// import 'package:get/get.dart';
// import 'package:http/http.dart' as http;

// import '../config/api_config.dart';
// import 'api_exception.dart';
// import 'connection_status.dart';
// import 'http_client.dart';
// import 'rate_limit_gate.dart';
// import 'token_renewal.dart';

// class ApiClient {
//   ApiClient({http.Client? client, String? token})
//       : _client = client ?? newHttpClient() {
//     if (token != null) {
//       setToken(token);
//     }
//   }

//   final http.Client _client;
//   String? _token;

//   static const _timeout = Duration(seconds: 30);
//   static const _uploadTimeout = Duration(seconds: 90);

//   /// Called once per authenticated 401 (token revoked/expired). Installed by
//   /// `SessionGuard`, which clears the session and returns to phone sign-in.
//   static void Function()? onUnauthorized;

//   /// Called for 403s that describe the account rather than the request:
//   /// `seller_not_approved`, `seller_suspended`, `account_banned`,
//   /// `wrong_role` (a non-seller token on seller routes).
//   static void Function(String code)? onAccountGate;

//   static const accountGateCodes = {
//     'seller_not_approved',
//     'seller_suspended',
//     'account_banned',
//     'wrong_role',
//   };

//   /// Sign-in / sign-out calls never trigger the global handlers, so a
//   /// failing logout can't loop back into another logout.
//   static const _authPaths = {
//     '/api/auth/firebase',
//     '/api/auth/logout',
//     '/api/devices/fcm-token',
//   };

//   /// Renews an expired token after a 401 and retries the request once (see
//   /// [TokenRenewal]); only a failed renewal reaches [onUnauthorized].
//   /// Installed by `SessionGuard`. Never used for [_authPaths].
//   static TokenRenewal? tokenRenewal;

//   /// Shared across clients: a 429 blocks that route app-wide until its
//   /// `Retry-After` has passed.
//   static final RateLimitGate rateLimits = RateLimitGate();

//   void setToken(String? token) => _token = token;

//   Uri _uri(String path, [Map<String, String>? query]) {
//     final base = Uri.parse('${ApiConfig.baseUrl}$path');
//     if (query == null || query.isEmpty) return base;
//     return base.replace(queryParameters: query);
//   }

//   Map<String, String> _headers(
//           {bool auth = false, bool json = true, Map<String, String>? extra}) =>
//       {
//         'Accept': 'application/json',
//         // Server validation and error messages follow the app language.
//         'Accept-Language': Get.locale?.languageCode ?? 'en',
//         if (json) 'Content-Type': 'application/json',
//         if (auth && _token != null) 'Authorization': 'Bearer $_token',
//         // e.g. the till's cashier token (X-Pos-Staff) or an ETag check.
//         ...?extra,
//       };

//   Future<Map<String, dynamic>> post(
//     String path, {
//     Map<String, dynamic>? body,
//     bool auth = false,
//     Map<String, String>? headers,
//   }) {
//     return _send(
//       'POST',
//       path,
//       auth,
//       () => _client
//           .post(
//             _uri(path),
//             headers: _headers(auth: auth, extra: headers),
//             body: jsonEncode(body ?? {}),
//           )
//           .timeout(_timeout),
//     );
//   }

//   Future<Map<String, dynamic>> patch(
//     String path, {
//     Map<String, dynamic>? body,
//     bool auth = false,
//     Map<String, String>? headers,
//   }) {
//     return _send(
//       'PATCH',
//       path,
//       auth,
//       () => _client
//           .patch(
//             _uri(path),
//             headers: _headers(auth: auth, extra: headers),
//             body: jsonEncode(body ?? {}),
//           )
//           .timeout(_timeout),
//     );
//   }

//   Future<Map<String, dynamic>> get(
//     String path, {
//     Map<String, String>? query,
//     bool auth = false,
//     Map<String, String>? headers,
//   }) {
//     return _send(
//       'GET',
//       path,
//       auth,
//       () => _client
//           .get(_uri(path, query), headers: _headers(auth: auth, extra: headers))
//           .timeout(_timeout),
//     );
//   }

//   Future<Map<String, dynamic>> delete(String path,
//       {bool auth = false,
//       Map<String, dynamic>? body,
//       Map<String, String>? headers}) {
//     return _send(
//       'DELETE',
//       path,
//       auth,
//       () => _client
//           .delete(_uri(path),
//               headers: _headers(auth: auth, extra: headers),
//               body: body == null || body.isEmpty ? null : jsonEncode(body))
//           .timeout(_timeout),
//     );
//   }

//   Future<Map<String, dynamic>> uploadFile(
//     String path, {
//     required File file,
//     required String folder,
//     String fieldName = 'file',
//     bool auth = true,
//   }) {
//     // Built per attempt: a multipart request can only be sent once, and a
//     // retry after token renewal needs the new Authorization header.
//     return _send('POST', path, auth, () async {
//       final request = http.MultipartRequest('POST', _uri(path));
//       request.headers.addAll(_headers(auth: auth, json: false));
//       request.fields['folder'] = folder;
//       request.files
//           .add(await http.MultipartFile.fromPath(fieldName, file.path));

//       final streamed = await _client.send(request).timeout(_uploadTimeout);
//       return http.Response.fromStream(streamed).timeout(_uploadTimeout);
//     });
//   }

//   /// One request through the shared pipeline: the local rate-limit gate,
//   /// silent token renewal + a single retry on 401, 429 bookkeeping, decode.
//   /// [send] must build a fresh request each call (headers read [_token]).
//   Future<Map<String, dynamic>> _send(
//     String method,
//     String path,
//     bool auth,
//     Future<http.Response> Function() send,
//   ) async {
//     final gateKey = RateLimitGate.keyFor(method, path);
//     final blocked = rateLimits.blocked(gateKey);
//     if (blocked != null) {
//       throw ApiException.fromResponse(429, blocked.body,
//           retryAfter: blocked.wait);
//     }

//     var sentToken = auth ? _token : null;
//     var response = await _tracked(send);

//     if (response.statusCode == 401 && sentToken != null) {
//       final fresh = await _renewAfterUnauthorized(path, sentToken, response);
//       if (fresh != null) {
//         setToken(fresh);
//         sentToken = fresh;
//         // Exactly one retry. If it 401s again, _decode signs out.
//         response = await _tracked(send);
//       }
//     }

//     if (response.statusCode == 429) {
//       rateLimits.record(
//         gateKey,
//         RateLimitGate.parseRetryAfter(response.headers['retry-after']),
//         response.body,
//       );
//     }

//     return _decode(response, path: path, sentToken: sentToken);
//   }

//   /// A token to retry with, or null to fall through to the usual 401
//   /// handling (sign-out). When renewal is deferred (offline, throttled,
//   /// server error) the session is kept and the reason is thrown instead.
//   Future<String?> _renewAfterUnauthorized(
//     String path,
//     String sentToken,
//     http.Response response,
//   ) async {
//     final renewal = tokenRenewal;
//     if (renewal == null || _authPaths.contains(path)) return null;
//     try {
//       return await renewal.renewFor(sentToken);
//     } on TokenRenewalDeferred catch (deferred) {
//       final cause = deferred.cause;
//       if (cause is ApiException ||
//           cause is SocketException ||
//           cause is TimeoutException ||
//           cause is http.ClientException) {
//         throw cause;
//       }
//       throw ApiException.fromResponse(response.statusCode, response.body);
//     }
//   }

//   Map<String, dynamic> _decode(
//     http.Response response, {
//     required String path,
//     required String? sentToken,
//   }) {
//     // An ETag check came back unchanged: the caller keeps its copy.
//     if (response.statusCode == 304) return const {'_not_modified': true};

//     if (response.statusCode >= 200 && response.statusCode < 300) {
//       if (response.body.isEmpty) return {};
//       final decoded = jsonDecode(response.body);
//       if (decoded is! Map<String, dynamic>) return {};
//       final etag = response.headers['etag'];
//       return etag == null ? decoded : {...decoded, '_etag': etag};
//     }

//     final error = ApiException.fromResponse(
//       response.statusCode,
//       response.body,
//       retryAfter: response.statusCode == 429
//           ? RateLimitGate.parseRetryAfter(response.headers['retry-after'])
//           : null,
//     );
//     // Only react to answers for a request that carried a session token, and
//     // only if that token is still the current one (a stale in-flight request
//     // must not sign out a seller who already signed in again).
//     if (sentToken != null &&
//         sentToken == _token &&
//         !_authPaths.contains(path)) {
//       if (error.statusCode == 401) {
//         onUnauthorized?.call();
//       } else if (error.statusCode == 403 &&
//           accountGateCodes.contains(error.code)) {
//         onAccountGate?.call(error.code!);
//       }
//     }
//     throw error;
//   }

//   /// [send], noting in [ConnectionStatus] whether the request reached the
//   /// server (an answer of any status) or never got one (no connection, DNS,
//   /// TLS, timeout).
//   static Future<http.Response> _tracked(
//       Future<http.Response> Function() send) async {
//     try {
//       final response = await send();
//       ConnectionStatus.offline.value = false;
//       return response;
//     } on Object catch (error) {
//       if (error is SocketException ||
//           error is TimeoutException ||
//           error is HandshakeException ||
//           error is http.ClientException) {
//         ConnectionStatus.offline.value = true;
//       }
//       rethrow;
//     }
//   }
// }

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../config/api_config.dart';
import 'api_exception.dart';
import 'api_logger.dart';
import 'connection_status.dart';
import 'http_client.dart';
import 'rate_limit_gate.dart';
import 'token_renewal.dart';

class ApiClient {
  ApiClient({http.Client? client, String? token})
      : _client = client ?? newHttpClient() {
    if (token != null) {
      setToken(token);
    }
  }

  final http.Client _client;
  String? _token;

  static const _timeout = Duration(seconds: 30);
  static const _uploadTimeout = Duration(seconds: 90);

  /// Called once per authenticated 401 (token revoked/expired). Installed by
  /// `SessionGuard`, which clears the session and returns to phone sign-in.
  static void Function()? onUnauthorized;

  /// Called for 403s that describe the account rather than the request:
  /// `seller_not_approved`, `seller_suspended`, `account_banned`,
  /// `wrong_role` (a non-seller token on seller routes).
  static void Function(String code)? onAccountGate;

  static const accountGateCodes = {
    'seller_not_approved',
    'seller_suspended',
    'account_banned',
    'wrong_role',
  };

  /// Sign-in / sign-out calls never trigger the global handlers, so a
  /// failing logout can't loop back into another logout.
  static const _authPaths = {
    '/api/auth/firebase',
    '/api/auth/logout',
    '/api/devices/fcm-token',
  };

  /// Renews an expired token after a 401 and retries the request once (see
  /// [TokenRenewal]); only a failed renewal reaches [onUnauthorized].
  /// Installed by `SessionGuard`. Never used for [_authPaths].
  static TokenRenewal? tokenRenewal;

  /// Shared across clients: a 429 blocks that route app-wide until its
  /// `Retry-After` has passed.
  static final RateLimitGate rateLimits = RateLimitGate();

  void setToken(String? token) => _token = token;

  Uri _uri(String path, [Map<String, String>? query]) {
    final base = Uri.parse('${ApiConfig.baseUrl}$path');
    if (query == null || query.isEmpty) return base;
    return base.replace(queryParameters: query);
  }

  Map<String, String> _headers({
    bool auth = false,
    bool json = true,
    Map<String, String>? extra,
  }) =>
      {
        'Accept': 'application/json',
        // Server validation and error messages follow the app language.
        'Accept-Language': Get.locale?.languageCode ?? 'en',
        if (json) 'Content-Type': 'application/json',
        if (auth && _token != null) 'Authorization': 'Bearer $_token',
        // e.g. the till's cashier token (X-Pos-Staff) or an ETag check.
        ...?extra,
      };

  Future<Map<String, dynamic>> post(
    String path, {
    Map<String, dynamic>? body,
    bool auth = false,
    Map<String, String>? headers,
  }) {
    final uri = _uri(path);
    Map<String, String> buildHeaders() => _headers(auth: auth, extra: headers);
    final requestBody = body ?? <String, dynamic>{};

    return _send(
      'POST',
      path,
      auth,
      uri: uri,
      requestHeaders: buildHeaders,
      requestBody: requestBody,
      send: () => _client
          .post(
            uri,
            headers: buildHeaders(),
            body: jsonEncode(requestBody),
          )
          .timeout(_timeout),
    );
  }

  Future<Map<String, dynamic>> patch(
    String path, {
    Map<String, dynamic>? body,
    bool auth = false,
    Map<String, String>? headers,
  }) {
    final uri = _uri(path);
    Map<String, String> buildHeaders() => _headers(auth: auth, extra: headers);
    final requestBody = body ?? <String, dynamic>{};

    return _send(
      'PATCH',
      path,
      auth,
      uri: uri,
      requestHeaders: buildHeaders,
      requestBody: requestBody,
      send: () => _client
          .patch(
            uri,
            headers: buildHeaders(),
            body: jsonEncode(requestBody),
          )
          .timeout(_timeout),
    );
  }

  Future<Map<String, dynamic>> get(
    String path, {
    Map<String, String>? query,
    bool auth = false,
    Map<String, String>? headers,
  }) {
    final uri = _uri(path, query);
    Map<String, String> buildHeaders() => _headers(auth: auth, extra: headers);

    return _send(
      'GET',
      path,
      auth,
      uri: uri,
      requestHeaders: buildHeaders,
      send: () => _client.get(uri, headers: buildHeaders()).timeout(_timeout),
    );
  }

  Future<Map<String, dynamic>> delete(
    String path, {
    bool auth = false,
    Map<String, dynamic>? body,
    Map<String, String>? headers,
  }) {
    final uri = _uri(path);
    Map<String, String> buildHeaders() => _headers(auth: auth, extra: headers);

    return _send(
      'DELETE',
      path,
      auth,
      uri: uri,
      requestHeaders: buildHeaders,
      requestBody: body,
      send: () => _client
          .delete(
            uri,
            headers: buildHeaders(),
            body: body == null || body.isEmpty ? null : jsonEncode(body),
          )
          .timeout(_timeout),
    );
  }

  Future<Map<String, dynamic>> uploadFile(
    String path, {
    required File file,
    required String folder,
    String fieldName = 'file',
    bool auth = true,
  }) {
    final uri = _uri(path);
    Map<String, String> buildHeaders() => _headers(auth: auth, json: false);
    final fileName =
        file.uri.pathSegments.isEmpty ? 'upload' : file.uri.pathSegments.last;

    // Built per attempt: a multipart request can only be sent once, and a
    // retry after token renewal needs the new Authorization header.
    return _send(
      'POST',
      path,
      auth,
      uri: uri,
      requestHeaders: buildHeaders,
      // Do not log the local path or file contents.
      requestBody: {
        'folder': folder,
        fieldName: {'filename': fileName},
      },
      send: () async {
        final request = http.MultipartRequest('POST', uri);
        request.headers.addAll(buildHeaders());
        request.fields['folder'] = folder;
        request.files
            .add(await http.MultipartFile.fromPath(fieldName, file.path));

        final streamed = await _client.send(request).timeout(_uploadTimeout);
        return http.Response.fromStream(streamed).timeout(_uploadTimeout);
      },
    );
  }

  /// One request through the shared pipeline: the local rate-limit gate,
  /// silent token renewal + a single retry on 401, 429 bookkeeping, decode.
  /// [send] must build a fresh request each call (headers read [_token]).
  Future<Map<String, dynamic>> _send(
    String method,
    String path,
    bool auth, {
    required Uri uri,
    required Map<String, String> Function() requestHeaders,
    Object? requestBody,
    required Future<http.Response> Function() send,
  }) async {
    final gateKey = RateLimitGate.keyFor(method, path);
    final blocked = rateLimits.blocked(gateKey);
    if (blocked != null) {
      ApiLogger.locallyRateLimited(
        method: method,
        uri: uri,
        wait: blocked.wait,
      );
      throw ApiException.fromResponse(
        429,
        blocked.body,
        retryAfter: blocked.wait,
      );
    }

    var sentToken = auth ? _token : null;
    var response = await _tracked(
      method: method,
      uri: uri,
      requestHeaders: requestHeaders,
      requestBody: requestBody,
      send: send,
      attempt: 1,
    );

    if (response.statusCode == 401 && sentToken != null) {
      final fresh = await _renewAfterUnauthorized(path, sentToken, response);
      if (fresh != null) {
        setToken(fresh);
        sentToken = fresh;
        // Exactly one retry. If it 401s again, _decode signs out.
        response = await _tracked(
          method: method,
          uri: uri,
          requestHeaders: requestHeaders,
          requestBody: requestBody,
          send: send,
          attempt: 2,
        );
      }
    }

    if (response.statusCode == 429) {
      rateLimits.record(
        gateKey,
        RateLimitGate.parseRetryAfter(response.headers['retry-after']),
        response.body,
      );
    }

    return _decode(response, path: path, sentToken: sentToken);
  }

  /// A token to retry with, or null to fall through to the usual 401
  /// handling (sign-out). When renewal is deferred (offline, throttled,
  /// server error) the session is kept and the reason is thrown instead.
  Future<String?> _renewAfterUnauthorized(
    String path,
    String sentToken,
    http.Response response,
  ) async {
    final renewal = tokenRenewal;
    if (renewal == null || _authPaths.contains(path)) return null;
    try {
      return await renewal.renewFor(sentToken);
    } on TokenRenewalDeferred catch (deferred) {
      final cause = deferred.cause;
      if (cause is ApiException ||
          cause is SocketException ||
          cause is TimeoutException ||
          cause is http.ClientException) {
        throw cause;
      }
      throw ApiException.fromResponse(response.statusCode, response.body);
    }
  }

  Map<String, dynamic> _decode(
    http.Response response, {
    required String path,
    required String? sentToken,
  }) {
    // An ETag check came back unchanged: the caller keeps its copy.
    if (response.statusCode == 304) return const {'_not_modified': true};

    if (response.statusCode >= 200 && response.statusCode < 300) {
      if (response.body.isEmpty) return {};
      final decoded = jsonDecode(response.body);
      if (decoded is! Map<String, dynamic>) return {};
      final etag = response.headers['etag'];
      return etag == null ? decoded : {...decoded, '_etag': etag};
    }

    final error = ApiException.fromResponse(
      response.statusCode,
      response.body,
      retryAfter: response.statusCode == 429
          ? RateLimitGate.parseRetryAfter(response.headers['retry-after'])
          : null,
    );

    // Only react to answers for a request that carried a session token, and
    // only if that token is still the current one (a stale in-flight request
    // must not sign out a seller who already signed in again).
    if (sentToken != null &&
        sentToken == _token &&
        !_authPaths.contains(path)) {
      if (error.statusCode == 401) {
        onUnauthorized?.call();
      } else if (error.statusCode == 403 &&
          accountGateCodes.contains(error.code)) {
        onAccountGate?.call(error.code!);
      }
    }
    throw error;
  }

  /// Sends a request while recording network reachability and logging the
  /// request/response. Called again for the one allowed token-renewal retry.
  Future<http.Response> _tracked({
    required String method,
    required Uri uri,
    required Map<String, String> Function() requestHeaders,
    Object? requestBody,
    required Future<http.Response> Function() send,
    required int attempt,
  }) async {
    final stopwatch = Stopwatch()..start();
    ApiLogger.request(
      method: method,
      uri: uri,
      headers: requestHeaders(),
      body: requestBody,
      attempt: attempt,
    );

    try {
      final response = await send();
      stopwatch.stop();
      ConnectionStatus.offline.value = false;
      ApiLogger.response(
        method: method,
        uri: uri,
        response: response,
        duration: stopwatch.elapsed,
        attempt: attempt,
      );
      return response;
    } on Object catch (error, stackTrace) {
      stopwatch.stop();
      if (error is SocketException ||
          error is TimeoutException ||
          error is HandshakeException ||
          error is http.ClientException) {
        ConnectionStatus.offline.value = true;
      }
      ApiLogger.failure(
        method: method,
        uri: uri,
        error: error,
        stackTrace: stackTrace,
        duration: stopwatch.elapsed,
        attempt: attempt,
      );
      rethrow;
    }
  }
}
