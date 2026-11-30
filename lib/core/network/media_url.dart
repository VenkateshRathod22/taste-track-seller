import '../config/api_config.dart';

/// The server sends uploads as storage paths (`/storage/...`); an image
/// needs the API host in front. Full URLs (signed links, CDNs) pass through.
String? mediaUrl(String? path) {
  final value = path?.trim();
  if (value == null || value.isEmpty) return null;
  return value.startsWith('/') ? '${ApiConfig.baseUrl}$value' : value;
}
