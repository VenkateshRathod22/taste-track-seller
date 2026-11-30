import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';
import 'package:rapidmart_ui/rapidmart_ui.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/widgets/load_error.dart';
import '../../../core/money/money.dart';
import '../../../core/navigation/app_nav.dart';
import '../../../core/theme/seller_colors.dart';
import '../../../core/widgets/seller_ui.dart';
import '../controllers/rx_request_controller.dart';
import '../widgets/rx_widgets.dart';

/// A quote request: read the prescription, build a quote from the store's
/// catalog (or reject it with a reason).
class RxRequestScreen extends GetView<RxRequestController> {
  const RxRequestScreen({super.key});

  Future<void> _send(BuildContext context) async {
    final t = context.l10n;
    final error = await controller.send();
    if (!context.mounted) return;
    RapidToast.outcome(error, success: t.rxQuoteSent);
  }

  Future<void> _reject(BuildContext context) async {
    final t = context.l10n;
    final choice = await showRxRejectSheet(context, controller.reasons);
    if (choice == null || !context.mounted) return;
    final error = await controller.reject(choice.code, choice.note);
    if (!context.mounted) return;
    RapidToast.outcome(error, success: t.rxRequestRejected);
  }

  Future<void> _addUnavailable(BuildContext context) async {
    final t = context.l10n;
    final input = TextEditingController();
    final name = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(t.rxAddUnavailable),
        content: TextField(
          controller: input,
          autofocus: true,
          decoration: InputDecoration(hintText: t.rxUnavailableHint),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(t.commonCancel)),
          TextButton(
              onPressed: () => Navigator.pop(context, input.text),
              child: Text(t.rxAdd)),
        ],
      ),
    );
    input.dispose();
    if (name != null) controller.addUnavailable(name);
  }

  Future<void> _markSubstitute(BuildContext context, int index) async {
    final t = context.l10n;
    final input =
        TextEditingController(text: controller.lines[index].substituteFor);
    final name = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(t.rxSubstituteFor),
        content: TextField(
          controller: input,
          autofocus: true,
          decoration: InputDecoration(hintText: t.rxSubstituteHint),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, ''),
              child: Text(t.rxNotSubstitute)),
          TextButton(
              onPressed: () => Navigator.pop(context, input.text),
              child: Text(t.commonSave)),
        ],
      ),
    );
    input.dispose();
    if (name == null) return;
    controller.setSubstitute(index, name.trim().isEmpty ? null : name.trim());
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return SellerScaffold(
      header: SellerPageHeader(
        leading: SellerIconBtn(
          icon: context.isRtl
              ? PhosphorIconsRegular.arrowRight
              : PhosphorIconsRegular.arrowLeft,
          plain: true,
          onTap: AppNav.back,
        ),
        title: t.rxRequestTitle(controller.requestId),
      ),
      body: Obx(() {
        final request = controller.request.value;
        if (controller.isLoading.value && request == null) {
          return const Center(child: CircularProgressIndicator(strokeWidth: 2));
        }
        if (request == null) {
          return ListView(children: [
            const SizedBox(height: 40),
            LoadErrorPage(onRetry: controller.load),
          ]);
        }
        final quote = request.quote;
        final currency = quote?.currency;
        return ListView(
          padding: const EdgeInsets.only(top: 12, bottom: 140),
          children: [
            SellerCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    rxPatientLine(t,
                        name: request.patientName ??
                            request.patientInitials ??
                            request.customerName,
                        relation: request.patientRelation,
                        dob: request.patientDob,
                        ageBand: request.patientAgeBand),
                    style: sText(size: 15, weight: FontWeight.w800),
                  ),
                  if (request.detailsHidden) ...[
                    const SizedBox(height: 4),
                    Text(
                        (request.fileCount ?? 0) > 0
                            ? '${t.rxPrivacyNote} ${t.rxHiddenFiles(request.fileCount!)}'
                            : t.rxPrivacyNote,
                        style: sText(
                            size: 12,
                            weight: FontWeight.w500,
                            color: SellerColors.muted,
                            height: 1.35)),
                  ],
                  if (request.notes != null && request.notes!.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Text(request.notes!, style: sText(size: 13)),
                  ],
                  const SizedBox(height: 10),
                  RxFilesStrip(files: request.files),
                ],
              ),
            ),
            if (request.canClaim)
              SellerCard(
                key: const ValueKey('rx-claim'),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(t.rxClaimTitle,
                        style: sText(size: 14.5, weight: FontWeight.w800)),
                    const SizedBox(height: 4),
                    Text(t.rxClaimBody,
                        style: sText(
                            size: 12.5,
                            weight: FontWeight.w500,
                            color: SellerColors.muted,
                            height: 1.35)),
                    const SizedBox(height: 10),
                    SellerPrimaryBtn(
                      label: t.rxClaimAction,
                      icon: PhosphorIconsBold.handGrabbing,
                      loading: controller.isClaiming.value,
                      onPressed: () async {
                        final error = await controller.claim();
                        if (error != null && context.mounted) {
                          RapidToast.error(error, title: t.rxClaimTitle);
                        }
                      },
                    ),
                  ],
                ),
              ),
            if (request.canRelease)
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(t.rxClaimedNote,
                          style: sText(
                              size: 12,
                              weight: FontWeight.w500,
                              color: SellerColors.muted,
                              height: 1.35)),
                    ),
                    TextButton(
                      key: const ValueKey('rx-release'),
                      onPressed: controller.isClaiming.value
                          ? null
                          : () async {
                              final error = await controller.release();
                              if (!context.mounted) return;
                              if (error != null) {
                                RapidToast.error(error, title: t.rxClaimTitle);
                              } else {
                                AppNav.closeRoute(ModalRoute.of(context));
                              }
                            },
                      child: Text(t.rxReleaseAction),
                    ),
                  ],
                ),
              ),
            if (quote != null) ...[
              SellerMLabel(t.rxCurrentQuote),
              SellerCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final line in quote.lines)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 3),
                        child: Text(
                          '${line.qty}× ${line.title}${line.isUnavailable ? ' — ${t.rxLineUnavailable}' : ''}',
                          style: sText(size: 13.5),
                        ),
                      ),
                    const SizedBox(height: 6),
                    Text(
                      '${Money.formatIn(quote.subtotal, currency)} · ${switch (quote.status) {
                        'sent' => t.rxQuoteSentBadge,
                        'accepted' => t.rxQuoteAcceptedBadge,
                        'declined' => t.rxQuoteDeclinedBadge,
                        _ => t.rxQuoteExpiredBadge,
                      }}',
                      style: sText(size: 13, color: SellerColors.muted),
                    ),
                  ],
                ),
              ),
            ],
            if (request.canQuote) ...[
              SellerMLabel(quote == null ? t.rxBuildQuote : t.rxNewQuote),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
                child: TextField(
                  onChanged: controller.search,
                  decoration: InputDecoration(
                    hintText: t.rxSearchProducts,
                    prefixIcon: const Icon(Icons.search, size: 20),
                    isDense: true,
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ),
              for (final product in controller.searchResults)
                ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                  title: Text(product.title, style: sText(size: 14)),
                  trailing: Text(Money.formatIn(product.price, currency),
                      style: sText(size: 13)),
                  onTap: () => controller.addProduct(product),
                ),
              for (var i = 0; i < controller.lines.length; i++)
                SellerCard(
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(controller.lines[i].title,
                                style: sText(
                                    size: 14,
                                    weight: FontWeight.w700,
                                    color: controller.lines[i].isUnavailable
                                        ? SellerColors.muted
                                        : null)),
                            if (controller.lines[i].isUnavailable)
                              Text(t.rxLineUnavailable,
                                  style: sText(
                                      size: 12, color: SellerColors.danger))
                            else if (controller.lines[i].status == 'substitute')
                              Text(
                                  t.rxInsteadOf(
                                      controller.lines[i].substituteFor ?? ''),
                                  style: sText(
                                      size: 12, color: SellerColors.muted))
                            else
                              Text(
                                  Money.formatIn(
                                      controller.lines[i].unitPrice, currency),
                                  style: sText(
                                      size: 12, color: SellerColors.muted)),
                            if (!controller.lines[i].isUnavailable)
                              TextButton(
                                style: TextButton.styleFrom(
                                    padding: EdgeInsets.zero,
                                    visualDensity: VisualDensity.compact),
                                onPressed: () => _markSubstitute(context, i),
                                child: Text(t.rxMarkSubstitute,
                                    style: sText(
                                        size: 12, color: SellerColors.primary)),
                              ),
                          ],
                        ),
                      ),
                      if (!controller.lines[i].isUnavailable) ...[
                        IconButton(
                          tooltip: t.rxLess,
                          onPressed: () =>
                              controller.setQty(i, controller.lines[i].qty - 1),
                          icon: const Icon(Icons.remove_circle_outline),
                        ),
                        Text('${controller.lines[i].qty}',
                            style: sText(size: 15, weight: FontWeight.w800)),
                        IconButton(
                          tooltip: t.rxMore,
                          onPressed: () =>
                              controller.setQty(i, controller.lines[i].qty + 1),
                          icon: const Icon(Icons.add_circle_outline),
                        ),
                      ],
                      IconButton(
                        tooltip: t.rxRemoveLine,
                        onPressed: () => controller.removeLine(i),
                        icon: const Icon(Icons.close, size: 18),
                      ),
                    ],
                  ),
                ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: TextButton.icon(
                    onPressed: () => _addUnavailable(context),
                    icon: const Icon(Icons.add, size: 18),
                    label: Text(t.rxAddUnavailable),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
                child: TextField(
                  onChanged: (v) => controller.notes.value = v,
                  maxLength: 1000,
                  maxLines: 3,
                  decoration: InputDecoration(
                    hintText: t.rxQuoteNotesHint,
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ),
            ],
            if (!request.canQuote && quote == null && !request.detailsHidden)
              Padding(
                padding: const EdgeInsets.all(20),
                child: Text(request.rejectionReason ?? t.rxNoLongerPending,
                    style: sText(size: 13, color: SellerColors.muted)),
              ),
          ],
        );
      }),
      bottomBar: Obx(() {
        final request = controller.request.value;
        if (request == null || !request.canQuote) {
          return const SizedBox.shrink();
        }
        final busy = controller.isSubmitting.value;
        final subtotal = quoteSubtotal(controller.lines);
        return SellerStickyFooter(
          child: Row(
            children: [
              if (request.isPendingReview) ...[
                Expanded(
                  child: SellerPrimaryBtn(
                    label: t.rxReject,
                    ghost: true,
                    onPressed: busy ? null : () => _reject(context),
                  ),
                ),
                const SizedBox(width: 10),
              ],
              Expanded(
                flex: 2,
                child: SellerPrimaryBtn(
                  label: subtotal > 0
                      ? t.rxSendQuoteTotal(
                          Money.formatIn(subtotal, request.quote?.currency))
                      : t.rxSendQuote,
                  loading: busy,
                  onPressed: controller.canSend ? () => _send(context) : null,
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
