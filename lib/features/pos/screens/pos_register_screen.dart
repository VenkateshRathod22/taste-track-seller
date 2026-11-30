import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';
import 'package:rapidmart_ui/rapidmart_ui.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/money/money.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/theme/seller_colors.dart';
import '../../../core/widgets/seller_ui.dart';
import '../../../shell/ui_helpers.dart';
import '../controllers/pos_register_controller.dart';
import '../controllers/pos_session_controller.dart';
import '../data/pos_models.dart';
import '../widgets/pos_widgets.dart';
import 'pos_charge_sheet.dart';
import 'pos_sales_screen.dart';
import 'pos_settings_screen.dart';
import 'pos_shift_screen.dart';
import 'pos_tables_screen.dart';

/// The till (docs/POS_PLAN.md §6.1): the catalogue on one side — search,
/// categories, scan — and the cart with its totals on the other. On a
/// phone the cart is a bar that opens into a sheet.
class PosRegisterScreen extends StatelessWidget {
  const PosRegisterScreen({super.key});

  PosRegisterController get c => Get.find<PosRegisterController>();
  PosSessionController get session => Get.find<PosSessionController>();

  Future<void> addByCode(BuildContext context, String code) async {
    final t = context.l10n;
    // A customer's Taste Track pass, scanned like any barcode.
    final pass = posPassCode(code);
    if (pass != null) {
      try {
        final found = await session.repo.readPass(pass);
        if (found == null) {
          RapidToast.warning(t.posPassExpired);
        } else {
          c.setCustomer(found);
          RapidToast.success(t.posCustomerAdded(found.name));
        }
      } catch (e) {
        if (!session.handleLocked(e)) posToastError(e);
      }
      return;
    }
    // The till's own copy first: instant, works on a slow connection.
    final products = session.catalog.value.products;

    // A scale label: the item's scale code, then its weight or price.
    final mode = session.boot.value?.scaleBarcodes ?? 'off';
    final label = posScaleLabel(code, mode);
    if (label != null) {
      final weighed = products.firstWhereOrNull((p) =>
          p.soldByWeight &&
          p.scaleCode != null &&
          int.tryParse(p.scaleCode!) == int.parse(label.plu));
      if (weighed != null) {
        if (mode == 'weight') {
          c.add(weighed, weight: label.value / 1000);
        } else {
          final decimals = session.pack.value?.money.decimals ?? 2;
          final price = label.value / math.pow(10, decimals);
          final weight = weighed.price > 0
              ? (price / weighed.price * 1000).roundToDouble() / 1000
              : 0.001;
          c.add(weighed, weight: weight, labelPrice: price);
        }
        return;
      }
    }

    PosProduct? product;
    int? optionId;
    for (final p in products) {
      if (p.barcode == code || p.sku == code) {
        product = p;
        break;
      }
      final option = p.optionGroups
          .expand((g) => g.options)
          .where((o) => o.barcode == code)
          .firstOrNull;
      if (option != null) {
        product = p;
        optionId = option.id;
        break;
      }
    }
    if (product == null) {
      try {
        final hit = await session.repo.lookup(code);
        if (hit != null) {
          await session.refreshCatalog();
          product = session.catalog.value.byId(hit.productId);
          optionId = hit.optionId;
        }
      } catch (e) {
        if (session.handleLocked(e)) return;
      }
    }
    if (product == null) {
      RapidToast.warning(t.posCodeNotFound(code));
      return;
    }
    if (!context.mounted) return;
    await addProduct(context, product, preselected: optionId);
  }

  Future<void> addProduct(BuildContext context, PosProduct product,
      {int? preselected}) async {
    if (product.soldByWeight) {
      final weight =
          await showPosSheet<double>(context, PosWeightSheet(product: product));
      if (weight != null) c.add(product, weight: weight);
      return;
    }
    if (!product.hasOptions) {
      c.add(product);
      return;
    }
    // A scanned option barcode that settles every group adds straight away.
    if (preselected != null &&
        product.optionGroups.length == 1 &&
        product.optionGroups.first.single) {
      c.add(product, optionIds: [preselected]);
      return;
    }
    final picked = await showPosSheet<List<int>>(
        context, PosOptionSheet(product: product, preselected: preselected));
    if (picked != null) c.add(product, optionIds: picked);
  }

  @override
  Widget build(BuildContext context) {
    final wide = posIsWide(context);
    return PosScannerListener(
      onCode: (code) => addByCode(context, code),
      child: Scaffold(
        backgroundColor: SellerColors.surface,
        body: SafeArea(
          child: Column(
            children: [
              _RegisterBar(screen: this),
              const PosOfflineBanner(),
              Expanded(
                child: wide
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(child: _CatalogPane(screen: this)),
                          Container(width: 1, color: SellerColors.border),
                          const SizedBox(width: 400, child: _CartPane()),
                        ],
                      )
                    : _CatalogPane(screen: this),
              ),
            ],
          ),
        ),
        bottomNavigationBar: wide ? null : const _CartBar(),
      ),
    );
  }
}

class _RegisterBar extends StatelessWidget {
  const _RegisterBar({required this.screen});
  final PosRegisterScreen screen;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final session = screen.session;
    return Container(
      decoration: BoxDecoration(
        color: SellerColors.surface,
        border: Border(bottom: BorderSide(color: SellerColors.border)),
      ),
      padding: const EdgeInsets.fromLTRB(4, 6, 8, 6),
      child: Row(
        children: [
          IconButton(
            tooltip: t.commonBack,
            onPressed: popPage,
            icon: PhosphorIcon(context.isRtl
                ? PhosphorIconsRegular.arrowRight
                : PhosphorIconsRegular.arrowLeft),
          ),
          Expanded(
            child: Obx(() => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(session.boot.value?.storeName ?? '',
                        style: sText(size: 15, weight: FontWeight.w800),
                        overflow: TextOverflow.ellipsis),
                    Text(
                        '${session.register.value?.name ?? ''} · ${session.staff.value?.name ?? ''}',
                        style: sText(
                            size: 12,
                            color: SellerColors.muted,
                            weight: FontWeight.w500),
                        overflow: TextOverflow.ellipsis),
                  ],
                )),
          ),
          if (session.boot.value?.dineIn ?? false)
            IconButton(
              tooltip: t.posTables,
              onPressed: () => Get.to(() => const PosTablesScreen()),
              icon: const PhosphorIcon(PhosphorIconsRegular.forkKnife),
            ),
          IconButton(
            tooltip: t.posSales,
            onPressed: () => Get.to(() => const PosSalesScreen()),
            icon: const PhosphorIcon(PhosphorIconsRegular.receipt),
          ),
          IconButton(
            tooltip: t.posShift,
            onPressed: () => Get.to(() => const PosShiftScreen()),
            icon: const PhosphorIcon(PhosphorIconsRegular.vault),
          ),
          IconButton(
            tooltip: t.posSettings,
            onPressed: () => Get.to(() => const PosSettingsScreen()),
            icon: const PhosphorIcon(PhosphorIconsRegular.gearSix),
          ),
          IconButton(
            tooltip: t.posLock,
            onPressed: session.lock,
            icon: const PhosphorIcon(PhosphorIconsRegular.lock),
          ),
        ],
      ),
    );
  }
}

class _CatalogPane extends StatefulWidget {
  const _CatalogPane({required this.screen});
  final PosRegisterScreen screen;

  @override
  State<_CatalogPane> createState() => _CatalogPaneState();
}

class _CatalogPaneState extends State<_CatalogPane> {
  final _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final c = widget.screen.c;
    final session = widget.screen.session;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _search,
                  onChanged: (v) => c.query.value = v,
                  onSubmitted: (v) {
                    // Typed a code and pressed Enter: treat it like a scan.
                    if (v.trim().length >= 4 && c.visibleProducts.isEmpty) {
                      widget.screen.addByCode(context, v.trim());
                      _search.clear();
                      c.query.value = '';
                    }
                  },
                  decoration: InputDecoration(
                    hintText: t.posSearchHint,
                    prefixIcon: Padding(
                      padding: const EdgeInsets.all(12),
                      child: PhosphorIcon(PhosphorIconsRegular.magnifyingGlass,
                          size: 18, color: SellerColors.muted),
                    ),
                    isDense: true,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              SellerIconBtn(
                icon: PhosphorIconsRegular.barcode,
                onTap: () async {
                  final code = await showPosSheet<String>(
                      context, const PosScannerSheet());
                  if (code != null && context.mounted) {
                    widget.screen.addByCode(context, code);
                  }
                },
              ),
            ],
          ),
        ),
        Obx(() {
          final cats = session.catalog.value.categories;
          if (cats.length < 2) return const SizedBox.shrink();
          return SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _CatChip(
                    label: t.posAll,
                    selected: c.categoryId.value == null,
                    onTap: () => c.categoryId.value = null),
                for (final cat in cats)
                  _CatChip(
                      label: cat.name,
                      selected: c.categoryId.value == cat.id,
                      onTap: () => c.categoryId.value = cat.id),
              ],
            ),
          );
        }),
        Expanded(
          child: Obx(() {
            final products = c.visibleProducts;
            if (session.catalog.value.products.isEmpty) {
              return Center(
                child: session.catalogLoading.value
                    ? const CircularProgressIndicator()
                    : Text(t.posNoProducts,
                        style: sText(size: 14, color: SellerColors.muted)),
              );
            }
            if (products.isEmpty) {
              return Center(
                  child: Text(t.posNoMatch,
                      style: sText(size: 14, color: SellerColors.muted)));
            }
            return RefreshIndicator(
              onRefresh: session.refreshCatalog,
              child: GridView.builder(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 180,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 0.82,
                ),
                itemCount: products.length,
                itemBuilder: (_, i) => _ProductTile(
                  product: products[i],
                  onTap: () => widget.screen.addProduct(context, products[i]),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}

class _CatChip extends StatelessWidget {
  const _CatChip(
      {required this.label, required this.selected, required this.onTap});
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsetsDirectional.only(end: 8),
        child: SellerTabChip(label: label, active: selected, onTap: onTap),
      );
}

class _ProductTile extends StatelessWidget {
  const _ProductTile({required this.product, required this.onTap});
  final PosProduct product;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final out = product.outOfStock;
    return Opacity(
      opacity: out ? 0.45 : 1,
      child: Material(
        color: SellerColors.surface,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: out ? null : onTap,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: SellerColors.border),
            ),
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      width: double.infinity,
                      color: SellerColors.surface,
                      child: product.imageUrl == null
                          ? Center(
                              child: PhosphorIcon(PhosphorIconsRegular.package,
                                  color: SellerColors.muted))
                          : Image.network(product.imageUrl!,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => Center(
                                  child: PhosphorIcon(
                                      PhosphorIconsRegular.package,
                                      color: SellerColors.muted))),
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Text(product.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style:
                        sText(size: 13, weight: FontWeight.w700, height: 1.2)),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Expanded(
                        child: Text(
                            product.soldByWeight
                                ? context.l10n
                                    .posPerKg(Money.format(product.price))
                                : Money.format(product.price),
                            style: sText(
                                size: 13,
                                weight: FontWeight.w800,
                                color: SellerColors.primary))),
                    if (out)
                      Text(context.l10n.posOutOfStock,
                          style: sText(size: 11, color: SellerColors.danger))
                    else if (product.hasOptions)
                      PhosphorIcon(PhosphorIconsRegular.slidersHorizontal,
                          size: 14, color: SellerColors.muted),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Phone layout: the cart as a bar under the catalogue.
class _CartBar extends StatelessWidget {
  const _CartBar();

  @override
  Widget build(BuildContext context) {
    final c = Get.find<PosRegisterController>();
    final t = context.l10n;
    return Obx(() {
      if (c.lines.isEmpty) return const SizedBox.shrink();
      final total = c.quote.value?.total ??
          c.lines.fold<double>(0, (s, l) => s + l.estimate);
      return SellerStickyFooter(
        child: SellerPrimaryBtn(
          label: t.posViewCart(c.itemCount, Money.format(total)),
          icon: PhosphorIconsBold.shoppingCart,
          onPressed: () => Navigator.of(context).push(MaterialPageRoute(
            builder: (_) => Scaffold(
              backgroundColor: SellerColors.surface,
              appBar: AppBar(
                  title: Text(t.posCart),
                  backgroundColor: SellerColors.surface),
              body: const SafeArea(child: _CartPane(popOnCharge: true)),
            ),
          )),
        ),
      );
    });
  }
}

/// The cart with its totals and the charge button.
class _CartPane extends StatelessWidget {
  const _CartPane({this.popOnCharge = false});
  final bool popOnCharge;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final c = Get.find<PosRegisterController>();
    return Container(
      color: SellerColors.surface,
      child: Obx(() {
        final quote = c.quote.value;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (c.session.boot.value?.dineIn ?? false) ...[
              _TableBar(controller: c),
              Divider(height: 1, color: SellerColors.border),
            ],
            _CustomerRow(controller: c),
            Divider(height: 1, color: SellerColors.border),
            Expanded(
              child: c.lines.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            PhosphorIcon(PhosphorIconsDuotone.barcode,
                                size: 44, color: SellerColors.muted),
                            const SizedBox(height: 10),
                            Text(t.posCartEmpty,
                                textAlign: TextAlign.center,
                                style: sText(
                                    size: 14,
                                    color: SellerColors.muted,
                                    weight: FontWeight.w500)),
                          ],
                        ),
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      itemCount: c.lines.length,
                      separatorBuilder: (_, __) => Divider(
                          height: 1,
                          color: SellerColors.border,
                          indent: 16,
                          endIndent: 16),
                      itemBuilder: (_, i) {
                        final line = c.lines[i];
                        final priced = quote != null &&
                                i < quote.lines.length &&
                                c.quoteFresh
                            ? quote.lines[i].lineTotal
                            : null;
                        return _CartLineRow(line: line, total: priced);
                      },
                    ),
            ),
            if (c.lines.isNotEmpty)
              _Totals(controller: c, popOnCharge: popOnCharge),
          ],
        );
      }),
    );
  }
}

/// The table this order is for (docs/POS_PLAN.md §20): send what's new to
/// the kitchen, save the table and free the till, or close it. With no
/// table yet, the cart can be seated at one.
class _TableBar extends StatelessWidget {
  const _TableBar({required this.controller});
  final PosRegisterController controller;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final c = controller;
    final tab = c.tab.value;
    if (tab == null) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(12, 4, 8, 4),
        child: Row(
          children: [
            PhosphorIcon(PhosphorIconsRegular.armchair,
                size: 18, color: SellerColors.muted),
            const SizedBox(width: 8),
            Expanded(
                child: Text(t.posTables,
                    style: sText(size: 13, color: SellerColors.muted))),
            TextButton(
              onPressed: () async {
                final seat = await askSeat(context);
                if (seat == null) return;
                try {
                  await c.openTable(seat.table, guests: seat.guests);
                } catch (e) {
                  posToastError(e);
                }
              },
              child: Text(t.posNewTable),
            ),
          ],
        ),
      );
    }

    Future<void> guard(Future<void> Function() action) async {
      try {
        await action();
      } catch (e) {
        if (e is StateError) {
          RapidToast.error(e.message);
        } else {
          posToastError(e);
        }
      }
    }

    return Container(
      color: SellerColors.surface,
      padding: const EdgeInsets.fromLTRB(12, 4, 4, 4),
      child: Row(
        children: [
          const PhosphorIcon(PhosphorIconsBold.armchair, size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
                tab.guests == null
                    ? t.posTableLabel(tab.table)
                    : t.posTableGuests(tab.table, tab.guests!),
                style: sText(size: 14, weight: FontWeight.w800),
                overflow: TextOverflow.ellipsis),
          ),
          if (c.tabBusy.value)
            const Padding(
              padding: EdgeInsets.all(12),
              child: SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2)),
            )
          else ...[
            IconButton(
              tooltip: t.posSendToKitchen,
              icon: const PhosphorIcon(PhosphorIconsRegular.chefHat),
              onPressed: () => guard(() async {
                final sent = await c.sendToKitchen();
                RapidToast.info(
                    sent == 0 ? t.posNothingNew : t.posSentToKitchen);
              }),
            ),
            IconButton(
              tooltip: t.posSaveTab,
              icon: const PhosphorIcon(PhosphorIconsRegular.floppyDisk),
              onPressed: () => guard(() async {
                await c.saveTab();
                c.clear();
                RapidToast.success(t.posTabSaved);
              }),
            ),
            PopupMenuButton<String>(
              onSelected: (_) => guard(() async {
                try {
                  await c.closeTab();
                } catch (e) {
                  if (!posNeedsApproval(e) || !context.mounted) rethrow;
                  final token = await askManagerApproval(context,
                      reason: friendlyError(e));
                  if (token != null) await c.closeTab(approverToken: token);
                }
              }),
              itemBuilder: (_) => [
                PopupMenuItem(value: 'close', child: Text(t.posCloseTab)),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _CustomerRow extends StatelessWidget {
  const _CustomerRow({required this.controller});
  final PosRegisterController controller;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final who = controller.customer.value;
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 8, 8),
      child: Row(
        children: [
          PhosphorIcon(PhosphorIconsRegular.user,
              size: 18, color: SellerColors.muted),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(who?.name ?? t.posWalkIn,
                    style: sText(size: 14, weight: FontWeight.w700)),
                if (who?.canPayFromWallet ?? false)
                  Text(t.posWalletAvailable(Money.format(who!.walletAvailable)),
                      style: sText(
                          size: 12,
                          weight: FontWeight.w600,
                          color: SellerColors.successInk)),
              ],
            ),
          ),
          if (who != null)
            IconButton(
              tooltip: t.posRemove,
              onPressed: () => controller.setCustomer(null),
              icon: PhosphorIcon(PhosphorIconsRegular.x,
                  size: 16, color: SellerColors.muted),
            )
          else
            TextButton(
              onPressed: () async {
                final found = await showPosSheet<PosCustomer>(
                    context, const PosCustomerSheet());
                if (found != null) controller.setCustomer(found);
              },
              child: Text(t.posAddCustomer),
            ),
          PopupMenuButton<String>(
            tooltip: t.posMore,
            icon: PhosphorIcon(PhosphorIconsRegular.dotsThreeVertical,
                color: SellerColors.ink),
            onSelected: (v) => _menu(context, v),
            itemBuilder: (_) => [
              PopupMenuItem(value: 'parked', child: Text(t.posParkedSales)),
              if (controller.lines.isNotEmpty)
                PopupMenuItem(value: 'park', child: Text(t.posParkSale)),
              if (controller.lines.isNotEmpty)
                PopupMenuItem(value: 'clear', child: Text(t.posClearCart)),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _menu(BuildContext context, String action) async {
    final t = context.l10n;
    switch (action) {
      case 'clear':
        controller.clear();
      case 'park':
        final label = await showDialog<String>(
          context: context,
          builder: (ctx) {
            final field = TextEditingController();
            return AlertDialog(
              title: Text(t.posParkSale),
              content: TextField(
                  controller: field,
                  autofocus: true,
                  decoration: InputDecoration(hintText: t.posParkLabelHint)),
              actions: [
                TextButton(
                    onPressed: () => Navigator.pop(ctx),
                    child: Text(t.commonCancel)),
                TextButton(
                    onPressed: () => Navigator.pop(ctx, field.text.trim()),
                    child: Text(t.posPark)),
              ],
            );
          },
        );
        if (label == null) return;
        try {
          await controller.hold(label);
          RapidToast.success(t.posParked);
        } catch (e) {
          if (!controller.session.handleLocked(e)) posToastError(e);
        }
      case 'parked':
        if (!context.mounted) return;
        await showPosSheet<void>(context, const _ParkedSheet());
    }
  }
}

class _ParkedSheet extends StatefulWidget {
  const _ParkedSheet();

  @override
  State<_ParkedSheet> createState() => _ParkedSheetState();
}

class _ParkedSheetState extends State<_ParkedSheet> {
  late Future<List<PosHeldCart>> _future =
      Get.find<PosSessionController>().repo.heldCarts();

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final c = Get.find<PosRegisterController>();
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          PosSheetHeader(t.posParkedSales),
          FutureBuilder<List<PosHeldCart>>(
            future: _future,
            builder: (context, snap) {
              if (!snap.hasData) {
                return const Padding(
                    padding: EdgeInsets.all(30),
                    child: CircularProgressIndicator());
              }
              final carts = snap.data!;
              if (carts.isEmpty) {
                return Padding(
                    padding: const EdgeInsets.all(30),
                    child: Text(t.posNoParked,
                        style: sText(size: 14, color: SellerColors.muted)));
              }
              return Flexible(
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    for (final cart in carts)
                      ListTile(
                        title: Text(cart.label?.isNotEmpty == true
                            ? cart.label!
                            : t.posParkedItems(cart.lines.length)),
                        subtitle: Text([
                          cart.staff,
                          if (cart.heldAt != null)
                            TimeOfDay.fromDateTime(cart.heldAt!).format(context)
                        ].whereType<String>().join(' · ')),
                        trailing: TextButton(
                          onPressed: () async {
                            if (c.lines.isNotEmpty) {
                              RapidToast.warning(t.posFinishCurrentFirst);
                              return;
                            }
                            c.restore(cart.lines);
                            await c.session.repo
                                .dropHeldCart(cart.id)
                                .catchError((_) {});
                            if (context.mounted) Navigator.of(context).pop();
                          },
                          child: Text(t.posResume),
                        ),
                        onLongPress: () async {
                          await c.session.repo
                              .dropHeldCart(cart.id)
                              .catchError((_) {});
                          setState(() => _future = c.session.repo.heldCarts());
                        },
                      ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}

class _CartLineRow extends StatelessWidget {
  const _CartLineRow({required this.line, this.total});
  final PosCartLine line;
  final double? total;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final c = Get.find<PosRegisterController>();
    final details = [
      if (line.weight != null)
        t.posWeightLine(line.weight!.toStringAsFixed(3),
            Money.format(line.priceOverride ?? line.product.price)),
      ...line.optionNames,
      if (line.priceOverride != null)
        t.posPriceChanged(Money.format(line.priceOverride!)),
      if (line.discount != null)
        line.discount!.percent
            ? t.posPercentOffShort(line.discount!.value.toStringAsFixed(0))
            : t.posAmountOffShort(Money.format(line.discount!.value)),
      if (line.notes?.isNotEmpty == true) line.notes!,
    ];
    return InkWell(
      onTap: () => _edit(context, c),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 10, 8, 10),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(line.product.title,
                      style: sText(size: 14, weight: FontWeight.w700)),
                  if (details.isNotEmpty)
                    Text(details.join(' · '),
                        style: sText(
                            size: 12,
                            color: SellerColors.muted,
                            weight: FontWeight.w500)),
                  const SizedBox(height: 2),
                  Text(Money.format(total ?? line.estimate),
                      style: sText(size: 13, weight: FontWeight.w800)),
                ],
              ),
            ),
            if (line.weight != null) ...[
              IconButton(
                tooltip: t.posWeigh,
                icon: const PhosphorIcon(PhosphorIconsRegular.scales, size: 20),
                onPressed: () async {
                  final weight = await showPosSheet<double>(
                      context,
                      PosWeightSheet(
                          product: line.product, current: line.weight));
                  if (weight != null) c.setWeight(line, weight);
                },
              ),
              IconButton(
                tooltip: t.posRemove,
                icon: const PhosphorIcon(PhosphorIconsRegular.trash, size: 20),
                onPressed: () => c.setQty(line, 0),
              ),
            ] else
              _Stepper(
                qty: line.qty,
                onMinus: () => c.setQty(line, line.qty - 1),
                onPlus: () => c.setQty(line, line.qty + 1),
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _edit(BuildContext context, PosRegisterController c) async {
    final t = context.l10n;
    final result = await showPosSheet<PosAdjustment>(
      context,
      PosDiscountSheet(
          title: line.product.title,
          current: line.discount,
          withPrice: true,
          listPrice: line.product.price),
    );
    if (result is PosAdjustDiscount) {
      c.updateLine(line,
          discount: result.discount, clearDiscount: result.discount == null);
    } else if (result is PosAdjustPrice) {
      final staff = c.session.staff.value;
      if (staff != null && !staff.can('price_override')) {
        RapidToast.info(t.posPriceNeedsManager);
      }
      c.updateLine(line, priceOverride: result.price, reason: result.reason);
    }
  }
}

class _Stepper extends StatelessWidget {
  const _Stepper(
      {required this.qty, required this.onMinus, required this.onPlus});
  final int qty;
  final VoidCallback onMinus;
  final VoidCallback onPlus;

  @override
  Widget build(BuildContext context) {
    Widget btn(IconData icon, VoidCallback onTap) => InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(10),
          child: Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
                color: SellerColors.surface,
                border: Border.all(color: SellerColors.border),
                borderRadius: BorderRadius.circular(10)),
            child: Center(
                child: PhosphorIcon(icon, size: 16, color: SellerColors.ink)),
          ),
        );
    return Row(
      children: [
        btn(qty == 1 ? PhosphorIconsRegular.trash : PhosphorIconsBold.minus,
            onMinus),
        SizedBox(
            width: 36,
            child: Text('$qty',
                textAlign: TextAlign.center,
                style: sText(size: 15, weight: FontWeight.w800))),
        btn(PhosphorIconsBold.plus, onPlus),
      ],
    );
  }
}

class _Totals extends StatelessWidget {
  const _Totals({required this.controller, required this.popOnCharge});
  final PosRegisterController controller;
  final bool popOnCharge;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final c = controller;
    final q = c.quote.value;
    Widget row(String label, String value, {bool bold = false, Color? color}) =>
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 2),
          child: Row(
            children: [
              Expanded(
                  child: Text(label,
                      style: sText(
                          size: bold ? 16 : 13,
                          weight: bold ? FontWeight.w800 : FontWeight.w600,
                          color: color ?? (bold ? null : SellerColors.muted)))),
              Text(value,
                  style: sText(
                      size: bold ? 18 : 13,
                      weight: bold ? FontWeight.w800 : FontWeight.w700,
                      color: color)),
            ],
          ),
        );
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
      decoration: BoxDecoration(
          border: Border(top: BorderSide(color: SellerColors.border))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (q != null) ...[
            row(t.posSubtotal, Money.format(q.subtotal)),
            for (final p in q.promotions)
              row(p.name, '−${Money.format(p.amount)}',
                  color: SellerColors.successInk),
            if (q.manualDiscount > 0)
              row(t.posDiscount, '−${Money.format(q.manualDiscount)}',
                  color: SellerColors.successInk),
            if (q.taxTotal > 0)
              row(q.pricesIncludeTax ? t.posTaxIncluded : t.posTax,
                  Money.format(q.taxTotal)),
            if (q.cashRounding != 0)
              row(t.posRounding, Money.format(q.cashRounding)),
          ],
          if (c.quoteError.value != null)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(c.quoteError.value!,
                  style: sText(size: 12, color: SellerColors.danger)),
            ),
          const SizedBox(height: 4),
          row(t.posTotal, q == null ? '…' : Money.format(q.total), bold: true),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: SellerPrimaryBtn(
                  label: c.orderDiscount.value == null
                      ? t.posDiscount
                      : t.posDiscountApplied,
                  ghost: true,
                  small: true,
                  icon: PhosphorIconsRegular.tag,
                  onPressed: () async {
                    final result = await showPosSheet<PosAdjustment>(
                        context,
                        PosDiscountSheet(
                            title: t.posSaleDiscount,
                            current: c.orderDiscount.value));
                    if (result is PosAdjustDiscount) {
                      c.setOrderDiscount(result.discount);
                    }
                  },
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                flex: 2,
                child: SellerPrimaryBtn(
                  label: t.posCharge,
                  icon: PhosphorIconsBold.cashRegister,
                  onPressed: c.quoteFresh && c.quoteError.value == null
                      ? () async {
                          if (popOnCharge) Navigator.of(context).pop();
                          await openChargeSheet(Get.context!);
                        }
                      : null,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
