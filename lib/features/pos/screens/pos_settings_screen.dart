import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';
import 'package:rapidmart_ui/rapidmart_ui.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/theme/seller_colors.dart';
import '../../../core/widgets/seller_ui.dart';
import '../controllers/pos_session_controller.dart';
import '../data/pos_models.dart';
import '../printing/receipt_printer.dart';
import '../widgets/pos_widgets.dart';

/// This till's printer, and (for managers) the store's cashiers.
class PosSettingsScreen extends StatefulWidget {
  const PosSettingsScreen({super.key});

  @override
  State<PosSettingsScreen> createState() => _PosSettingsScreenState();
}

class _PosSettingsScreenState extends State<PosSettingsScreen> {
  final session = Get.find<PosSessionController>();

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return Scaffold(
      backgroundColor: SellerColors.surface,
      appBar: AppBar(
          backgroundColor: SellerColors.surface, title: Text(t.posSettings)),
      body: Obx(() {
        final till = session.register.value;
        final printer = till?.printer;
        final isManager = session.staff.value?.isManager ?? false;
        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 620),
            child: ListView(
              padding: const EdgeInsets.only(bottom: 24),
              children: [
                SellerMLabel(t.posPrinter),
                SellerCard(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                          printer == null
                              ? t.posNoPrinter
                              : (printer.name ?? printer.address ?? ''),
                          style: sText(size: 15, weight: FontWeight.w700)),
                      if (printer != null)
                        Text(
                            '${printer.type == 'lan' ? t.posPrinterLan : t.posPrinterBluetooth} · ${printer.paperMm} mm',
                            style: sText(
                                size: 12,
                                color: SellerColors.muted,
                                weight: FontWeight.w500)),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                              child: SellerPrimaryBtn(
                                  label: t.posChoosePrinter,
                                  ghost: true,
                                  small: true,
                                  onPressed: () => _choosePrinter(context))),
                          if (printer != null) ...[
                            const SizedBox(width: 8),
                            Expanded(
                              child: SellerPrimaryBtn(
                                label: t.posTestPrint,
                                ghost: true,
                                small: true,
                                onPressed: () async {
                                  try {
                                    await const ReceiptPrinter()
                                        .testPrint(printer);
                                  } catch (e) {
                                    RapidToast.error(e is StateError
                                        ? e.message
                                        : t.posPrinterUnreachable);
                                  }
                                },
                              ),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
                if (session.boot.value?.dineIn ?? false) ...[
                  SellerMLabel(t.posKitchenPrinters),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
                    child: Text(t.posKitchenPrintersBody,
                        style: sText(size: 12.5, color: SellerColors.muted)),
                  ),
                  for (final (i, station)
                      in (till?.kitchenPrinters ?? const <PosKitchenStation>[])
                          .indexed)
                    SellerCard(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 10),
                      onTap: () => _editStation(context, index: i),
                      child: Row(
                        children: [
                          const PhosphorIcon(PhosphorIconsRegular.chefHat),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(station.name,
                                    style: sText(
                                        size: 15, weight: FontWeight.w700)),
                                Text(
                                    [
                                      station.printer.name ??
                                          station.printer.address ??
                                          '',
                                      station.categoryIds.isEmpty
                                          ? t.posAllCategories
                                          : _categoryNames(station.categoryIds),
                                    ].join(' · '),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: sText(
                                        size: 12,
                                        color: SellerColors.muted,
                                        weight: FontWeight.w500)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  if ((till?.kitchenPrinters.length ?? 0) < 4)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: SellerPrimaryBtn(
                          label: t.posAddKitchenPrinter,
                          icon: PhosphorIconsBold.plus,
                          ghost: true,
                          onPressed: () => _editStation(context)),
                    ),
                ],
                if (isManager) ...[
                  SellerMLabel(t.posStaff),
                  for (final member
                      in session.boot.value?.staff ?? const <PosStaffMember>[])
                    SellerCard(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 10),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(member.name,
                                    style: sText(
                                        size: 15, weight: FontWeight.w700)),
                                Text(
                                    member.isManager
                                        ? t.posManager
                                        : t.posCashierCap(member
                                            .maxDiscountPercent
                                            .toStringAsFixed(0)),
                                    style: sText(
                                        size: 12,
                                        color: SellerColors.muted,
                                        weight: FontWeight.w500)),
                              ],
                            ),
                          ),
                          IconButton(
                            tooltip: t.posResetPin,
                            onPressed: () => _resetPin(context, member),
                            icon: const PhosphorIcon(
                                PhosphorIconsRegular.password),
                          ),
                        ],
                      ),
                    ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: SellerPrimaryBtn(
                        label: t.posAddCashier,
                        icon: PhosphorIconsBold.plus,
                        ghost: true,
                        onPressed: () => _addStaff(context)),
                  ),
                ],
              ],
            ),
          ),
        );
      }),
    );
  }

  Future<void> _choosePrinter(BuildContext context) async {
    final t = context.l10n;
    final till = session.register.value;
    if (till == null) return;
    final config = await showPosSheet<PosPrinterConfig>(
        context, PosPrinterSheet(current: till.printer));
    if (config == null) return;
    try {
      final updated = await session.repo
          .updateRegister(till.id, {'printer': config.toJson()});
      session.register.value = updated;
      RapidToast.success(t.commonSaved);
    } catch (e) {
      posToastError(e);
    }
  }

  String _categoryNames(List<int> ids) => session.catalog.value.categories
      .where((c) => ids.contains(c.id))
      .map((c) => c.name)
      .join(', ');

  /// Adds (no [index]), changes or removes one of this till's kitchen printers.
  Future<void> _editStation(BuildContext context, {int? index}) async {
    final t = context.l10n;
    final till = session.register.value;
    if (till == null) return;
    final stations = [...till.kitchenPrinters];
    final result = await showPosSheet<_StationResult>(
        context,
        _KitchenStationSheet(
            current: index == null ? null : stations[index],
            categories: session.catalog.value.categories));
    if (result == null) return;
    if (result.remove) {
      if (index != null) stations.removeAt(index);
    } else if (index == null) {
      stations.add(result.station!);
    } else {
      stations[index] = result.station!;
    }
    try {
      final updated = await session.repo.updateRegister(till.id,
          {'kitchen_printers': stations.map((s) => s.toJson()).toList()});
      session.register.value = updated;
      RapidToast.success(t.commonSaved);
    } catch (e) {
      posToastError(e);
    }
  }

  Future<void> _addStaff(BuildContext context) async {
    final t = context.l10n;
    final result =
        await showPosSheet<Map<String, dynamic>>(context, const _StaffSheet());
    if (result == null) return;
    try {
      await session.repo.createStaff(
        name: result['name'] as String,
        pin: result['pin'] as String,
        role: result['role'] as String,
        maxDiscountPercent: result['max_discount_percent'] as double,
        permissions: (result['permissions'] as List<String>),
      );
      await session.load();
      RapidToast.success(t.posStaffAdded);
    } catch (e) {
      posToastError(e);
    }
  }

  Future<void> _resetPin(BuildContext context, PosStaffMember member) async {
    final t = context.l10n;
    final controller = TextEditingController();
    final pin = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(t.posResetPinFor(member.name)),
        content: TextField(
          controller: controller,
          autofocus: true,
          obscureText: true,
          keyboardType: TextInputType.number,
          maxLength: 6,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: InputDecoration(hintText: t.posSetupPinHint),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: Text(t.commonCancel)),
          TextButton(
              onPressed: () => Navigator.pop(ctx, controller.text),
              child: Text(t.posSave)),
        ],
      ),
    );
    if (pin == null || !RegExp(r'^\d{4,6}$').hasMatch(pin)) return;
    try {
      await session.repo.updateStaff(member.id, {'pin': pin});
      RapidToast.success(t.commonSaved);
    } catch (e) {
      posToastError(e);
    }
  }
}

class PosPrinterSheet extends StatefulWidget {
  const PosPrinterSheet({super.key, this.current});
  final PosPrinterConfig? current;

  @override
  State<PosPrinterSheet> createState() => PosPrinterSheetState();
}

class PosPrinterSheetState extends State<PosPrinterSheet> {
  late String _type = widget.current?.type == 'lan' ? 'lan' : 'bluetooth';
  late int _paper = widget.current?.paperMm ?? 58;
  late final _address = TextEditingController(
      text: widget.current?.type == 'lan' ? widget.current?.address : '');
  Future<List<PrinterChoice>>? _paired;

  @override
  void initState() {
    super.initState();
    _paired = const ReceiptPrinter()
        .pairedBluetooth()
        .catchError((_) => <PrinterChoice>[]);
  }

  @override
  void dispose() {
    _address.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            PosSheetHeader(t.posChoosePrinter, subtitle: t.posPrinterHelp),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SegmentedButton<int>(
                segments: const [
                  ButtonSegment(value: 58, label: Text('58 mm')),
                  ButtonSegment(value: 80, label: Text('80 mm'))
                ],
                selected: {_paper},
                onSelectionChanged: (s) => setState(() => _paper = s.first),
              ),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SegmentedButton<String>(
                segments: [
                  ButtonSegment(
                      value: 'bluetooth', label: Text(t.posPrinterBluetooth)),
                  ButtonSegment(value: 'lan', label: Text(t.posPrinterLan)),
                ],
                selected: {_type},
                onSelectionChanged: (s) => setState(() => _type = s.first),
              ),
            ),
            if (_type == 'lan')
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextField(
                        controller: _address,
                        keyboardType: TextInputType.url,
                        decoration:
                            InputDecoration(hintText: t.posPrinterIpHint)),
                    const SizedBox(height: 12),
                    SellerPrimaryBtn(
                      label: t.posSave,
                      onPressed: () => Navigator.of(context).pop(
                          PosPrinterConfig(
                              type: 'lan',
                              address: _address.text.trim(),
                              name: _address.text.trim(),
                              paperMm: _paper)),
                    ),
                  ],
                ),
              )
            else
              FutureBuilder<List<PrinterChoice>>(
                future: _paired,
                builder: (context, snap) {
                  if (!snap.hasData) {
                    return const Padding(
                        padding: EdgeInsets.all(24),
                        child: Center(child: CircularProgressIndicator()));
                  }
                  final devices = snap.data!;
                  if (devices.isEmpty) {
                    return Padding(
                        padding: const EdgeInsets.all(24),
                        child: Text(t.posNoPairedPrinters,
                            textAlign: TextAlign.center));
                  }
                  return Column(
                    children: [
                      for (final d in devices)
                        ListTile(
                          leading:
                              const PhosphorIcon(PhosphorIconsRegular.printer),
                          title: Text(d.name.isEmpty ? d.address : d.name),
                          subtitle: Text(d.address),
                          onTap: () => Navigator.of(context).pop(
                              PosPrinterConfig(
                                  type: 'bluetooth',
                                  address: d.address,
                                  name: d.name,
                                  paperMm: _paper)),
                        ),
                    ],
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}

class _StaffSheet extends StatefulWidget {
  const _StaffSheet();

  @override
  State<_StaffSheet> createState() => _StaffSheetState();
}

class _StaffSheetState extends State<_StaffSheet> {
  final _name = TextEditingController();
  final _pin = TextEditingController();
  final _cap = TextEditingController(text: '10');
  bool _manager = false;
  final _perms = <String>{};

  @override
  void dispose() {
    _name.dispose();
    _pin.dispose();
    _cap.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final valid = _name.text.trim().isNotEmpty &&
        RegExp(r'^\d{4,6}$').hasMatch(_pin.text);
    final perms = {
      'refund': t.posPermRefund,
      'price_override': t.posPermPrice,
      'cash_movement': t.posPermCash,
      'close_with_variance': t.posPermVariance,
    };
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            PosSheetHeader(t.posAddCashier),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  TextField(
                      controller: _name,
                      onChanged: (_) => setState(() {}),
                      textCapitalization: TextCapitalization.words,
                      decoration:
                          InputDecoration(hintText: t.posSetupNameHint)),
                  TextField(
                    controller: _pin,
                    onChanged: (_) => setState(() {}),
                    obscureText: true,
                    keyboardType: TextInputType.number,
                    maxLength: 6,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: InputDecoration(hintText: t.posSetupPinHint),
                  ),
                ],
              ),
            ),
            SwitchListTile(
                value: _manager,
                onChanged: (v) => setState(() => _manager = v),
                title: Text(t.posManager),
                subtitle: Text(t.posManagerBody)),
            if (!_manager) ...[
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: TextField(
                  controller: _cap,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                      labelText: t.posDiscountCap, suffixText: '%'),
                ),
              ),
              for (final entry in perms.entries)
                CheckboxListTile(
                  value: _perms.contains(entry.key),
                  onChanged: (v) => setState(() => v == true
                      ? _perms.add(entry.key)
                      : _perms.remove(entry.key)),
                  title: Text(entry.value),
                ),
            ],
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
              child: SellerPrimaryBtn(
                label: t.posAdd,
                onPressed: valid
                    ? () => Navigator.of(context).pop({
                          'name': _name.text.trim(),
                          'pin': _pin.text,
                          'role': _manager ? 'manager' : 'cashier',
                          'max_discount_percent':
                              double.tryParse(_cap.text) ?? 0,
                          'permissions':
                              _manager ? <String>[] : _perms.toList(),
                        })
                    : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StationResult {
  const _StationResult.save(PosKitchenStation this.station) : remove = false;
  const _StationResult.remove()
      : station = null,
        remove = true;
  final PosKitchenStation? station;
  final bool remove;
}

/// A kitchen printer: its name, the printer, and the categories it takes.
class _KitchenStationSheet extends StatefulWidget {
  const _KitchenStationSheet({this.current, required this.categories});
  final PosKitchenStation? current;
  final List<PosCategory> categories;

  @override
  State<_KitchenStationSheet> createState() => _KitchenStationSheetState();
}

class _KitchenStationSheetState extends State<_KitchenStationSheet> {
  late final _name = TextEditingController(text: widget.current?.name ?? '');
  late PosPrinterConfig? _printer = widget.current?.printer;
  late final Set<int> _categories = {...?widget.current?.categoryIds};

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final printer = _printer;
    final ready = _name.text.trim().isNotEmpty && printer != null;
    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.only(
            bottom: MediaQuery.viewInsetsOf(context).bottom + 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            PosSheetHeader(t.posKitchenPrinters),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextField(
                    controller: _name,
                    maxLength: 40,
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(hintText: t.posKitchenName),
                  ),
                  SellerPrimaryBtn(
                    label: printer == null
                        ? t.posChoosePrinter
                        : (printer.name ?? printer.address ?? ''),
                    icon: PhosphorIconsRegular.printer,
                    ghost: true,
                    small: true,
                    onPressed: () async {
                      final picked = await showPosSheet<PosPrinterConfig>(
                          context, PosPrinterSheet(current: printer));
                      if (picked != null) setState(() => _printer = picked);
                    },
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      FilterChip(
                        label: Text(t.posAllCategories),
                        selected: _categories.isEmpty,
                        onSelected: (_) => setState(_categories.clear),
                      ),
                      for (final category in widget.categories)
                        FilterChip(
                          label: Text(category.name),
                          selected: _categories.contains(category.id),
                          onSelected: (on) => setState(() => on
                              ? _categories.add(category.id)
                              : _categories.remove(category.id)),
                        ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  SellerPrimaryBtn(
                    label: t.posSave,
                    onPressed: !ready
                        ? null
                        : () => Navigator.of(context).pop(
                              _StationResult.save(PosKitchenStation(
                                name: _name.text.trim(),
                                printer: printer,
                                categoryIds: _categories.toList()..sort(),
                              )),
                            ),
                  ),
                  if (widget.current != null)
                    TextButton(
                      onPressed: () => Navigator.of(context)
                          .pop(const _StationResult.remove()),
                      child: Text(t.posRemove,
                          style: TextStyle(color: SellerColors.danger)),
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
