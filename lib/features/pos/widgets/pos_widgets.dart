import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:phosphor_icons/phosphor_icons.dart';
import 'package:rapidmart_ui/rapidmart_ui.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/money/money.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/theme/seller_colors.dart';
import '../../../core/widgets/seller_ui.dart';
import '../controllers/pos_session_controller.dart';
import '../data/pos_models.dart';

/// Wide enough for the till's two-pane layout (catalogue | cart).
bool posIsWide(BuildContext context) => MediaQuery.sizeOf(context).width >= 840;

/// A bottom sheet in the till's style, sized for a counter tablet.
Future<T?> showPosSheet<T>(BuildContext context, Widget child) =>
    showModalBottomSheet<T>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: SellerColors.surface,
      constraints: const BoxConstraints(maxWidth: 560),
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => Padding(
        padding:
            EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
        child: child,
      ),
    );

class PosSheetHeader extends StatelessWidget {
  const PosSheetHeader(this.title, {super.key, this.subtitle});
  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 18, 12, 6),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: sText(size: 18, weight: FontWeight.w800)),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(subtitle!,
                        style: sText(
                            size: 13,
                            color: SellerColors.muted,
                            weight: FontWeight.w500)),
                  ],
                ],
              ),
            ),
            IconButton(
              tooltip: context.l10n.commonClose,
              onPressed: () => Navigator.of(context).maybePop(),
              icon: PhosphorIcon(PhosphorIconsRegular.x,
                  size: 20, color: SellerColors.muted),
            ),
          ],
        ),
      );
}

/// Four to six digit PIN pad, big enough for a thumb at the counter.
class PosPinPad extends StatefulWidget {
  const PosPinPad(
      {super.key, required this.onSubmit, this.busy = false, this.error});

  final Future<void> Function(String pin) onSubmit;
  final bool busy;
  final String? error;

  @override
  State<PosPinPad> createState() => _PosPinPadState();
}

class _PosPinPadState extends State<PosPinPad> {
  String _pin = '';

  void _tap(String digit) {
    if (widget.busy || _pin.length >= 6) return;
    HapticFeedback.selectionClick();
    setState(() => _pin += digit);
    if (_pin.length == 6) _submit();
  }

  Future<void> _submit() async {
    if (_pin.length < 4 || widget.busy) return;
    final pin = _pin;
    setState(() => _pin = '');
    await widget.onSubmit(pin);
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    Widget key(Widget child, {VoidCallback? onTap, String? label}) => Semantics(
          button: true,
          label: label,
          child: Material(
            color: SellerColors.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(color: SellerColors.border),
            ),
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: onTap,
              child: SizedBox(height: 60, child: Center(child: child)),
            ),
          ),
        );

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          // Four slots, growing to five or six as a longer PIN is typed, so
          // the row stays centred under the name (PINs are 4–6 digits).
          children: List.generate(_pin.length < 4 ? 4 : _pin.length, (i) {
            final filled = i < _pin.length;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 120),
              margin: const EdgeInsets.symmetric(horizontal: 6),
              width: 14,
              height: 14,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: filled ? SellerColors.ink : Colors.transparent,
                border: Border.all(color: SellerColors.ink, width: 2),
              ),
            );
          }),
        ),
        SizedBox(
          height: 34,
          child: Center(
            child: widget.busy
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2))
                : Text(widget.error ?? '',
                    style: sText(size: 13, color: SellerColors.danger)),
          ),
        ),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 320),
          child: GridView.count(
            crossAxisCount: 3,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.7,
            children: [
              for (final d in ['1', '2', '3', '4', '5', '6', '7', '8', '9'])
                key(Text(d, style: sText(size: 24, weight: FontWeight.w700)),
                    onTap: () => _tap(d)),
              key(
                  PhosphorIcon(PhosphorIconsRegular.backspace,
                      color: SellerColors.ink),
                  label: t.posPinDelete,
                  onTap: () => setState(() => _pin =
                      _pin.isEmpty ? '' : _pin.substring(0, _pin.length - 1))),
              key(Text('0', style: sText(size: 24, weight: FontWeight.w700)),
                  onTap: () => _tap('0')),
              key(
                  PhosphorIcon(PhosphorIconsBold.check,
                      color: _pin.length >= 4
                          ? SellerColors.primary
                          : SellerColors.muted),
                  label: t.posPinEnter,
                  onTap: _submit),
            ],
          ),
        ),
      ],
    );
  }
}

/// A manager steps in: pick who, enter their PIN, get an approver token for
/// the one action waiting. Null when cancelled.
Future<String?> askManagerApproval(BuildContext context, {String? reason}) {
  final session = Get.find<PosSessionController>();
  final managers = session.managers;
  return showPosSheet<String>(
      context, _ApprovalSheet(managers: managers, reason: reason));
}

class _ApprovalSheet extends StatefulWidget {
  const _ApprovalSheet({required this.managers, this.reason});
  final List<PosStaffMember> managers;
  final String? reason;

  @override
  State<_ApprovalSheet> createState() => _ApprovalSheetState();
}

class _ApprovalSheetState extends State<_ApprovalSheet> {
  late PosStaffMember? _manager =
      widget.managers.isEmpty ? null : widget.managers.first;
  bool _busy = false;
  String? _error;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          PosSheetHeader(t.posApprovalTitle,
              subtitle: widget.reason ?? t.posApprovalBody),
          if (widget.managers.length > 1)
            SizedBox(
              height: 48,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                children: [
                  for (final m in widget.managers)
                    Padding(
                      padding: const EdgeInsetsDirectional.only(end: 8),
                      child: ChoiceChip(
                        label: Text(m.name),
                        selected: _manager?.id == m.id,
                        onSelected: (_) => setState(() => _manager = m),
                      ),
                    ),
                ],
              ),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
            child: PosPinPad(
              busy: _busy,
              error: _error,
              onSubmit: (pin) async {
                final manager = _manager;
                if (manager == null) return;
                setState(() {
                  _busy = true;
                  _error = null;
                });
                try {
                  final token = await Get.find<PosSessionController>()
                      .approve(manager, pin);
                  if (context.mounted) Navigator.of(context).pop(token);
                } catch (e) {
                  setState(() => _error = friendlyError(e));
                } finally {
                  if (mounted) setState(() => _busy = false);
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}

/// A 422 the server refused because a manager has to approve it.
bool posNeedsApproval(Object error) {
  if (error is! ApiException || error.statusCode != 422) return false;
  final keys = error.fieldErrors?.keys ?? const <String>[];
  const approvable = {'discount', 'lines', 'refund', 'type', 'counted_cash'};
  return keys.any(approvable.contains) &&
      !(Get.find<PosSessionController>().staff.value?.isManager ?? false);
}

/// Pick a product's options (size, add-ons) before it goes in the cart.
class PosOptionSheet extends StatefulWidget {
  const PosOptionSheet({super.key, required this.product, this.preselected});
  final PosProduct product;
  final int? preselected;

  @override
  State<PosOptionSheet> createState() => _PosOptionSheetState();
}

class _PosOptionSheetState extends State<PosOptionSheet> {
  late final Set<int> _picked = {
    if (widget.preselected != null) widget.preselected!
  };

  bool get _valid => widget.product.optionGroups.every((g) {
        final count = g.options.where((o) => _picked.contains(o.id)).length;
        return count >=
                (g.required ? (g.minSelect < 1 ? 1 : g.minSelect) : 0) &&
            count <= g.maxSelect;
      });

  double get _price =>
      widget.product.price +
      widget.product.optionGroups
          .expand((g) => g.options)
          .where((o) => _picked.contains(o.id))
          .fold(0.0, (s, o) => s + o.priceDelta);

  void _toggle(PosOptionGroup group, PosOption option) {
    setState(() {
      if (group.single) {
        _picked.removeAll(group.options.map((o) => o.id));
        _picked.add(option.id);
      } else if (_picked.contains(option.id)) {
        _picked.remove(option.id);
      } else if (group.options.where((o) => _picked.contains(o.id)).length <
          group.maxSelect) {
        _picked.add(option.id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          PosSheetHeader(widget.product.title,
              subtitle: Money.format(widget.product.price)),
          Flexible(
            child: ListView(
              shrinkWrap: true,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                for (final group in widget.product.optionGroups) ...[
                  Padding(
                    padding: const EdgeInsets.only(top: 12, bottom: 6),
                    child: Text(
                        group.required
                            ? '${group.name} · ${t.posRequired}'
                            : group.name,
                        style: sText(
                            size: 13,
                            weight: FontWeight.w700,
                            color: SellerColors.muted)),
                  ),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final option in group.options)
                        FilterChip(
                          label: Text(option.priceDelta == 0
                              ? option.name
                              : '${option.name}  ${option.priceDelta > 0 ? '+' : ''}${Money.format(option.priceDelta)}'),
                          selected: _picked.contains(option.id),
                          onSelected: option.available
                              ? (_) => _toggle(group, option)
                              : null,
                        ),
                    ],
                  ),
                ],
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: SellerPrimaryBtn(
              label: t.posAddForPrice(Money.format(_price)),
              icon: PhosphorIconsBold.plus,
              onPressed: _valid
                  ? () => Navigator.of(context).pop(_picked.toList())
                  : null,
            ),
          ),
        ],
      ),
    );
  }
}

/// A % or amount, with an optional reason. Null clears it; cancelling
/// returns `false` from the sheet.
class PosDiscountSheet extends StatefulWidget {
  const PosDiscountSheet(
      {super.key,
      required this.title,
      this.current,
      this.withPrice = false,
      this.listPrice});
  final String title;
  final PosDiscount? current;

  /// The line variant also offers "change price" (needs the permission).
  final bool withPrice;
  final double? listPrice;

  @override
  State<PosDiscountSheet> createState() => _PosDiscountSheetState();
}

/// What the discount sheet hands back.
sealed class PosAdjustment {}

class PosAdjustDiscount extends PosAdjustment {
  PosAdjustDiscount(this.discount);
  final PosDiscount? discount;
}

class PosAdjustPrice extends PosAdjustment {
  PosAdjustPrice(this.price, this.reason);
  final double? price;
  final String? reason;
}

class _PosDiscountSheetState extends State<PosDiscountSheet> {
  late bool _percent = widget.current?.percent ?? true;
  late final _value = TextEditingController(
      text: widget.current == null ? '' : _plain(widget.current!.value));
  late final _reason =
      TextEditingController(text: widget.current?.reason ?? '');
  bool _priceMode = false;

  static String _plain(double v) =>
      v == v.roundToDouble() ? v.toStringAsFixed(0) : '$v';

  @override
  void dispose() {
    _value.dispose();
    _reason.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final value = double.tryParse(_value.text.replaceAll(',', '.'));
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(0, 0, 0, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            PosSheetHeader(widget.title),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SegmentedButton<int>(
                segments: [
                  ButtonSegment(value: 0, label: Text(t.posPercentOff)),
                  ButtonSegment(value: 1, label: Text(t.posAmountOff)),
                  if (widget.withPrice)
                    ButtonSegment(value: 2, label: Text(t.posNewPrice)),
                ],
                selected: {_priceMode ? 2 : (_percent ? 0 : 1)},
                onSelectionChanged: (s) => setState(() {
                  _priceMode = s.first == 2;
                  _percent = s.first == 0;
                }),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
              child: TextField(
                controller: _value,
                autofocus: true,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                onChanged: (_) => setState(() {}),
                style: sText(size: 22, weight: FontWeight.w800),
                decoration: InputDecoration(
                  hintText:
                      _priceMode ? Money.format(widget.listPrice ?? 0) : '0',
                  suffixText: !_priceMode && _percent ? '%' : Money.symbol,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
              child: TextField(
                controller: _reason,
                maxLength: 120,
                decoration: InputDecoration(hintText: t.posReasonHint),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 6, 20, 0),
              child: Row(
                children: [
                  if (widget.current != null)
                    Expanded(
                      child: SellerPrimaryBtn(
                        label: t.posRemove,
                        ghost: true,
                        onPressed: () =>
                            Navigator.of(context).pop(PosAdjustDiscount(null)),
                      ),
                    ),
                  if (widget.current != null) const SizedBox(width: 10),
                  Expanded(
                    child: SellerPrimaryBtn(
                      label: t.posApply,
                      onPressed: value == null ||
                              value <= 0 ||
                              (!_priceMode && _percent && value > 100)
                          ? null
                          : () => Navigator.of(context).pop(_priceMode
                              ? PosAdjustPrice(value, _reason.text.trim())
                              : PosAdjustDiscount(PosDiscount(
                                  percent: _percent,
                                  value: value,
                                  reason: _reason.text.trim()))),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Camera barcode scanning; returns the first code read.
class PosScannerSheet extends StatefulWidget {
  const PosScannerSheet({super.key});

  @override
  State<PosScannerSheet> createState() => _PosScannerSheetState();
}

class _PosScannerSheetState extends State<PosScannerSheet> {
  final _controller = MobileScannerController(formats: const [
    BarcodeFormat.ean13,
    BarcodeFormat.ean8,
    BarcodeFormat.upcA,
    BarcodeFormat.upcE,
    BarcodeFormat.code128,
    BarcodeFormat.code39,
    BarcodeFormat.qrCode,
  ]);
  bool _done = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          PosSheetHeader(context.l10n.posScanTitle,
              subtitle: context.l10n.posScanBody),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: AspectRatio(
                aspectRatio: 4 / 3,
                child: MobileScanner(
                  controller: _controller,
                  onDetect: (capture) {
                    final code = capture.barcodes.firstOrNull?.rawValue;
                    if (_done || code == null || code.isEmpty) return;
                    _done = true;
                    HapticFeedback.mediumImpact();
                    Navigator.of(context).pop(code);
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// A USB/Bluetooth barcode scanner types the code fast and ends with Enter.
/// Collects such bursts anywhere on the till (no field needs focus) and
/// hands each finished code to [onCode]; ordinary typing in a text field
/// is left alone.
class PosScannerListener extends StatefulWidget {
  const PosScannerListener(
      {super.key, required this.onCode, required this.child});
  final void Function(String code) onCode;
  final Widget child;

  @override
  State<PosScannerListener> createState() => _PosScannerListenerState();
}

class _PosScannerListenerState extends State<PosScannerListener> {
  final _buffer = StringBuffer();
  DateTime _last = DateTime.fromMillisecondsSinceEpoch(0);

  @override
  void initState() {
    super.initState();
    HardwareKeyboard.instance.addHandler(_onKey);
  }

  @override
  void dispose() {
    HardwareKeyboard.instance.removeHandler(_onKey);
    super.dispose();
  }

  bool _onKey(KeyEvent event) {
    if (event is! KeyDownEvent) return false;
    // A text field has focus: that's a person typing.
    final focus = FocusManager.instance.primaryFocus?.context?.widget;
    if (focus is EditableText) return false;

    final now = DateTime.now();
    // Scanners send a character every few ms; a gap means a new code.
    if (now.difference(_last) > const Duration(milliseconds: 80)) {
      _buffer.clear();
    }
    _last = now;

    if (event.logicalKey == LogicalKeyboardKey.enter ||
        event.logicalKey == LogicalKeyboardKey.numpadEnter) {
      final code = _buffer.toString();
      _buffer.clear();
      if (code.length >= 4) {
        widget.onCode(code);
        return true;
      }
      return false;
    }
    final char = event.character;
    if (char != null &&
        char.length == 1 &&
        RegExp(r'[0-9A-Za-z\-]').hasMatch(char)) {
      _buffer.write(char);
    }
    return false;
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

/// Find a customer by phone; returns their masked name and the token that
/// attaches them to the sale.
class PosCustomerSheet extends StatefulWidget {
  const PosCustomerSheet({super.key});

  @override
  State<PosCustomerSheet> createState() => _PosCustomerSheetState();
}

class _PosCustomerSheetState extends State<PosCustomerSheet> {
  final _phone = TextEditingController();
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _phone.dispose();
    super.dispose();
  }

  /// The customer's Taste Track pass: scanned from their app's QR.
  Future<void> _scanPass() async {
    final code = await showPosSheet<String>(context, const PosScannerSheet());
    if (code == null || !mounted) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final found = await Get.find<PosSessionController>()
          .repo
          .readPass(posPassCode(code) ?? code);
      if (!mounted) return;
      if (found == null) {
        setState(() => _error = context.l10n.posPassExpired);
      } else {
        Navigator.of(context).pop(found);
      }
    } catch (e) {
      setState(() => _error = friendlyError(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _find() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final found = await Get.find<PosSessionController>()
          .repo
          .lookupCustomer(_phone.text.trim());
      if (!mounted) return;
      if (found == null) {
        setState(() => _error = context.l10n.posCustomerNotFound);
      } else {
        Navigator.of(context).pop(found);
      }
    } catch (e) {
      setState(() => _error = friendlyError(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            PosSheetHeader(t.posAddCustomer, subtitle: t.posAddCustomerBody),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: TextField(
                controller: _phone,
                autofocus: true,
                keyboardType: TextInputType.phone,
                onSubmitted: (_) => _find(),
                decoration: InputDecoration(
                    hintText: t.posPhoneHint, errorText: _error),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
              child: SellerPrimaryBtn(
                  label: t.posFindCustomer, loading: _busy, onPressed: _find),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
              child: SellerPrimaryBtn(
                label: t.posScanPass,
                icon: PhosphorIconsRegular.qrCode,
                ghost: true,
                onPressed: _busy ? null : _scanPass,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The code inside a customer's Taste Track pass QR (`rapidmart-pass:CODE`);
/// null when [scanned] isn't one.
String? posPassCode(String scanned) {
  const prefix = 'rapidmart-pass:';
  return scanned.startsWith(prefix) ? scanned.substring(prefix.length) : null;
}

/// A money amount typed at the till.
double? posParseAmount(String text) =>
    double.tryParse(text.trim().replaceAll(',', '.'));

void posToastError(Object error) => RapidToast.error(friendlyError(error));

/// Under the till's bar while it's offline or has sales still to sync
/// (docs/POS_PLAN.md §9). Hidden when all is well.
class PosOfflineBanner extends StatelessWidget {
  const PosOfflineBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final session = Get.find<PosSessionController>();
    return Obx(() {
      final offline = session.sellsOffline;
      final waiting = session.waitingCount;
      final failed = session.queue.length - waiting;
      if (!offline && waiting == 0 && failed == 0) {
        return const SizedBox.shrink();
      }
      return Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: offline ? SellerColors.warningSoft : SellerColors.surface,
          border: Border(bottom: BorderSide(color: SellerColors.border)),
        ),
        padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 8, 8),
        child: Row(
          children: [
            PhosphorIcon(
                offline
                    ? PhosphorIconsBold.cloudSlash
                    : PhosphorIconsBold.cloudArrowUp,
                size: 18,
                color: SellerColors.ink),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                [
                  if (offline) t.posOfflineBanner,
                  if (waiting > 0) t.posOfflineWaiting(waiting),
                  if (failed > 0) '${t.posOfflineNotSynced}: $failed',
                ].join(' · '),
                style: sText(size: 12.5, weight: FontWeight.w600),
              ),
            ),
            if (waiting > 0)
              session.syncing.value
                  ? const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      child: SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2)),
                    )
                  : TextButton(
                      onPressed: session.syncNow,
                      child: Text(t.posOfflineSyncNow)),
          ],
        ),
      );
    });
  }
}

/// A scale label barcode (docs/POS_PLAN.md §19): EAN-13 starting with 2,
/// then a flag digit, the item's 5-digit scale code and 5 digits of weight
/// (grams) or price (the currency's smallest unit), then a check digit.
({String plu, int value})? posScaleLabel(String code, String mode) {
  if (mode == 'off' || !RegExp(r'^2\d{12}$').hasMatch(code)) return null;
  return (plu: code.substring(2, 7), value: int.parse(code.substring(7, 12)));
}

/// The weight of one weighing, in kilograms.
class PosWeightSheet extends StatefulWidget {
  const PosWeightSheet({super.key, required this.product, this.current});
  final PosProduct product;
  final double? current;

  @override
  State<PosWeightSheet> createState() => _PosWeightSheetState();
}

class _PosWeightSheetState extends State<PosWeightSheet> {
  late final _kg = TextEditingController(
      text: widget.current == null ? '' : widget.current!.toStringAsFixed(3));

  @override
  void dispose() {
    _kg.dispose();
    super.dispose();
  }

  double? get _weight {
    final v = posParseAmount(_kg.text);
    return v == null || v <= 0 ? null : (v * 1000).roundToDouble() / 1000;
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final weight = _weight;
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
            bottom: MediaQuery.viewInsetsOf(context).bottom + 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            PosSheetHeader(t.posWeighTitle(widget.product.title)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(t.posPerKg(Money.format(widget.product.price)),
                      style: sText(size: 13, color: SellerColors.muted)),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _kg,
                    autofocus: true,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    onChanged: (_) => setState(() {}),
                    style: sText(size: 22, weight: FontWeight.w800),
                    decoration: InputDecoration(
                        labelText: t.posWeightKg, suffixText: 'kg'),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    children: [
                      for (final kg in const [0.25, 0.5, 1.0, 2.0])
                        ActionChip(
                          label:
                              Text('${kg.toStringAsFixed(kg < 1 ? 2 : 0)} kg'),
                          onPressed: () =>
                              setState(() => _kg.text = kg.toStringAsFixed(3)),
                        ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  SellerPrimaryBtn(
                    label: weight == null
                        ? t.posWeigh
                        : '${t.posAdd} · ${Money.format(widget.product.price * weight)}',
                    icon: PhosphorIconsBold.scales,
                    onPressed: weight == null
                        ? null
                        : () => Navigator.of(context).pop(weight),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
