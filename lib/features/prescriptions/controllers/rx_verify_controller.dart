import 'package:get/get.dart';

import '../../../core/data/orders_repository.dart';
import '../../../core/data/prescriptions_repository.dart';
import '../../../core/models/seller_order.dart';
import '../../../core/models/seller_prescription.dart';
import '../../../core/network/friendly_error.dart';

/// Verify an order's prescription: the pharmacy checks the pages against the
/// items, then approves (the order can be accepted) or rejects with a
/// reason (the order is rejected and the customer refunded).
class RxVerifyController extends GetxController {
  RxVerifyController({
    OrdersRepository? orders,
    PrescriptionsRepository? prescriptions,
  })  : _orders = orders ?? OrdersRepository(),
        _repo = prescriptions ?? PrescriptionsRepository();

  final OrdersRepository _orders;
  final PrescriptionsRepository _repo;

  final orderId = int.tryParse(Get.parameters['id'] ?? '') ?? 0;

  final order = Rxn<SellerOrder>();
  final reasons = <RxRejectReason>[].obs;
  final isLoading = true.obs;
  final isSubmitting = false.obs;
  final error = ''.obs;

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load() async {
    isLoading.value = true;
    error.value = '';
    try {
      order.value = await _orders.show(orderId);
      if (reasons.isEmpty) reasons.assignAll(await _repo.reasons());
    } catch (e) {
      error.value = friendlyError(e);
    } finally {
      isLoading.value = false;
    }
  }

  /// Each returns an error message, or null on success.
  Future<String?> approve() => _submit(() => _repo.approveOrder(orderId));

  Future<String?> reject(String code, String? note) =>
      _submit(() => _repo.rejectOrder(orderId, code: code, note: note));

  Future<String?> _submit(Future<SellerOrder> Function() action) async {
    if (isSubmitting.value) return null;
    isSubmitting.value = true;
    try {
      order.value = await action();
      return null;
    } catch (e) {
      return friendlyError(e);
    } finally {
      isSubmitting.value = false;
    }
  }
}
