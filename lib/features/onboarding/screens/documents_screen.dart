import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/config/app_config_controller.dart';
import '../../../core/i18n/l10n.dart';
import '../../../core/widgets/load_error.dart';
import '../../../core/models/seller_onboarding.dart';
import '../../../core/theme/seller_colors.dart';
import '../controllers/documents_controller.dart';
import '../../../core/navigation/shell_presence.dart';
import '../widgets/onboarding_widgets.dart';

class DocumentsScreen extends GetView<DocumentsController> {
  const DocumentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SellerColors.overlay,
      child: Obx(() {
        final data = controller.onboarding.value;
        final readOnly = controller.readOnly;
        final canPop = Navigator.of(context).canPop();
        return PopScope(
          // As the first onboarding screen on the stack, "back" returns to
          // business details instead of closing the app.
          canPop: canPop || readOnly || data == null,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop) controller.editBusinessDetails();
          },
          child: Scaffold(
            backgroundColor: SellerColors.page,
            body: SafeArea(
              bottom: false,
              child: Column(
                children: [
                  Expanded(child: _body(context, data, readOnly, canPop)),
                  if (data != null && !readOnly) _submitBar(context),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _body(BuildContext context, SellerOnboarding? data, bool readOnly,
      bool canPop) {
    final l10n = context.l10n;
    if (controller.isLoading.value && data == null) {
      return Center(
        child: CircularProgressIndicator(color: SellerColors.primary),
      );
    }
    if (data == null) {
      return Column(
        children: [
          if (canPop) SellerOnbBackBar(onBack: Get.back),
          Expanded(child: LoadErrorPage(onRetry: controller.load)),
        ],
      );
    }

    return ListView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      children: [
        SellerOnbBackBar(
          onBack: () => canPop ? Get.back() : controller.editBusinessDetails(),
          // An applicant (not Profile → Documents) can sign out or delete
          // the account from here.
          trailing: ShellPresence.isUp ? null : const OnboardingAccountMenu(),
        ),
        if (readOnly) ...[
          SellerOnbHeader(
            kicker: l10n.profDocuments.toUpperCase(),
            title: l10n.onbDocsViewTitle,
            subtitle: l10n.onbDocsViewSubtitle,
          ),
          _Note(
            icon: PhosphorIconsFill.info,
            text: data.isPendingReview
                ? l10n.onbDocsPendingNote
                : l10n.onbDocsLockedNote,
          ),
        ] else ...[
          SellerOnbHeader(
            kicker: l10n.onbStepOf(2, 3),
            title: l10n.onbDocsTitle,
            subtitle: l10n.onbDocsSubtitleBrand(AppConfigController.siteTitle),
          ),
          const SellerStepper(step: 2),
          if (data.isRejected) _RejectionBanner(reason: data.rejectionReason),
        ],
        _docTile(
          context,
          data: data,
          type: SellerDocType.identity,
          icon: PhosphorIconsFill.identificationCard,
          title: l10n.onbDocGovId,
          hint: l10n.onbDocGovIdHintFull,
          doneHint: l10n.onbDocGovIdDone,
          actionLabel: l10n.onbUpload,
          actionIcon: PhosphorIconsRegular.uploadSimple,
          onAction: controller.uploadIdentity,
        ),
        _docTile(
          context,
          data: data,
          type: SellerDocType.selfie,
          icon: PhosphorIconsFill.userFocus,
          title: l10n.onbDocSelfie,
          hint: l10n.onbDocSelfieHint,
          doneHint: l10n.onbDocSelfieDone,
          actionLabel: l10n.onbStart,
          actionIcon: PhosphorIconsRegular.camera,
          onAction: controller.captureSelfie,
        ),
        _docTile(
          context,
          data: data,
          type: SellerDocType.businessLicense,
          icon: PhosphorIconsFill.buildings,
          title: l10n.onbDocRegistration,
          hint: l10n.onbDocRegistrationHint,
          doneHint: l10n.onbDocRegistrationDone,
          actionLabel: l10n.onbUpload,
          actionIcon: PhosphorIconsRegular.uploadSimple,
          onAction: controller.uploadRegistration,
        ),
        _bankTile(context, data, readOnly),
        if (!readOnly && controller.showBankForm.value) _bankForm(context),
        if (!readOnly)
          _LinkRow(
            icon: PhosphorIconsRegular.storefront,
            label: l10n.onbEditBusinessDetails,
            onTap: controller.editBusinessDetails,
          ),
        _Note(
          icon: PhosphorIconsFill.lockKey,
          text: l10n.onbDocsEncrypted,
        ),
        SellerErrorText(controller.errorMessage.value),
        SizedBox(height: readOnly ? 24 : 82),
      ],
    );
  }

  Widget _docTile(
    BuildContext context, {
    required SellerOnboarding data,
    required String type,
    required IconData icon,
    required String title,
    required String hint,
    required String doneHint,
    required String actionLabel,
    required IconData actionIcon,
    required Future<void> Function() onAction,
  }) {
    final l10n = context.l10n;
    final doc = data.latestDocument(type);
    final readOnly = controller.readOnly;
    final uploading = controller.uploadingType.value == type;
    final disabled = controller.isBusy;

    final _DocState state;
    if (doc == null) {
      state = _DocState.missing;
    } else if (doc.isRejected) {
      state = _DocState.rejected;
    } else if (doc.isApproved) {
      state = _DocState.approved;
    } else {
      state = _DocState.pending;
    }

    final String subtitle = switch (state) {
      _DocState.missing => hint,
      _DocState.rejected => doc?.rejectionReason != null
          ? l10n.onbDocRejectedReason(doc!.rejectionReason!)
          : l10n.onbDocRejectedNoReason,
      _ => doneHint,
    };

    final Widget trailing;
    if (uploading) {
      trailing = _Badge(
        label: l10n.onbUploading,
        bg: SellerColors.field,
        fg: SellerColors.muted,
        spinner: true,
      );
    } else if (!readOnly &&
        (state == _DocState.missing || state == _DocState.rejected)) {
      trailing = _ActionPill(
        label: state == _DocState.rejected ? l10n.onbReupload : actionLabel,
        icon: actionIcon,
        onTap: disabled ? null : onAction,
      );
    } else {
      trailing = _statusBadge(context, state);
    }

    return _DocTile(
      done: state == _DocState.approved ||
          (state == _DocState.pending && !readOnly),
      warn: state == _DocState.rejected,
      icon: icon,
      title: title,
      requiredMark: !readOnly,
      subtitle: subtitle,
      subtitleIsError: state == _DocState.rejected,
      trailing: trailing,
    );
  }

  Widget _statusBadge(BuildContext context, _DocState state) {
    final l10n = context.l10n;
    final readOnly = controller.readOnly;
    return switch (state) {
      _DocState.approved => _Badge(
          label: l10n.onbDocApproved,
          bg: SellerColors.successSoft,
          fg: SellerColors.successInk,
          icon: PhosphorIconsBold.check,
        ),
      _DocState.pending => readOnly
          ? _Badge(
              label: l10n.onbDocInReview,
              bg: SellerColors.warningSoft,
              fg: SellerColors.warning,
              icon: PhosphorIconsBold.clock,
            )
          : _Badge(
              label: l10n.onbBadgeUploaded,
              bg: SellerColors.successSoft,
              fg: SellerColors.successInk,
              icon: PhosphorIconsBold.check,
            ),
      _DocState.rejected => _Badge(
          label: l10n.onbDocRejected,
          bg: SellerColors.dangerSoft,
          fg: SellerColors.danger,
          icon: PhosphorIconsBold.x,
        ),
      _DocState.missing => _Badge(
          label: '—',
          bg: SellerColors.field,
          fg: SellerColors.muted,
        ),
    };
  }

  Widget _bankTile(BuildContext context, SellerOnboarding data, bool readOnly) {
    final l10n = context.l10n;
    final bank = data.bankAccount;
    final hasBank = data.hasBank;
    final masked = bank?.accountNumberMasked;

    final String subtitle;
    if (bank != null && bank.isRejected) {
      subtitle = l10n.onbDocRejectedNoReason;
    } else if (hasBank) {
      subtitle = [
        bank!.bankName,
        if (masked != null && masked.isNotEmpty) '\u2066$masked\u2069',
      ].join(' · ');
    } else {
      subtitle = l10n.onbDocBankHint;
    }

    final Widget trailing;
    if (readOnly) {
      trailing = hasBank
          ? _Badge(
              label: bank!.status == 'verified'
                  ? l10n.onbDocApproved
                  : l10n.onbDocInReview,
              bg: bank.status == 'verified'
                  ? SellerColors.successSoft
                  : SellerColors.warningSoft,
              fg: bank.status == 'verified'
                  ? SellerColors.successInk
                  : SellerColors.warning,
            )
          : _statusBadge(context, _DocState.missing);
    } else if (hasBank && !controller.showBankForm.value) {
      trailing = _ActionPill(
        label: l10n.common2Change,
        icon: PhosphorIconsRegular.pencilSimple,
        onTap: controller.isBusy ? null : controller.openBankForm,
      );
    } else if (!controller.showBankForm.value) {
      trailing = _ActionPill(
        label: l10n.onbAdd,
        icon: PhosphorIconsRegular.plus,
        onTap: controller.openBankForm,
      );
    } else {
      trailing = const SizedBox.shrink();
    }

    return _DocTile(
      done: hasBank,
      warn: bank?.isRejected ?? false,
      icon: PhosphorIconsFill.bank,
      title: l10n.onbDocBank,
      requiredMark: !readOnly,
      subtitle: subtitle,
      subtitleIsError: bank?.isRejected ?? false,
      trailing: trailing,
    );
  }

  Widget _bankForm(BuildContext context) {
    final l10n = context.l10n;
    final codeFormatter =
        FilteringTextInputFormatter.allow(RegExp(r'[A-Za-z0-9 \-]'));
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: SellerColors.surface,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: SellerColors.border),
        ),
        child: Column(
          children: [
            SellerInput(
              controller: controller.accountHolder,
              hint: l10n.onbAccountHolder,
              maxLength: 120,
              textCapitalization: TextCapitalization.words,
            ),
            const SizedBox(height: 10),
            SellerInput(
              controller: controller.bankName,
              hint: l10n.onbBankName,
              maxLength: 120,
            ),
            const SizedBox(height: 10),
            // IBANs carry letters; numbers and codes always read LTR.
            SellerInput(
              controller: controller.accountNumber,
              hint: l10n.profAccountNumberIban,
              keyboardType: TextInputType.visiblePassword,
              textDirection: TextDirection.ltr,
              textCapitalization: TextCapitalization.characters,
              autocorrect: false,
              maxLength: 64,
              inputFormatters: [codeFormatter],
            ),
            const SizedBox(height: 10),
            SellerInput(
              controller: controller.routingNumber,
              hint: '${l10n.profBankCode} · ${l10n.commonOptional}',
              keyboardType: TextInputType.visiblePassword,
              textDirection: TextDirection.ltr,
              textCapitalization: TextCapitalization.characters,
              autocorrect: false,
              maxLength: 64,
              inputFormatters: [codeFormatter],
            ),
            const SizedBox(height: 12),
            SellerPrimaryButton(
              label: controller.isSavingBank.value
                  ? l10n.commonSaving
                  : l10n.onbSaveBank,
              loading: controller.isSavingBank.value,
              onPressed: controller.uploadingType.value != null ||
                      controller.isSubmitting.value
                  ? null
                  : controller.addBank,
            ),
          ],
        ),
      ),
    );
  }

  Widget _submitBar(BuildContext context) {
    final l10n = context.l10n;
    return SellerStickyBar(
      child: SellerPrimaryButton(
        label: controller.isSubmitting.value
            ? l10n.onbSubmitting
            : l10n.onbSubmitForReview,
        loading: controller.isSubmitting.value,
        onPressed: controller.uploadingType.value != null ||
                controller.isSavingBank.value
            ? null
            : controller.submitForReview,
      ),
    );
  }
}

enum _DocState { missing, pending, approved, rejected }

class _RejectionBanner extends StatelessWidget {
  const _RejectionBanner({required this.reason});

  final String? reason;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 14),
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      decoration: BoxDecoration(
        color: SellerColors.dangerSoft,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: SellerColors.danger.withValues(alpha: 0.35)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PhosphorIcon(PhosphorIconsFill.warningCircle,
              size: 20, color: SellerColors.danger),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.onbRejectedTitle,
                    style: sellerText(
                        size: 14,
                        weight: FontWeight.w800,
                        color: SellerColors.danger)),
                const SizedBox(height: 3),
                if (reason != null)
                  Text(
                    l10n.onbRejectedReason(reason!),
                    style: sellerText(
                        size: 13, weight: FontWeight.w600, height: 1.4),
                  ),
                const SizedBox(height: 3),
                Text(
                  l10n.onbRejectedBody,
                  style: sellerText(
                      size: 12.5,
                      weight: FontWeight.w500,
                      height: 1.4,
                      color: SellerColors.muted),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Note extends StatelessWidget {
  const _Note({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 14),
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      decoration: BoxDecoration(
        color: SellerColors.primarySoft,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PhosphorIcon(icon, size: 18, color: SellerColors.primary),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: sellerText(
                size: 12.5,
                height: 1.45,
                weight: FontWeight.w600,
                color: SellerColors.primaryStrong,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LinkRow extends StatelessWidget {
  const _LinkRow({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
      child: Material(
        color: SellerColors.surface,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: SellerColors.border),
            ),
            child: Row(
              children: [
                PhosphorIcon(icon, size: 18, color: SellerColors.primary),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(label,
                      style: sellerText(size: 14, weight: FontWeight.w700)),
                ),
                PhosphorIcon(
                  context.isRtl
                      ? PhosphorIconsRegular.caretLeft
                      : PhosphorIconsRegular.caretRight,
                  size: 16,
                  color: SellerColors.muted,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({
    required this.label,
    required this.bg,
    required this.fg,
    this.icon,
    this.spinner = false,
  });

  final String label;
  final Color bg;
  final Color fg;
  final IconData? icon;
  final bool spinner;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (spinner) ...[
            SizedBox(
              width: 11,
              height: 11,
              child: CircularProgressIndicator(strokeWidth: 1.6, color: fg),
            ),
            const SizedBox(width: 5),
          ] else if (icon != null) ...[
            PhosphorIcon(icon!, size: 12, color: fg),
            const SizedBox(width: 4),
          ],
          Text(label,
              style: sellerText(size: 11, weight: FontWeight.w700, color: fg)),
        ],
      ),
    );
  }
}

class _ActionPill extends StatelessWidget {
  const _ActionPill({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: onTap == null ? 0.5 : 1,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
          decoration: BoxDecoration(
            color: SellerColors.primarySoft,
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: SellerColors.primary),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              PhosphorIcon(icon, size: 14, color: SellerColors.primaryStrong),
              const SizedBox(width: 5),
              Text(
                label,
                style: sellerText(
                  size: 12.5,
                  weight: FontWeight.w800,
                  color: SellerColors.primaryStrong,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DocTile extends StatelessWidget {
  const _DocTile({
    required this.done,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.trailing,
    this.requiredMark = false,
    this.warn = false,
    this.subtitleIsError = false,
  });

  final bool done;
  final bool warn;
  final IconData icon;
  final String title;
  final String subtitle;
  final bool subtitleIsError;
  final Widget trailing;
  final bool requiredMark;

  @override
  Widget build(BuildContext context) {
    final iconBg = warn
        ? SellerColors.dangerSoft
        : done
            ? SellerColors.successSoft
            : SellerColors.field;
    final iconFg = warn
        ? SellerColors.danger
        : done
            ? SellerColors.successInk
            : SellerColors.ink;
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 11),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      decoration: BoxDecoration(
        color: SellerColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: warn
              ? SellerColors.danger.withValues(alpha: 0.4)
              : SellerColors.border,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(13),
            ),
            child: Center(child: PhosphorIcon(icon, size: 22, color: iconFg)),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text.rich(
                  TextSpan(
                    style: sellerText(size: 14, weight: FontWeight.w700),
                    children: [
                      TextSpan(text: title),
                      if (requiredMark)
                        TextSpan(
                          text: ' *',
                          style: sellerText(
                            size: 14,
                            weight: FontWeight.w800,
                            color: SellerColors.danger,
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: sellerText(
                    size: 12,
                    weight: subtitleIsError ? FontWeight.w600 : FontWeight.w500,
                    color: subtitleIsError
                        ? SellerColors.danger
                        : SellerColors.muted,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          trailing,
        ],
      ),
    );
  }
}
