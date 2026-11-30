import 'package:get/get.dart';

import '../../../core/data/prescriptions_repository.dart';
import '../../../core/models/seller_order.dart';
import '../../../core/models/seller_prescription.dart';
import '../../../core/network/friendly_error.dart';

enum RxDeskTab { verify, requests, quoted }

/// The pharmacy's prescription desk: orders to verify before accepting,
/// open quote requests, and quotes already sent. Each tab is paged; the
/// list loads more as the seller scrolls (a busy desk has more than one
/// page).
class PrescriptionsDeskController extends GetxController {
  PrescriptionsDeskController({PrescriptionsRepository? repository})
      : _repo = repository ?? PrescriptionsRepository();

  final PrescriptionsRepository _repo;

  final tab = RxDeskTab.verify.obs;
  final orders = <SellerOrder>[].obs;
  final requests = <SellerPrescription>[].obs;
  final quoted = <SellerPrescription>[].obs;
  final verifyCount = 0.obs;
  final requestCount = 0.obs;
  final isLoading = false.obs;
  final isLoadingMore = false.obs;
  final loadMoreFailed = false.obs;
  final error = ''.obs;

  final _page = <RxDeskTab, int>{};
  final _lastPage = <RxDeskTab, int>{};

  /// Bumped per reload so a slow older page can't land in a newer list.
  int _generation = 0;

  bool hasMore(RxDeskTab t) => (_page[t] ?? 0) < (_lastPage[t] ?? 0);

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args == 'requests') tab.value = RxDeskTab.requests;
    load();
  }

  void selectTab(RxDeskTab value) {
    tab.value = value;
    load();
  }

  /// Reloads the counts and the first page of the visible tab.
  Future<void> load() async {
    final gen = ++_generation;
    final current = tab.value;
    isLoading.value = true;
    loadMoreFailed.value = false;
    error.value = '';
    try {
      final counts = await _repo.counts();
      if (gen != _generation) return;
      verifyCount.value = counts.verify;
      requestCount.value = counts.requests;
      await _fetch(current, 1, gen, replace: true);
    } catch (e) {
      if (gen == _generation) error.value = friendlyError(e);
    } finally {
      if (gen == _generation) isLoading.value = false;
    }
  }

  /// Appends the next page of the visible tab (infinite scroll).
  Future<void> loadMore() async {
    final current = tab.value;
    if (isLoading.value || isLoadingMore.value || !hasMore(current)) return;
    final gen = _generation;
    isLoadingMore.value = true;
    loadMoreFailed.value = false;
    try {
      await _fetch(current, (_page[current] ?? 1) + 1, gen, replace: false);
    } catch (_) {
      if (gen == _generation) loadMoreFailed.value = true;
    } finally {
      isLoadingMore.value = false;
    }
  }

  Future<void> _fetch(RxDeskTab t, int page, int gen,
      {required bool replace}) async {
    switch (t) {
      case RxDeskTab.verify:
        final result = await _repo.ordersToVerifyPage(page: page);
        if (gen != _generation) return;
        _merge(orders, result.items, (o) => o.id, replace);
        _track(t, result.page, result.lastPage);
      case RxDeskTab.requests:
        final result = await _repo.requestsPage(page: page);
        if (gen != _generation) return;
        _merge(requests, result.items, (r) => r.id, replace);
        _track(t, result.page, result.lastPage);
      case RxDeskTab.quoted:
        final result = await _repo.requestsPage(tab: 'quoted', page: page);
        if (gen != _generation) return;
        _merge(quoted, result.items, (r) => r.id, replace);
        _track(t, result.page, result.lastPage);
    }
  }

  void _track(RxDeskTab t, int page, int lastPage) {
    _page[t] = page;
    _lastPage[t] = lastPage;
  }

  static void _merge<T>(
      RxList<T> list, List<T> items, int Function(T) id, bool replace) {
    if (replace) {
      list.assignAll(items);
      return;
    }
    final seen = list.map(id).toSet();
    list.addAll(items.where((item) => !seen.contains(id(item))));
  }
}
