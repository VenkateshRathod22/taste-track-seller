import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/widgets/load_error.dart';
import '../../../core/money/money.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/theme/seller_colors.dart';
import '../../../core/widgets/seller_ui.dart';
import '../../../shell/ui_helpers.dart';
import '../controllers/pos_register_controller.dart';
import '../controllers/pos_session_controller.dart';
import '../data/pos_models.dart';
import '../widgets/pos_widgets.dart';
import 'pos_register_screen.dart';

/// The POS entry (docs/POS_PLAN.md §6.1): walks a till from nothing to
/// selling — first-time setup, which till this device is, a cashier's PIN,
/// an open shift — then shows the register. Owns the till session while open.
class PosGateScreen extends StatefulWidget {
  const PosGateScreen({super.key});

  @override
  State<PosGateScreen> createState() => _PosGateScreenState();
}

class _PosGateScreenState extends State<PosGateScreen> {
  late final PosSessionController session;

  @override
  void initState() {
    super.initState();
    session = Get.put(PosSessionController());
    Get.put(PosRegisterController(session: session));
    // A till stays on while it's open.
    WakelockPlus.enable();
  }

  @override
  void dispose() {
    WakelockPlus.disable();
    Get.delete<PosRegisterController>();
    Get.delete<PosSessionController>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: sellerOverlayStyle(),
      child: Obx(() {
        final stage = session.stage.value;
        if (stage == PosStage.ready) {
          return Listener(
              onPointerDown: (_) => session.touch(),
              child: const PosRegisterScreen());
        }
        return Scaffold(
          backgroundColor: SellerColors.surface,
          body: SafeArea(
            child: Column(
              children: [
                _TopBar(showLock: stage == PosStage.needsShift),
                Expanded(
                  child: Center(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(20),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 440),
                        child: switch (stage) {
                          PosStage.loading => const Padding(
                              padding: EdgeInsets.all(40),
                              child:
                                  Center(child: CircularProgressIndicator())),
                          PosStage.error =>
                            LoadErrorPage(onRetry: session.load),
                          PosStage.needsSetup => const _SetupView(),
                          PosStage.needsRegister => const _PickRegisterView(),
                          PosStage.locked => const _LockView(),
                          PosStage.needsShift => const _OpenShiftView(),
                          PosStage.ready => const SizedBox.shrink(),
                        },
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({this.showLock = false});
  final bool showLock;

  @override
  Widget build(BuildContext context) {
    final session = Get.find<PosSessionController>();
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 8, 16, 0),
      child: Row(
        children: [
          IconButton(
            tooltip: context.l10n.commonBack,
            onPressed: popPage,
            icon: PhosphorIcon(context.isRtl
                ? PhosphorIconsRegular.arrowRight
                : PhosphorIconsRegular.arrowLeft),
          ),
          Expanded(
            child: Obx(() => Text(
                  session.boot.value?.storeName ?? context.l10n.posTitle,
                  style: sText(size: 16, weight: FontWeight.w800),
                  overflow: TextOverflow.ellipsis,
                )),
          ),
          if (showLock)
            TextButton.icon(
              onPressed: session.lock,
              icon: const PhosphorIcon(PhosphorIconsRegular.lock, size: 18),
              label: Text(context.l10n.posLock),
            ),
        ],
      ),
    );
  }
}

/// First time: the owner's manager profile and PIN, and this till's name.
class _SetupView extends StatefulWidget {
  const _SetupView();

  @override
  State<_SetupView> createState() => _SetupViewState();
}

class _SetupViewState extends State<_SetupView> {
  final _name = TextEditingController();
  final _pin = TextEditingController();
  final _pin2 = TextEditingController();
  final _till = TextEditingController();
  bool _busy = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _till.text = l10n.posDefaultTillName;
  }

  @override
  void dispose() {
    for (final c in [_name, _pin, _pin2, _till]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    final t = context.l10n;
    final pin = _pin.text.trim();
    if (_name.text.trim().isEmpty || !RegExp(r'^\d{4,6}$').hasMatch(pin)) {
      setState(() => _error = t.posSetupPinRule);
      return;
    }
    if (pin != _pin2.text.trim()) {
      setState(() => _error = t.posSetupPinMismatch);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await Get.find<PosSessionController>().setUp(
        name: _name.text.trim(),
        pin: pin,
        tillName: _till.text.trim().isEmpty
            ? t.posDefaultTillName
            : _till.text.trim(),
      );
    } catch (e) {
      setState(() => _error = friendlyError(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    InputDecoration deco(String hint) => InputDecoration(hintText: hint);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(
            child: PhosphorIcon(PhosphorIconsDuotone.cashRegister,
                size: 56, color: SellerColors.primary)),
        const SizedBox(height: 12),
        Text(t.posSetupTitle,
            textAlign: TextAlign.center,
            style: sText(size: 22, weight: FontWeight.w800)),
        const SizedBox(height: 6),
        Text(t.posSetupBody,
            textAlign: TextAlign.center,
            style: sText(
                size: 14, color: SellerColors.muted, weight: FontWeight.w500)),
        const SizedBox(height: 22),
        TextField(
            controller: _name,
            textCapitalization: TextCapitalization.words,
            decoration: deco(t.posSetupNameHint)),
        const SizedBox(height: 10),
        TextField(
          controller: _pin,
          obscureText: true,
          keyboardType: TextInputType.number,
          maxLength: 6,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: deco(t.posSetupPinHint),
        ),
        TextField(
          controller: _pin2,
          obscureText: true,
          keyboardType: TextInputType.number,
          maxLength: 6,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: deco(t.posSetupPinAgainHint),
        ),
        TextField(controller: _till, decoration: deco(t.posTillNameHint)),
        if (_error != null) ...[
          const SizedBox(height: 10),
          Text(_error!, style: sText(size: 13, color: SellerColors.danger)),
        ],
        const SizedBox(height: 18),
        SellerPrimaryBtn(
            label: t.posSetupStart, loading: _busy, onPressed: _save),
      ],
    );
  }
}

/// Which till is this device? Pick one, or add one.
class _PickRegisterView extends StatelessWidget {
  const _PickRegisterView();

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final session = Get.find<PosSessionController>();
    final tills = session.boot.value?.registers ?? const <PosRegisterInfo>[];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(t.posPickTillTitle,
            textAlign: TextAlign.center,
            style: sText(size: 22, weight: FontWeight.w800)),
        const SizedBox(height: 6),
        Text(t.posPickTillBody,
            textAlign: TextAlign.center,
            style: sText(
                size: 14, color: SellerColors.muted, weight: FontWeight.w500)),
        const SizedBox(height: 18),
        for (final till in tills)
          SellerCard(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(14),
            onTap: () => session.useRegister(till),
            child: Row(
              children: [
                PhosphorIcon(PhosphorIconsRegular.cashRegister,
                    color: SellerColors.primary),
                const SizedBox(width: 12),
                Expanded(
                    child: Text(till.name,
                        style: sText(size: 15, weight: FontWeight.w700))),
                if (till.openShift != null) SellerBadge(label: t.posShiftOpen),
              ],
            ),
          ),
        const SizedBox(height: 6),
        SellerPrimaryBtn(
          label: t.posAddTill,
          ghost: true,
          icon: PhosphorIconsBold.plus,
          onPressed: () async {
            final name = await _askName(context);
            if (name == null || name.isEmpty) return;
            try {
              await session.createRegister(name);
            } catch (e) {
              posToastError(e);
            }
          },
        ),
      ],
    );
  }

  Future<String?> _askName(BuildContext context) {
    final controller =
        TextEditingController(text: context.l10n.posDefaultTillName);
    return showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(ctx.l10n.posAddTill),
        content: TextField(
            controller: controller,
            autofocus: true,
            decoration: InputDecoration(hintText: ctx.l10n.posTillNameHint)),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(ctx.l10n.commonCancel)),
          TextButton(
              onPressed: () => Navigator.pop(ctx, controller.text.trim()),
              child: Text(ctx.l10n.posAdd)),
        ],
      ),
    );
  }
}

/// Who's at the till: pick your name, enter your PIN.
class _LockView extends StatefulWidget {
  const _LockView();

  @override
  State<_LockView> createState() => _LockViewState();
}

class _LockViewState extends State<_LockView> {
  PosStaffMember? _who;
  bool _busy = false;
  String? _error;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final session = Get.find<PosSessionController>();
    final staff = session.boot.value?.staff ?? const <PosStaffMember>[];
    _who ??= staff.length == 1 ? staff.first : null;

    if (_who == null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(t.posWhoIsSelling,
              textAlign: TextAlign.center,
              style: sText(size: 22, weight: FontWeight.w800)),
          const SizedBox(height: 4),
          Text(session.register.value?.name ?? '',
              textAlign: TextAlign.center,
              style: sText(size: 14, color: SellerColors.muted)),
          const SizedBox(height: 18),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 12,
            runSpacing: 12,
            children: [
              for (final member in staff)
                SizedBox(
                  width: 120,
                  child: SellerCard(
                    margin: EdgeInsets.zero,
                    padding:
                        const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
                    onTap: () => setState(() => _who = member),
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 24,
                          backgroundColor: SellerColors.border,
                          child: Text(
                              member.name.isEmpty
                                  ? '?'
                                  : member.name.characters.first.toUpperCase(),
                              style: sText(
                                  size: 18,
                                  weight: FontWeight.w800,
                                  color: SellerColors.primary)),
                        ),
                        const SizedBox(height: 8),
                        Text(member.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: sText(size: 14, weight: FontWeight.w700)),
                        Text(member.isManager ? t.posManager : t.posCashier,
                            style: sText(
                                size: 12,
                                color: SellerColors.muted,
                                weight: FontWeight.w500)),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ],
      );
    }

    return Column(
      children: [
        Text(t.posHelloName(_who!.name),
            textAlign: TextAlign.center,
            style: sText(size: 22, weight: FontWeight.w800)),
        const SizedBox(height: 4),
        Text(t.posEnterPin,
            style: sText(
                size: 14, color: SellerColors.muted, weight: FontWeight.w500)),
        const SizedBox(height: 18),
        PosPinPad(
          busy: _busy,
          error: _error,
          onSubmit: (pin) async {
            setState(() {
              _busy = true;
              _error = null;
            });
            try {
              await session.unlock(_who!, pin);
            } catch (e) {
              if (mounted) setState(() => _error = friendlyError(e));
            } finally {
              if (mounted) setState(() => _busy = false);
            }
          },
        ),
        if (staff.length > 1)
          TextButton(
              onPressed: () => setState(() => _who = null),
              child: Text(t.posNotYou)),
      ],
    );
  }
}

/// Open the shift: count the float in the drawer.
class _OpenShiftView extends StatefulWidget {
  const _OpenShiftView();

  @override
  State<_OpenShiftView> createState() => _OpenShiftViewState();
}

class _OpenShiftViewState extends State<_OpenShiftView> {
  final _float = TextEditingController();
  bool _busy = false;

  @override
  void dispose() {
    _float.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final session = Get.find<PosSessionController>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(t.posOpenShiftTitle,
            textAlign: TextAlign.center,
            style: sText(size: 22, weight: FontWeight.w800)),
        const SizedBox(height: 6),
        Text(
            t.posOpenShiftBody(session.staff.value?.name ?? '',
                session.register.value?.name ?? ''),
            textAlign: TextAlign.center,
            style: sText(
                size: 14, color: SellerColors.muted, weight: FontWeight.w500)),
        const SizedBox(height: 20),
        TextField(
          controller: _float,
          autofocus: true,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          style: sText(size: 24, weight: FontWeight.w800),
          textAlign: TextAlign.center,
          decoration: InputDecoration(
              hintText: Money.format(0), prefixText: '${Money.symbol} '),
        ),
        const SizedBox(height: 18),
        SellerPrimaryBtn(
          label: t.posOpenShift,
          loading: _busy,
          onPressed: () async {
            setState(() => _busy = true);
            try {
              await session.openShift(posParseAmount(_float.text) ?? 0);
            } catch (e) {
              if (!session.handleLocked(e)) posToastError(e);
            } finally {
              if (mounted) setState(() => _busy = false);
            }
          },
        ),
      ],
    );
  }
}
