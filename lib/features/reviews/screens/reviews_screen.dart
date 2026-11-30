import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:phosphor_icons/phosphor_icons.dart';
import 'package:rapidmart_ui/rapidmart_ui.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/widgets/load_error.dart';
import '../../../core/models/seller_review.dart';
import '../../../core/navigation/app_nav.dart';
import '../../../core/theme/seller_colors.dart';
import '../../../core/widgets/seller_ui.dart';
import '../../earnings/widgets/list_states.dart';
import '../controllers/reviews_controller.dart';

class ReviewsScreen extends GetView<ReviewsController> {
  const ReviewsScreen({super.key});

  String _filterLabel(BuildContext context, ReviewFilter f) => switch (f) {
        ReviewFilter.all => context.l10n.revFilterAll,
        ReviewFilter.fiveStar => context.l10n.revFilterFiveStar,
        ReviewFilter.withPhotos => context.l10n.revFilterWithPhotos,
      };

  static String _stars(int filled) {
    final n = filled.clamp(0, 5);
    return '★' * n + '☆' * (5 - n);
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: sellerOverlayStyle(),
      child: Scaffold(
        backgroundColor: SellerColors.page,
        body: Column(
          children: [
            SellerPageHeader(
              child: Row(
                children: [
                  SellerIconBtn(
                    icon: context.isRtl
                        ? PhosphorIconsRegular.arrowRight
                        : PhosphorIconsRegular.arrowLeft,
                    plain: true,
                    onTap: AppNav.back,
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      t.revTitle,
                      style: sText(
                          size: 18,
                          weight: FontWeight.w800,
                          letterSpacing: -0.02 * 18),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: RefreshIndicator(
                onRefresh: controller.loadData,
                child: NotificationListener<ScrollNotification>(
                  onNotification: (n) {
                    if (nearListEnd(n)) controller.loadMore();
                    return false;
                  },
                  child: MediaQuery.removePadding(
                    context: context,
                    removeTop: true,
                    child: Obx(() => ListView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          padding: const EdgeInsets.fromLTRB(0, 12, 0, 24),
                          children: _content(context),
                        )),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _content(BuildContext context) {
    final t = context.l10n;
    final meta = controller.meta.value;
    final error = controller.errorMessage.value;
    final loading = controller.isLoading.value;

    // First load failed: an error with Retry instead of an empty "0.0" page.
    if (!controller.hasLoaded.value) {
      if (loading || error.isEmpty) {
        return const [
          Padding(
            padding: EdgeInsets.only(top: 80),
            child: Center(child: CircularProgressIndicator()),
          ),
        ];
      }
      return [
        const SizedBox(height: 32),
        LoadErrorPage(onRetry: controller.loadData),
      ];
    }

    final total = meta.reviewCount == 0 ? 1 : meta.reviewCount;
    final hasRating = meta.reviewCount > 0;
    return [
      SellerCard(
        margin: const EdgeInsets.fromLTRB(20, 0, 20, 12),
        padding: const EdgeInsets.all(18),
        child: Row(
          children: [
            Column(
              children: [
                Text(
                  hasRating
                      ? NumberFormat('0.0', t.localeName).format(meta.avgRating)
                      : '—',
                  style: sText(
                      size: 42,
                      weight: FontWeight.w800,
                      letterSpacing: -0.02 * 42),
                ),
                Text(
                  _stars(meta.avgRating.round()),
                  style: sText(
                    size: 13,
                    weight: FontWeight.w700,
                    color: SellerColors.primary,
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  hasRating ? t.revCount(meta.reviewCount) : t.revNoRatingYet,
                  style: sText(
                      size: 11.5,
                      weight: FontWeight.w500,
                      color: SellerColors.muted),
                ),
              ],
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                children: [
                  for (var star = 5; star >= 1; star--)
                    _Bar(
                      label: '$star',
                      width: (meta.distribution['$star'] ?? 0) / total,
                      count: '${meta.distribution['$star'] ?? 0}',
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
      SellerTabsRow(
        children: [
          for (final f in ReviewFilter.values)
            SellerTabChip(
              label: _filterLabel(context, f),
              active: controller.filter.value == f,
              onTap: () => controller.selectFilter(f),
            ),
        ],
      ),
      if (error.isNotEmpty)
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
          child: Text(
            error,
            style: sText(size: 13, color: SellerColors.danger),
          ),
        ),
      if (loading && controller.reviews.isEmpty)
        const Padding(
          padding: EdgeInsets.only(top: 40),
          child: Center(child: CircularProgressIndicator()),
        )
      else if (controller.reviews.isEmpty && error.isEmpty)
        ListMessageCard(
          icon: PhosphorIconsRegular.star,
          title: t.revEmptyTitle,
          body: t.revEmptyBody,
        ),
      for (final review in controller.reviews) _reviewCard(context, review),
      LoadMoreFooter(
        isLoading: controller.isLoadingMore.value,
        error: controller.loadMoreError.value,
        onRetry: controller.loadMore,
      ),
    ];
  }

  Widget _reviewCard(BuildContext context, SellerReview review) {
    return SellerCard(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 12),
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _Avatar(name: review.name, url: review.avatar),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(review.name,
                        style: sText(size: 14, weight: FontWeight.w700)),
                    Text(
                      review.ago,
                      style: sText(
                          size: 11.5,
                          weight: FontWeight.w500,
                          color: SellerColors.muted),
                    ),
                  ],
                ),
              ),
              Text(
                _stars(review.rating),
                style: sText(
                    size: 12,
                    weight: FontWeight.w700,
                    color: SellerColors.primary,
                    letterSpacing: 1),
              ),
              // Flag an abusive / fake review for the platform's moderators.
              PopupMenuButton<String>(
                tooltip: context.l10n.engRevMore,
                icon: PhosphorIcon(PhosphorIconsRegular.dotsThreeVertical,
                    size: 18, color: SellerColors.muted),
                onSelected: (_) => _openReportSheet(context, review.id),
                itemBuilder: (_) => [
                  PopupMenuItem(
                    value: 'report',
                    enabled: !review.reportedByMe,
                    child: Text(review.reportedByMe
                        ? context.l10n.engRevReported
                        : context.l10n.engRevReport),
                  ),
                ],
              ),
            ],
          ),
          if (review.isHidden) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                PhosphorIcon(PhosphorIconsRegular.eyeSlash,
                    size: 14, color: SellerColors.danger),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(context.l10n.engRevHiddenByTeam,
                      style: sText(size: 12, color: SellerColors.danger)),
                ),
              ],
            ),
          ],
          const SizedBox(height: 10),
          Text(
            review.body,
            style: sText(size: 13.5, weight: FontWeight.w500, height: 1.45),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              _ProductThumb(url: review.productImage),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  review.product,
                  overflow: TextOverflow.ellipsis,
                  style: sText(
                      size: 12,
                      weight: FontWeight.w600,
                      color: SellerColors.muted),
                ),
              ),
            ],
          ),
          if (review.reply != null) ...[
            const SizedBox(height: 11),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(12, 11, 12, 11),
              decoration: BoxDecoration(
                color: SellerColors.field,
                borderRadius: const BorderRadiusDirectional.horizontal(
                  start: Radius.circular(2),
                  end: Radius.circular(14),
                ),
                border: BorderDirectional(
                    start: BorderSide(color: SellerColors.primary, width: 2)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      PhosphorIcon(
                        PhosphorIconsFill.storefront,
                        size: 13,
                        color: SellerColors.primaryStrong,
                      ),
                      const SizedBox(width: 5),
                      Expanded(
                        child: Text(
                          context.l10n.revYouReplied,
                          style: sText(
                              size: 11.5,
                              weight: FontWeight.w800,
                              color: SellerColors.primaryStrong),
                        ),
                      ),
                      // The server overwrites the reply, so it can be edited.
                      GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () => _openReplySheet(context, review.id,
                            existing: review.reply),
                        child: Padding(
                          padding: const EdgeInsetsDirectional.only(start: 8),
                          child: Text(
                            context.l10n.commonEdit,
                            style: sText(
                                size: 11.5,
                                weight: FontWeight.w800,
                                color: SellerColors.primaryStrong),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    review.reply!,
                    style: sText(
                        size: 12.5, weight: FontWeight.w500, height: 1.45),
                  ),
                ],
              ),
            ),
          ] else ...[
            const SizedBox(height: 10),
            GestureDetector(
              onTap: () => _openReplySheet(context, review.id),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: SellerColors.surface,
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: SellerColors.border),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    PhosphorIcon(
                        context.isRtl
                            ? PhosphorIconsRegular.arrowBendUpRight
                            : PhosphorIconsRegular.arrowBendUpLeft,
                        size: 14,
                        color: SellerColors.ink),
                    const SizedBox(width: 6),
                    Text(context.l10n.revReply,
                        style: sText(size: 12.5, weight: FontWeight.w700)),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _openReportSheet(BuildContext context, int reviewId) async {
    if (controller.isReporting.value) return;
    final t = context.l10n;
    controller.reportError.value = '';
    final ok = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: SellerColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => _ReportSheet(controller: controller, reviewId: reviewId),
    );
    if (ok == true) {
      RapidToast.success(t.engRevReportedBody, title: t.engRevReportedTitle);
    }
  }

  Future<void> _openReplySheet(BuildContext context, int reviewId,
      {String? existing}) async {
    if (controller.isReplying.value) return;
    final t = context.l10n;
    controller.resetReply();
    if (existing != null) controller.replyText.text = existing;
    final ok = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: SellerColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) =>
          _ReplySheet(controller: controller, reviewId: reviewId),
    );
    // The sheet's text and error don't outlive it.
    controller.resetReply();
    if (ok == true) {
      RapidToast.success(t.revReplySentBody, title: t.revReplySentTitle);
    }
  }
}

const _reportReasons = [
  'spam',
  'offensive',
  'fake',
  'irrelevant',
  'personal_info',
  'other',
];

String _reportReasonLabel(AppLocalizations t, String reason) =>
    switch (reason) {
      'spam' => t.engRevReasonSpam,
      'offensive' => t.engRevReasonOffensive,
      'fake' => t.engRevReasonFake,
      'irrelevant' => t.engRevReasonIrrelevant,
      'personal_info' => t.engRevReasonPersonalInfo,
      _ => t.engRevReasonOther,
    };

/// "Report review" sheet: a reason + optional note for the moderators.
class _ReportSheet extends StatefulWidget {
  const _ReportSheet({required this.controller, required this.reviewId});

  final ReviewsController controller;
  final int reviewId;

  @override
  State<_ReportSheet> createState() => _ReportSheetState();
}

class _ReportSheetState extends State<_ReportSheet> {
  String? _reason;
  final _note = TextEditingController();

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final controller = widget.controller;
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
            20, 16, 20, 20 + MediaQuery.paddingOf(context).bottom),
        child: Obx(() {
          final sending = controller.isReporting.value;
          final error = controller.reportError.value;
          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(t.engRevReportTitle,
                  style: sText(size: 16, weight: FontWeight.w800)),
              const SizedBox(height: 4),
              Text(t.engRevReportBody,
                  style: sText(size: 12.5, color: SellerColors.muted)),
              const SizedBox(height: 8),
              RadioGroup<String>(
                groupValue: _reason,
                onChanged: (v) => setState(() => _reason = v),
                child: Column(
                  children: [
                    for (final reason in _reportReasons)
                      RadioListTile<String>(
                        value: reason,
                        contentPadding: EdgeInsets.zero,
                        title: Text(_reportReasonLabel(t, reason),
                            style: sText(size: 14, weight: FontWeight.w500)),
                      ),
                  ],
                ),
              ),
              TextField(
                controller: _note,
                enabled: !sending,
                maxLength: 1000,
                minLines: 1,
                maxLines: 4,
                style: sText(size: 14, weight: FontWeight.w500),
                decoration: InputDecoration(
                  hintText: t.engRevReportNoteHint,
                  filled: true,
                  fillColor: SellerColors.field,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14)),
                ),
              ),
              if (error.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(error,
                      style: sText(size: 12.5, color: SellerColors.danger)),
                ),
              const SizedBox(height: 12),
              SellerPrimaryBtn(
                label: sending ? t.revSending : t.engRevReportSend,
                onPressed: _reason == null
                    ? null
                    : () async {
                        if (controller.isReporting.value) return;
                        final ok = await controller.report(
                            widget.reviewId, _reason!,
                            note: _note.text);
                        if (ok && context.mounted) {
                          Navigator.of(context).pop(true);
                        }
                      },
              ),
            ],
          );
        }),
      ),
    );
  }
}

class _ReplySheet extends StatelessWidget {
  const _ReplySheet({required this.controller, required this.reviewId});

  final ReviewsController controller;
  final int reviewId;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return Padding(
      // Lift the sheet above the keyboard.
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
            20, 16, 20, 20 + MediaQuery.paddingOf(context).bottom),
        child: Obx(() {
          final sending = controller.isReplying.value;
          final error = controller.replyError.value;
          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(t.revReplyTitle,
                  style: sText(size: 16, weight: FontWeight.w800)),
              const SizedBox(height: 12),
              TextField(
                controller: controller.replyText,
                autofocus: true,
                enabled: !sending,
                minLines: 3,
                maxLines: 6,
                maxLength: 2000,
                textCapitalization: TextCapitalization.sentences,
                onChanged: (_) {
                  if (controller.replyError.value.isNotEmpty) {
                    controller.replyError.value = '';
                  }
                },
                style: sText(size: 14, weight: FontWeight.w500),
                decoration: InputDecoration(
                  hintText: t.revReplyHint,
                  filled: true,
                  fillColor: SellerColors.field,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14)),
                ),
              ),
              if (error.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    error,
                    style: sText(size: 12.5, color: SellerColors.danger),
                  ),
                ),
              const SizedBox(height: 12),
              SellerPrimaryBtn(
                label: sending ? t.revSending : t.revSendReply,
                onPressed: () async {
                  if (controller.isReplying.value) return;
                  final success = await controller.replyTo(reviewId);
                  // Pop only this sheet's route — never the Reviews page.
                  if (success && context.mounted) {
                    Navigator.of(context).pop(true);
                  }
                },
              ),
            ],
          );
        }),
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.name, this.url});

  final String name;
  final String? url;

  @override
  Widget build(BuildContext context) {
    final initial = Text(
      name.trim().isNotEmpty ? name.trim().characters.first : '?',
      style:
          sText(size: 14, weight: FontWeight.w800, color: SellerColors.muted),
    );
    return Container(
      width: 38,
      height: 38,
      alignment: Alignment.center,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: SellerColors.field,
        shape: BoxShape.circle,
      ),
      child: url == null
          ? initial
          : Image.network(
              url!,
              width: 38,
              height: 38,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => initial,
            ),
    );
  }
}

/// Product thumbnail when the server sends one, otherwise a neutral icon —
/// never a guess from the product's English title.
class _ProductThumb extends StatelessWidget {
  const _ProductThumb({this.url});

  final String? url;

  @override
  Widget build(BuildContext context) {
    final icon = PhosphorIcon(PhosphorIconsRegular.package,
        size: 14, color: SellerColors.muted);
    if (url == null) return icon;
    return ClipRRect(
      borderRadius: BorderRadius.circular(4),
      child: Image.network(
        url!,
        width: 18,
        height: 18,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => icon,
      ),
    );
  }
}

class _Bar extends StatelessWidget {
  const _Bar({required this.label, required this.width, required this.count});

  final String label;
  final double width;
  final String count;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.5),
      child: Row(
        children: [
          SizedBox(
            width: 8,
            child: Text(
              label,
              style: sText(
                  size: 11, weight: FontWeight.w700, color: SellerColors.muted),
              textAlign: TextAlign.end,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                value: width.clamp(0.0, 1.0),
                minHeight: 6,
                backgroundColor: SellerColors.field,
                color: SellerColors.ink,
              ),
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 28,
            child: Text(count,
                style: sText(
                    size: 11,
                    weight: FontWeight.w600,
                    color: SellerColors.muted)),
          ),
        ],
      ),
    );
  }
}
