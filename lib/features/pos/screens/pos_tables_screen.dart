import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';
import 'package:rapidmart_ui/rapidmart_ui.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/theme/seller_colors.dart';
import '../../../core/widgets/seller_ui.dart';
import '../controllers/pos_register_controller.dart';
import '../data/pos_models.dart';
import '../widgets/pos_widgets.dart';

/// The restaurant's open tables (docs/POS_PLAN.md §20): pick one up to add
/// to it, send it to the kitchen or take payment; or seat a new one.
class PosTablesScreen extends StatefulWidget {
  const PosTablesScreen({super.key});

  @override
  State<PosTablesScreen> createState() => _PosTablesScreenState();
}

class _PosTablesScreenState extends State<PosTablesScreen> {
  final c = Get.find<PosRegisterController>();
  late Future<List<PosTab>> _tabs = c.session.repo.tabs();

  void _reload() => setState(() => _tabs = c.session.repo.tabs());

  Future<void> _pick(PosTab tab) async {
    final t = context.l10n;
    if (c.lines.isNotEmpty && c.tab.value?.id != tab.id) {
      RapidToast.info(t.posFinishCurrentFirst);
      return;
    }
    c.loadTab(tab);
    Get.back();
  }

  Future<void> _seat() async {
    final seat = await askSeat(context);
    if (seat == null) return;
    try {
      await c.openTable(seat.table, guests: seat.guests);
      Get.back();
    } catch (e) {
      posToastError(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return Scaffold(
      backgroundColor: SellerColors.surface,
      appBar: AppBar(
          backgroundColor: SellerColors.surface, title: Text(t.posTables)),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: SellerColors.ink,
        foregroundColor: SellerColors.surface,
        onPressed: _seat,
        icon: const PhosphorIcon(PhosphorIconsBold.plus),
        label: Text(t.posNewTable),
      ),
      body: RefreshIndicator(
        onRefresh: () async => _reload(),
        child: FutureBuilder<List<PosTab>>(
          future: _tabs,
          builder: (context, snap) {
            if (snap.hasError) {
              return ListView(children: [
                Padding(
                    padding: const EdgeInsets.all(32),
                    child: Text(friendlyError(snap.error!),
                        textAlign: TextAlign.center))
              ]);
            }
            if (!snap.hasData) {
              return const Center(child: CircularProgressIndicator());
            }
            final tabs = snap.data!;
            if (tabs.isEmpty) {
              return ListView(children: [
                Padding(
                  padding: const EdgeInsets.all(40),
                  child: Text(t.posNoTables,
                      textAlign: TextAlign.center,
                      style: sText(size: 14, color: SellerColors.muted)),
                ),
              ]);
            }
            return GridView.builder(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 200,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 1.2),
              itemCount: tabs.length,
              itemBuilder: (_, i) => _TableCard(tab: tabs[i], onTap: _pick),
            );
          },
        ),
      ),
    );
  }
}

class _TableCard extends StatelessWidget {
  const _TableCard({required this.tab, required this.onTap});
  final PosTab tab;
  final ValueChanged<PosTab> onTap;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final minutes = tab.openedAt == null
        ? null
        : DateTime.now().difference(tab.openedAt!).inMinutes;
    return Material(
      color: SellerColors.surface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => onTap(tab),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: SellerColors.border)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(tab.table,
                  style: sText(size: 26, weight: FontWeight.w800),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis),
              const Spacer(),
              Text(
                  [
                    t.posTabItems(tab.itemCount),
                    if (tab.guests != null) '${tab.guests} ${t.posGuests}',
                  ].join(' · '),
                  style: sText(size: 12.5, weight: FontWeight.w600)),
              Text(
                  [if (minutes != null) '$minutes min', tab.staff]
                      .whereType<String>()
                      .join(' · '),
                  style: sText(
                      size: 12,
                      color: SellerColors.muted,
                      weight: FontWeight.w500)),
            ],
          ),
        ),
      ),
    );
  }
}

/// Which table, and how many guests.
Future<({String table, int? guests})?> askSeat(BuildContext context) =>
    showPosSheet<({String table, int? guests})>(context, const _SeatSheet());

class _SeatSheet extends StatefulWidget {
  const _SeatSheet();

  @override
  State<_SeatSheet> createState() => _SeatSheetState();
}

class _SeatSheetState extends State<_SeatSheet> {
  final _table = TextEditingController();
  final _guests = TextEditingController();

  @override
  void dispose() {
    _table.dispose();
    _guests.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
            20, 0, 20, MediaQuery.viewInsetsOf(context).bottom + 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            PosSheetHeader(t.posNewTable),
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: TextField(
                    controller: _table,
                    autofocus: true,
                    maxLength: 20,
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(
                        labelText: t.posTableNumber, hintText: t.posTableHint),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: _guests,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    maxLength: 3,
                    decoration: InputDecoration(labelText: t.posGuests),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            SellerPrimaryBtn(
              label: t.posNewTable,
              icon: PhosphorIconsBold.armchair,
              onPressed: _table.text.trim().isEmpty
                  ? null
                  : () => Navigator.of(context).pop((
                        table: _table.text.trim(),
                        guests: int.tryParse(_guests.text),
                      )),
            ),
          ],
        ),
      ),
    );
  }
}
