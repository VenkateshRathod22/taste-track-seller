import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/data/reviews_repository.dart';
import '../../../core/i18n/l10n.dart';
import '../../../core/models/seller_review.dart';
import '../../earnings/controllers/earnings_controller.dart'
    show earningsErrorText;

/// The server always returns newest first, so there's no separate "recent"
/// filter — it would be the same list as "All".
enum ReviewFilter { all, fiveStar, withPhotos }

class ReviewsController extends GetxController {
  ReviewsController({ReviewsRepository? repository})
      : _repo = repository ?? ReviewsRepository();

  final ReviewsRepository _repo;

  final filter = ReviewFilter.all.obs;
  final reviews = <SellerReview>[].obs;
  final meta =
      const ReviewsMeta(avgRating: 0, reviewCount: 0, distribution: {}).obs;
  final hasLoaded = false.obs;
  final isLoading = false.obs;

  /// List load failure (first page or refresh).
  final errorMessage = ''.obs;

  final isLoadingMore = false.obs;
  final loadMoreError = ''.obs;
  int _page = 1;
  bool _hasMore = false;

  /// Reply sheet state — kept apart from the list so a failed reply never
  /// shows up on the page, and vice versa.
  final isReplying = false.obs;
  final replyError = ''.obs;
  final replyText = TextEditingController();

  /// Bumped on every first-page load so a slow response for a filter the
  /// seller already left is dropped instead of overwriting the list.
  int _token = 0;

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  int? get _rating => filter.value == ReviewFilter.fiveStar ? 5 : null;
  bool get _withPhotos => filter.value == ReviewFilter.withPhotos;

  Future<void> loadData() async {
    final token = ++_token;
    isLoading.value = true;
    isLoadingMore.value = false;
    loadMoreError.value = '';
    errorMessage.value = '';
    try {
      final result = await _repo.list(rating: _rating, withPhotos: _withPhotos);
      if (token != _token) return;
      reviews.assignAll(result.reviews);
      meta.value = result.meta;
      _page = result.meta.currentPage;
      _hasMore = result.meta.hasMore;
      hasLoaded.value = true;
    } catch (e) {
      if (token != _token) return;
      errorMessage.value = earningsErrorText(e);
    } finally {
      if (token == _token) isLoading.value = false;
    }
  }

  Future<void> loadMore() async {
    if (isLoading.value || isLoadingMore.value || !_hasMore) return;
    final token = _token;
    isLoadingMore.value = true;
    loadMoreError.value = '';
    try {
      final result = await _repo.list(
        rating: _rating,
        withPhotos: _withPhotos,
        page: _page + 1,
      );
      if (token != _token) return;
      final seen = reviews.map((r) => r.id).toSet();
      reviews.addAll(result.reviews.where((r) => !seen.contains(r.id)));
      _page = result.meta.currentPage;
      _hasMore = result.meta.hasMore;
    } catch (e) {
      if (token != _token) return;
      loadMoreError.value = earningsErrorText(e);
    } finally {
      if (token == _token) isLoadingMore.value = false;
    }
  }

  void selectFilter(ReviewFilter value) {
    if (filter.value == value && !isLoading.value) return;
    filter.value = value;
    reviews.clear();
    loadData();
  }

  /// Called when the reply sheet opens and again when it closes.
  void resetReply() {
    replyText.clear();
    replyError.value = '';
  }

  Future<bool> replyTo(int id) async {
    if (isReplying.value) return false;
    final text = replyText.text.trim();
    replyError.value = '';
    if (text.isEmpty) {
      replyError.value = l10n.revReplyEmpty;
      return false;
    }
    isReplying.value = true;
    try {
      final updated = await _repo.reply(id: id, reply: text);
      final index = reviews.indexWhere((r) => r.id == id);
      if (index >= 0) reviews[index] = updated;
      return true;
    } catch (e) {
      replyError.value = earningsErrorText(e, field: 'reply');
      return false;
    } finally {
      isReplying.value = false;
    }
  }

  /// Report sheet state.
  final isReporting = false.obs;
  final reportError = ''.obs;

  Future<bool> report(int id, String reason, {String? note}) async {
    if (isReporting.value) return false;
    isReporting.value = true;
    reportError.value = '';
    try {
      final updated = await _repo.report(id: id, reason: reason, note: note);
      final index = reviews.indexWhere((r) => r.id == id);
      if (index >= 0) reviews[index] = updated.copyWith(reportedByMe: true);
      return true;
    } catch (e) {
      reportError.value = earningsErrorText(e, field: 'reason');
      return false;
    } finally {
      isReporting.value = false;
    }
  }

  @override
  void onClose() {
    replyText.dispose();
    super.onClose();
  }
}
