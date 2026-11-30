import 'package:get/get.dart';

import '../../../core/data/earnings_repository.dart';
import '../../../core/models/seller_earnings.dart';
import 'earnings_controller.dart';

class LedgerBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(LedgerController());
  }
}

/// Paginated earnings ledger: every credit, reversal and payout.
class LedgerController extends GetxController {
  LedgerController({EarningsRepository? repository})
      : _repo = repository ?? EarningsRepository();

  final EarningsRepository _repo;

  final entries = <LedgerEntry>[];
  bool hasLoaded = false;
  bool isLoading = false;
  String loadError = '';

  int _page = 1;
  bool hasMore = false;
  bool isLoadingMore = false;
  String loadMoreError = '';

  int _token = 0;

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  Future<void> loadData() async {
    final token = ++_token;
    isLoading = true;
    loadError = '';
    update();
    try {
      final page = await _repo.ledger();
      if (token != _token) return;
      entries
        ..clear()
        ..addAll(page.items);
      _page = page.currentPage;
      hasMore = page.hasMore;
      hasLoaded = true;
      isLoadingMore = false;
      loadMoreError = '';
    } catch (e) {
      if (token != _token) return;
      loadError = earningsErrorText(e);
    } finally {
      if (token == _token) {
        isLoading = false;
        update();
      }
    }
  }

  Future<void> loadMore() async {
    if (isLoading || isLoadingMore || !hasMore) return;
    final token = _token;
    isLoadingMore = true;
    loadMoreError = '';
    update();
    try {
      final page = await _repo.ledger(page: _page + 1);
      if (token != _token) return;
      final seen = entries.map((e) => e.id).toSet();
      entries.addAll(page.items.where((e) => !seen.contains(e.id)));
      _page = page.currentPage;
      hasMore = page.hasMore;
    } catch (e) {
      if (token != _token) return;
      loadMoreError = earningsErrorText(e);
    } finally {
      if (token == _token) {
        isLoadingMore = false;
        update();
      }
    }
  }
}
