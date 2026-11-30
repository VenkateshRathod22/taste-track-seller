import 'package:get/get.dart';

import '../../../core/data/analytics_repository.dart';
import '../../../core/models/seller_analytics.dart';
import '../../../core/network/api_exception.dart';

class InsightsController extends GetxController {
  InsightsController({AnalyticsRepository? repository})
      : _repo = repository ?? AnalyticsRepository();

  final AnalyticsRepository _repo;

  static const ranges = ['today', '7d', '30d', 'custom'];

  final range = '7d'.obs;
  final customFrom = Rxn<DateTime>();
  final customTo = Rxn<DateTime>();
  final data = Rxn<SellerAnalytics>();
  final isLoading = false.obs;
  final error = ''.obs;

  int _token = 0;

  @override
  void onInit() {
    super.onInit();
    load();
  }

  void selectRange(String key) {
    if (key == range.value && key != 'custom') return;
    range.value = key;
    load();
  }

  void setCustom(DateTime from, DateTime to) {
    customFrom.value = from;
    customTo.value = to;
    range.value = 'custom';
    load();
  }

  Future<void> load() async {
    final token = ++_token;
    isLoading.value = true;
    error.value = '';
    try {
      final result = await _repo.load(
        range: range.value,
        from: customFrom.value,
        to: customTo.value,
      );
      if (token != _token) return;
      data.value = result;
    } catch (e) {
      if (token != _token) return;
      error.value = friendlyError(e);
    } finally {
      if (token == _token) isLoading.value = false;
    }
  }
}
