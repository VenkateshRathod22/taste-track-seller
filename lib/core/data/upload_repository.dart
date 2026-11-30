import 'dart:io';

import '../network/seller_api.dart';
import '../network/api_client.dart';

class UploadRepository {
  UploadRepository({ApiClient? apiClient})
      : _api = apiClient ?? SellerApi.client;

  final ApiClient _api;

  Future<String> upload({
    required File file,
    required String folder,
  }) async {
    final response = await _api.uploadFile(
      '/api/uploads',
      file: file,
      folder: folder,
      auth: true,
    );
    final data = response['data'] as Map<String, dynamic>;
    return data['url'] as String;
  }
}
