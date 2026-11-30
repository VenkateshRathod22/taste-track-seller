import 'package:flutter/material.dart';
import 'package:phosphor_icons/phosphor_icons.dart';
import 'package:rapidmart_ui/rapidmart_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/money/money.dart';
import '../../../core/models/seller_order.dart';
import '../../../core/theme/seller_colors.dart';
import '../../../core/widgets/seller_ui.dart';
import '../../../core/network/media_url.dart';

/// Order action button with disabled and in-flight states (the shared
/// [SellerPrimaryBtn] has neither).
class OrderActionButton extends StatelessWidget {
  const OrderActionButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.ghost = false,
    this.danger = false,
    this.small = false,
    this.busy = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool ghost;
  final bool danger;
  final bool small;

  /// Shows a spinner in place of the icon.
  final bool busy;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null && !busy;
    final bg = danger
        ? SellerColors.danger
        : ghost
            ? SellerColors.field
            : SellerColors.primary;
    final fg = (danger || !ghost) ? SellerColors.onPrimary : SellerColors.ink;
    return Opacity(
      opacity: enabled || busy ? 1 : 0.5,
      child: Material(
        color: bg,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          onTap: enabled ? onPressed : null,
          borderRadius: BorderRadius.circular(14),
          child: Padding(
            padding: EdgeInsets.symmetric(
              vertical: small ? 11 : 13,
              horizontal: small ? 12 : 16,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (busy) ...[
                  SizedBox(
                    width: small ? 14 : 16,
                    height: small ? 14 : 16,
                    child: CircularProgressIndicator(strokeWidth: 2, color: fg),
                  ),
                  const SizedBox(width: 8),
                ] else if (icon != null) ...[
                  PhosphorIcon(icon!, size: small ? 15 : 17, color: fg),
                  const SizedBox(width: 7),
                ],
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: sText(
                      size: small ? 13 : 14,
                      weight: FontWeight.w800,
                      color: fg,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Badge for an order's exact status.
class OrderStatusBadge extends StatelessWidget {
  const OrderStatusBadge({super.key, required this.order});

  final SellerOrder order;

  @override
  Widget build(BuildContext context) {
    return SellerBadge(
      label: order.statusLabelOf(context.l10n),
      variant: switch (order.status) {
        SellerOrderStatus.neu => SellerBadgeVariant.neu,
        SellerOrderStatus.preparing => SellerBadgeVariant.warning,
        SellerOrderStatus.ready => SellerBadgeVariant.success,
        SellerOrderStatus.done => SellerBadgeVariant.neutral,
        SellerOrderStatus.cancelled => SellerBadgeVariant.danger,
      },
    );
  }
}

/// The product photo for an order line, or a neutral icon without one.
class OrderItemThumb extends StatelessWidget {
  const OrderItemThumb({super.key, this.imageUrl, this.size = 46});

  final String? imageUrl;
  final double size;

  @override
  Widget build(BuildContext context) {
    final placeholder = Center(
      child: PhosphorIcon(PhosphorIconsRegular.package,
          size: size * 0.43, color: SellerColors.muted),
    );
    final url = mediaUrl(imageUrl);
    return Container(
      width: size,
      height: size,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: SellerColors.field,
        borderRadius: BorderRadius.circular(14),
      ),
      child: url == null
          ? placeholder
          : Image.network(
              url,
              fit: BoxFit.cover,
              cacheWidth: (size * 3).round(),
              errorBuilder: (_, __, ___) => placeholder,
            ),
    );
  }
}

/// Opens the dialer for [phone].
Future<void> callPhone(String phone) async {
  final cleaned = phone.replaceAll(RegExp(r'[^0-9+]'), '');
  if (cleaned.isEmpty) return;
  var ok = false;
  try {
    ok = await launchUrl(Uri(scheme: 'tel', path: cleaned));
  } catch (_) {}
  if (!ok) {
    RapidToast.error(phone, title: l10n.ordCallFailed);
  }
}

Widget _sheetHandle() => Center(
      child: Container(
        width: 38,
        height: 4,
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: SellerColors.border,
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );

Future<T?> _showSheet<T>(BuildContext context, WidgetBuilder builder) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    backgroundColor: SellerColors.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (sheetContext) => Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.viewInsetsOf(sheetContext).bottom,
      ),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
          child: builder(sheetContext),
        ),
      ),
    ),
  );
}

/// Asks how long the order will take. Returns the minutes, or null when the
/// seller backs out. Pre-selects the store's usual prep time when known; any
/// other time (1–240 min, the server's range) can be typed.
Future<int?> showAcceptSheet(BuildContext context, {int? storePrepMinutes}) {
  return _showSheet<int>(
      context, (_) => _AcceptSheet(storePrepMinutes: storePrepMinutes));
}

class _AcceptSheet extends StatefulWidget {
  const _AcceptSheet({this.storePrepMinutes});

  final int? storePrepMinutes;

  @override
  State<_AcceptSheet> createState() => _AcceptSheetState();
}

class _AcceptSheetState extends State<_AcceptSheet> {
  static const _presets = [15, 20, 30, 45];
  static const maxMinutes = 240;

  final _custom = TextEditingController();
  late int _selected;
  bool _typing = false;

  int? get _store {
    final m = widget.storePrepMinutes;
    return m != null && m > 0 && m <= maxMinutes ? m : null;
  }

  @override
  void initState() {
    super.initState();
    _selected = _store ?? 20;
  }

  @override
  void dispose() {
    _custom.dispose();
    super.dispose();
  }

  int? get _customMinutes {
    final parsed = Money.parseInt(_custom.text);
    if (parsed == null || parsed < 1 || parsed > maxMinutes) return null;
    return parsed;
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final options = {..._presets, if (_store != null) _store!}.toList()..sort();
    final minutes = _typing ? _customMinutes : _selected;
    final customInvalid =
        _typing && _custom.text.trim().isNotEmpty && minutes == null;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sheetHandle(),
        Text(t.ordAcceptTitle, style: sText(size: 18, weight: FontWeight.w800)),
        const SizedBox(height: 6),
        Text(
          t.ordAcceptBody,
          style: sText(
              size: 13,
              weight: FontWeight.w500,
              color: SellerColors.muted,
              height: 1.4),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final m in options)
              _PrepChip(
                label: t.ordPrepMinutes(m),
                caption: m == _store ? t.ordPrepStoreDefault : null,
                active: !_typing && m == _selected,
                onTap: () => setState(() {
                  _typing = false;
                  _selected = m;
                  FocusScope.of(context).unfocus();
                }),
              ),
            _PrepChip(
              label: t.ordPrepCustom,
              active: _typing,
              onTap: () => setState(() => _typing = true),
            ),
          ],
        ),
        if (_typing) ...[
          const SizedBox(height: 12),
          TextField(
            controller: _custom,
            autofocus: true,
            keyboardType: TextInputType.number,
            onChanged: (_) => setState(() {}),
            style: sText(size: 15, weight: FontWeight.w700),
            decoration: InputDecoration(
              hintText: t.ordPrepCustomHint,
              suffixText: t.ordPrepCustomSuffix,
              errorText:
                  customInvalid ? t.ordPrepCustomInvalid(maxMinutes) : null,
              filled: true,
              fillColor: SellerColors.field,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ],
        const SizedBox(height: 20),
        OrderActionButton(
          label: minutes == null
              ? t.ordAccept
              : t.ordAcceptWithTime(t.ordPrepMinutes(minutes)),
          icon: PhosphorIconsBold.check,
          onPressed:
              minutes == null ? null : () => Navigator.of(context).pop(minutes),
        ),
      ],
    );
  }
}

class _PrepChip extends StatelessWidget {
  const _PrepChip({
    required this.label,
    required this.active,
    required this.onTap,
    this.caption,
  });

  final String label;
  final String? caption;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minWidth: 72),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: active ? SellerColors.primarySoft : SellerColors.field,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: active ? SellerColors.primary : SellerColors.border,
            width: active ? 1.5 : 1,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: sText(
                size: 14,
                weight: FontWeight.w800,
                color: active ? SellerColors.primaryStrong : SellerColors.ink,
              ),
            ),
            if (caption != null)
              Text(
                caption!,
                style: sText(
                    size: 10.5,
                    weight: FontWeight.w600,
                    color: SellerColors.muted),
              ),
          ],
        ),
      ),
    );
  }
}

/// What the seller picked in the reject sheet: a reason code the server
/// renders in the customer's language, plus an optional note.
class RejectReason {
  const RejectReason(this.code, [this.note]);

  /// `out_of_stock`, `too_busy`, `closing_soon`, `item_issue` or `other`.
  final String code;
  final String? note;
}

/// Confirms a rejection. Returns the reason to send, or null when the
/// seller backs out.
Future<RejectReason?> showRejectSheet(BuildContext context) {
  return _showSheet<RejectReason>(context, (_) => const _RejectSheet());
}

class _RejectSheet extends StatefulWidget {
  const _RejectSheet();

  @override
  State<_RejectSheet> createState() => _RejectSheetState();
}

class _RejectSheetState extends State<_RejectSheet> {
  final _note = TextEditingController();
  int? _selected;

  static const _codes = [
    'out_of_stock',
    'too_busy',
    'closing_soon',
    'item_issue',
    'other',
  ];

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final reasons = [
      t.ordRejectReasonOutOfStock,
      t.ordRejectReasonTooBusy,
      t.ordRejectReasonClosing,
      t.ordRejectReasonItemIssue,
      t.ordRejectReasonOther,
    ];
    final isOther = _selected == reasons.length - 1;
    final canSubmit =
        _selected != null && (!isOther || _note.text.trim().isNotEmpty);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sheetHandle(),
        Text(t.ordRejectTitle, style: sText(size: 18, weight: FontWeight.w800)),
        const SizedBox(height: 6),
        Text(
          t.ordRejectBody,
          style: sText(
              size: 13,
              weight: FontWeight.w500,
              color: SellerColors.muted,
              height: 1.4),
        ),
        const SizedBox(height: 12),
        for (var i = 0; i < reasons.length; i++)
          InkWell(
            onTap: () => setState(() => _selected = i),
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Row(
                children: [
                  PhosphorIcon(
                    _selected == i
                        ? PhosphorIconsFill.radioButton
                        : PhosphorIconsRegular.circle,
                    size: 20,
                    color: _selected == i
                        ? SellerColors.danger
                        : SellerColors.muted,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(reasons[i],
                        style: sText(size: 14, weight: FontWeight.w600)),
                  ),
                ],
              ),
            ),
          ),
        const SizedBox(height: 8),
        TextField(
          controller: _note,
          maxLength: 300,
          minLines: 2,
          maxLines: 4,
          onChanged: (_) => setState(() {}),
          style: sText(size: 14, weight: FontWeight.w500),
          decoration: InputDecoration(
            hintText: t.ordRejectNoteHint,
            hintStyle: sText(
                size: 13.5, weight: FontWeight.w500, color: SellerColors.muted),
            filled: true,
            fillColor: SellerColors.field,
            counterStyle: sText(size: 11, color: SellerColors.muted),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: OrderActionButton(
                label: t.commonCancel,
                ghost: true,
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: OrderActionButton(
                label: t.ordRejectConfirm,
                danger: true,
                onPressed: canSubmit
                    ? () {
                        final note = _note.text.trim();
                        Navigator.of(context).pop(RejectReason(
                          _codes[_selected!],
                          note.isEmpty ? null : note,
                        ));
                      }
                    : null,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// A reason the shop can give for cancelling an accepted order.
class CancelReasonOption {
  const CancelReasonOption(this.code, this.label);

  final String code;
  final String label;

  /// "Other" needs a note.
  bool get needsNote => code == 'other';
}

/// Why the shop cancels an accepted order: the server's
/// `SellerRejectReason` codes (the customer reads them in their language).
List<CancelReasonOption> defaultCancelReasons(AppLocalizations t) => [
      CancelReasonOption('out_of_stock', t.ordCancelReasonItemUnavailable),
      CancelReasonOption('too_busy', t.ordRejectReasonTooBusy),
      CancelReasonOption('closing_soon', t.ordCancelReasonClosing),
      CancelReasonOption('item_issue', t.ordRejectReasonItemIssue),
      CancelReasonOption('other', t.ordRejectReasonOther),
    ];

/// Confirms cancelling an order the shop already accepted. Returns the
/// reason, or null when the seller backs out.
Future<RejectReason?> showCancelAcceptedSheet(
    BuildContext context, List<CancelReasonOption> reasons) {
  return _showSheet<RejectReason>(
      context, (_) => CancelAcceptedSheet(reasons: reasons));
}

class CancelAcceptedSheet extends StatefulWidget {
  const CancelAcceptedSheet({super.key, required this.reasons});

  final List<CancelReasonOption> reasons;

  @override
  State<CancelAcceptedSheet> createState() => _CancelAcceptedSheetState();
}

class _CancelAcceptedSheetState extends State<CancelAcceptedSheet> {
  final _note = TextEditingController();
  int? _selected;

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final reasons = widget.reasons;
    final picked = _selected == null ? null : reasons[_selected!];
    final canSubmit =
        picked != null && (!picked.needsNote || _note.text.trim().isNotEmpty);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sheetHandle(),
        Text(t.ordCancelTitle, style: sText(size: 18, weight: FontWeight.w800)),
        const SizedBox(height: 6),
        Text(
          t.ordCancelBody,
          style: sText(
              size: 13,
              weight: FontWeight.w500,
              color: SellerColors.muted,
              height: 1.4),
        ),
        const SizedBox(height: 12),
        for (var i = 0; i < reasons.length; i++)
          InkWell(
            key: ValueKey('cancel-reason-${reasons[i].code}'),
            onTap: () => setState(() => _selected = i),
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Row(
                children: [
                  PhosphorIcon(
                    _selected == i
                        ? PhosphorIconsFill.radioButton
                        : PhosphorIconsRegular.circle,
                    size: 20,
                    color: _selected == i
                        ? SellerColors.danger
                        : SellerColors.muted,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(reasons[i].label,
                        style: sText(size: 14, weight: FontWeight.w600)),
                  ),
                ],
              ),
            ),
          ),
        const SizedBox(height: 8),
        TextField(
          controller: _note,
          maxLength: 300,
          minLines: 2,
          maxLines: 4,
          onChanged: (_) => setState(() {}),
          style: sText(size: 14, weight: FontWeight.w500),
          decoration: InputDecoration(
            hintText: t.ordRejectNoteHint,
            hintStyle: sText(
                size: 13.5, weight: FontWeight.w500, color: SellerColors.muted),
            filled: true,
            fillColor: SellerColors.field,
            counterStyle: sText(size: 11, color: SellerColors.muted),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: OrderActionButton(
                label: t.ordCancelKeep,
                ghost: true,
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: OrderActionButton(
                label: t.ordCancelConfirm,
                danger: true,
                onPressed: canSubmit
                    ? () {
                        final note = _note.text.trim();
                        Navigator.of(context).pop(RejectReason(
                          picked.code,
                          note.isEmpty ? null : note,
                        ));
                      }
                    : null,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// "Scheduled · Tomorrow, 7:30 – 8:00 PM" on a scheduled order.
class ScheduledOrderStrip extends StatelessWidget {
  const ScheduledOrderStrip({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: SellerColors.primarySoft,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          PhosphorIcon(PhosphorIconsFill.calendarCheck,
              size: 16, color: SellerColors.primaryStrong),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              context.l10n.ordScheduledFor(label),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: sText(
                  size: 12.5,
                  weight: FontWeight.w700,
                  color: SellerColors.primaryStrong),
            ),
          ),
        ],
      ),
    );
  }
}
