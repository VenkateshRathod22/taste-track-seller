import '../network/seller_api.dart';
import '../models/seller_earnings.dart';
import '../network/api_client.dart';

class EarningsRepository {
  EarningsRepository({ApiClient? apiClient})
      : _api = apiClient ?? SellerApi.client;

  final ApiClient _api;

  static const pageSize = 20;

  Future<SellerEarnings> summary() async {
    final response = await _api.get('/api/seller/earnings', auth: true);
    return SellerEarnings.fromJson(
        Map<String, dynamic>.from(response['data'] as Map? ?? const {}));
  }

  Future<Paged<PayoutRow>> payouts({int page = 1}) async {
    final response = await _api.get(
      '/api/seller/payouts',
      auth: true,
      query: {'page': '$page', 'per_page': '$pageSize'},
    );
    return Paged.fromResponse(response, PayoutRow.fromJson);
  }

  Future<Paged<LedgerEntry>> ledger({int page = 1}) async {
    final response = await _api.get(
      '/api/seller/ledger',
      auth: true,
      query: {'page': '$page', 'per_page': '$pageSize'},
    );
    return Paged.fromResponse(response, LedgerEntry.fromJson);
  }

  Future<PayoutRow> requestPayout(
      {required double amount, String method = 'bank'}) async {
    final response = await _api.post(
      '/api/seller/payouts',
      auth: true,
      body: {'amount': amount, 'method': method},
    );
    return PayoutRow.fromJson(
        Map<String, dynamic>.from(response['data'] as Map? ?? const {}));
  }
}
