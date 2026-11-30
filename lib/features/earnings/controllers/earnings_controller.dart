import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/data/earnings_repository.dart';
import '../../../core/i18n/l10n.dart';
import '../../../core/models/seller_earnings.dart';
import '../../../core/money/money.dart';
import '../../../core/network/api_exception.dart';

/// The field's validation message when the server sent one (422), otherwise
/// the shared [friendlyError] text — raw exception text never reaches the
/// seller.
String earningsErrorText(Object e, {String? field}) {
  if (e is ApiException) {
    final errors = e.fieldErrors;
    final fieldMessage = (field == null ? null : errors?[field]?.firstOrNull) ??
        errors?.values.firstOrNull?.firstOrNull;
    if (fieldMessage != null && fieldMessage.trim().isNotEmpty) {
      return fieldMessage;
    }
  }
  return friendlyError(e);
}

class EarningsController extends GetxController {
  EarningsController({EarningsRepository? repository})
      : _repo = repository ?? EarningsRepository();

  final EarningsRepository _repo;

  /// The summary that's on screen; null until the first successful load, so
  /// a failed load never shows invented zeros.
  SellerEarnings? summary;
  bool get hasLoaded => summary != null;

  bool isLoading = false;
  String loadError = '';

  final payouts = <PayoutRow>[];
  int _payoutPage = 1;
  bool hasMorePayouts = false;
  bool isLoadingMorePayouts = false;
  String payoutsMoreError = '';

  bool isSubmitting = false;
  String withdrawError = '';
  final withdrawAmount = TextEditingController();

  int _loadToken = 0;

  /// Something moved money (an order changed, the app came back): reload
  /// next time the tab is shown.
  bool _stale = false;
  DateTime? _loadedAt;

  void markStale() => _stale = true;

  /// Tab shown: reload when marked stale or older than a minute.
  void refreshIfStale() {
    final old = _loadedAt == null ||
        DateTime.now().difference(_loadedAt!) > const Duration(minutes: 1);
    if (_stale || old) loadData();
  }

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  Future<void> loadData() async {
    final token = ++_loadToken;
    isLoading = true;
    loadError = '';
    update();
    try {
      final results = await Future.wait([
        _repo.summary(),
        _repo.payouts(),
      ]);
      if (token != _loadToken) return;
      _stale = false;
      _loadedAt = DateTime.now();
      summary = results[0] as SellerEarnings;
      final page = results[1] as Paged<PayoutRow>;
      payouts
        ..clear()
        ..addAll(page.items);
      _payoutPage = page.currentPage;
      hasMorePayouts = page.hasMore;
      payoutsMoreError = '';
      isLoadingMorePayouts = false;
    } catch (e) {
      if (token != _loadToken) return;
      loadError = earningsErrorText(e);
    } finally {
      if (token == _loadToken) {
        isLoading = false;
        update();
      }
    }
  }

  Future<void> loadMorePayouts() async {
    if (isLoading || isLoadingMorePayouts || !hasMorePayouts) return;
    final token = _loadToken;
    isLoadingMorePayouts = true;
    payoutsMoreError = '';
    update();
    try {
      final page = await _repo.payouts(page: _payoutPage + 1);
      if (token != _loadToken) return;
      final seen = payouts.map((p) => p.id).toSet();
      payouts.addAll(page.items.where((p) => !seen.contains(p.id)));
      _payoutPage = page.currentPage;
      hasMorePayouts = page.hasMore;
    } catch (e) {
      if (token != _loadToken) return;
      payoutsMoreError = earningsErrorText(e);
    } finally {
      if (token == _loadToken) {
        isLoadingMorePayouts = false;
        update();
      }
    }
  }

  /// Fills the withdraw field with everything available, in the market's
  /// decimals.
  void prepareWithdraw() {
    withdrawError = '';
    final available = summary?.available ?? 0;
    withdrawAmount.text = available > 0 ? Money.editText(available) : '';
  }

  void clearWithdrawError() {
    if (withdrawError.isEmpty) return;
    withdrawError = '';
    update();
  }

  /// Client-side checks mirror the server's (it stays the authority).
  String? _validate(double? amount) {
    final s = summary;
    if (s == null) return l10n.commonError;
    if (amount == null || amount <= 0) return l10n.earnInvalidAmount;
    if (!s.bankVerified) {
      return s.hasBankAccount
          ? l10n.earnBankPendingNotice
          : l10n.earnNoBankNotice;
    }
    final min = s.minimumPayout;
    if (min != null && amount < min) {
      return l10n.earnAmountBelowMinimum(Money.format(min));
    }
    // Compare at cent precision so "everything available" isn't rejected by
    // floating-point noise.
    if ((amount * 100).round() > (s.available * 100).round()) {
      return l10n.earnAmountAboveAvailable(s.availableLabel);
    }
    return null;
  }

  Future<bool> requestWithdraw() async {
    if (isSubmitting || !hasLoaded) return false;
    final amount = Money.parse(withdrawAmount.text);
    final problem = _validate(amount);
    if (problem != null) {
      withdrawError = problem;
      update();
      return false;
    }
    isSubmitting = true;
    withdrawError = '';
    update();
    try {
      await _repo.requestPayout(amount: amount!);
      withdrawAmount.clear();
      // Refresh in the background; the sheet can close right away.
      loadData();
      return true;
    } catch (e) {
      withdrawError = earningsErrorText(e, field: 'amount');
      return false;
    } finally {
      isSubmitting = false;
      update();
    }
  }

  @override
  void onClose() {
    withdrawAmount.dispose();
    super.onClose();
  }
}
