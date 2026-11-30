import 'dart:async';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../i18n/l10n.dart';
import 'api_exception.dart';

/// The text to show a seller for any caught error. Use this instead of
/// `e.toString()`: server errors keep their (localized) message, network
/// and timeout errors read as "offline", anything else is a generic line.
String friendlyError(Object error) {
  if (error is ApiException) {
    return error.message.trim().isNotEmpty ? error.message : l10n.commonError;
  }
  if (isNetworkError(error)) return l10n.common2Offline;
  return l10n.commonError;
}

/// True when the request never got an answer (no connection, DNS, TLS,
/// timeout) — worth a "check your connection / retry" state.
bool isNetworkError(Object error) =>
    error is SocketException ||
    error is TimeoutException ||
    error is HandshakeException ||
    error is http.ClientException;
