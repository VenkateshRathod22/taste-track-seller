import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';
import 'package:rapidmart_ui/rapidmart_ui.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/widgets/load_error.dart';
import '../../../core/models/seller_product.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/navigation/app_nav.dart';
import '../../../core/theme/seller_colors.dart';
import '../../../core/widgets/seller_ui.dart';
import '../../profile/widgets/hours_format.dart';
import '../controllers/products_controller.dart';
import '../../../core/network/media_url.dart';

class ProductsScreen extends GetView<ProductsController> {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: RapidBrand.brightness == Brightness.dark
          ? SystemUiOverlayStyle.light
          : SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: SellerColors.page,
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
        floatingActionButton: Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Material(
            color: SellerColors.primary,
            borderRadius: BorderRadius.circular(999),
            elevation: 0,
            shadowColor: SellerColors.primary.withValues(alpha: 0.4),
            child: InkWell(
              onTap: AppNav.toSnapToList,
              borderRadius: BorderRadius.circular(999),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(999),
                  boxShadow: [
                    BoxShadow(
                      color: SellerColors.primary.withValues(alpha: 0.4),
                      blurRadius: 24,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    PhosphorIcon(PhosphorIconsFill.camera,
                        size: 20, color: SellerColors.onPrimary),
                    const SizedBox(width: 8),
                    Text(context.l10n.prodSnapToList,
                        style: sText(
                            size: 14,
                            weight: FontWeight.w800,
                            color: SellerColors.onPrimary)),
                  ],
                ),
              ),
            ),
          ),
        ),
        body: Column(
          children: [
            SellerPageHeader(
              title: context.l10n.prodTitle,
              trailing: SellerIconBtn(
                icon: PhosphorIconsRegular.plus,
                soft: true,
                onTap: () => Get.toNamed(AppRoutes.productCreate),
              ),
            ),
            Obx(
              () => SellerTabsRow(
                children: [
                  for (final key in ProductsController.filters)
                    SellerTabChip(
                      label: _filterLabel(context, key),
                      count: controller.countFor(key)?.toString(),
                      active: controller.filter.value == key,
                      onTap: () => controller.selectFilter(key),
                    ),
                ],
              ),
            ),
            _searchField(context),
            Expanded(
              child: Obx(() {
                final products = controller.products.toList();
                if (controller.isLoading.value && products.isEmpty) {
                  return Center(
                    child:
                        CircularProgressIndicator(color: SellerColors.primary),
                  );
                }
                final showFooter = controller.hasMore ||
                    controller.isLoadingMore.value ||
                    controller.loadMoreFailed.value;
                return RefreshIndicator(
                  color: SellerColors.primary,
                  onRefresh: controller.loadData,
                  child: products.isEmpty
                      ? ListView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
                          children: [
                            controller.errorMessage.value.isNotEmpty
                                ? Padding(
                                    padding: const EdgeInsets.only(top: 24),
                                    child: LoadErrorPage(
                                        onRetry: controller.loadData),
                                  )
                                : _emptyState(context),
                          ],
                        )
                      : NotificationListener<ScrollNotification>(
                          onNotification: (n) {
                            if (n.metrics.extentAfter < 400) {
                              controller.loadMore();
                            }
                            return false;
                          },
                          child: ListView.builder(
                            physics: const AlwaysScrollableScrollPhysics(),
                            padding: const EdgeInsets.only(bottom: 100),
                            itemCount: products.length + (showFooter ? 1 : 0),
                            itemBuilder: (_, i) => i < products.length
                                ? _productRow(context, products[i])
                                : _listFooter(context),
                          ),
                        ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  String _filterLabel(BuildContext context, String key) {
    final l = context.l10n;
    return switch (key) {
      'active' => l.prodFilterActive,
      'out' => l.prodFilterOut,
      'paused' => l.prodFilterPaused,
      'draft' => l.prodFilterDrafts,
      _ => l.prodFilterAll,
    };
  }

  Widget _listFooter(BuildContext context) {
    if (controller.loadMoreFailed.value) {
      return LoadErrorInline(
        title: context.l10n.loadErrorMore,
        margin: const EdgeInsets.fromLTRB(20, 4, 20, 12),
        onRetry: controller.loadMore,
      );
    }
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Center(
        child: SizedBox(
          width: 22,
          height: 22,
          child: CircularProgressIndicator(
              strokeWidth: 2.4, color: SellerColors.primary),
        ),
      ),
    );
  }

  Widget _emptyState(BuildContext context) {
    final l = context.l10n;
    final filter = controller.filter.value;
    final searching = controller.search.value.trim().isNotEmpty;
    final (title, body) = searching
        ? (l.quickSearchEmptyTitle, l.quickSearchEmptyBody)
        : switch (filter) {
            'active' => (l.prodEmptyActiveTitle, l.prodEmptyActiveBody),
            'out' => (l.prodEmptyOutTitle, l.prodEmptyOutBody),
            'paused' => (l.prodEmptyPausedTitle, l.prodEmptyPausedBody),
            'draft' => (l.prodEmptyDraftsTitle, l.prodEmptyDraftsBody),
            _ => (l.prodEmptyAllTitle, l.prodEmptyAllBody),
          };

    return SellerCard(
      margin: EdgeInsets.zero,
      padding: const EdgeInsets.fromLTRB(16, 28, 16, 22),
      child: Column(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: SellerColors.primarySoft,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Center(
              child: PhosphorIcon(
                PhosphorIconsRegular.package,
                size: 26,
                color: SellerColors.primary,
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(title, style: sText(size: 15, weight: FontWeight.w800)),
          const SizedBox(height: 4),
          Text(
            body,
            textAlign: TextAlign.center,
            style: sText(
                size: 12.5,
                weight: FontWeight.w500,
                color: SellerColors.muted,
                height: 1.4),
          ),
          if (filter == 'all' && !searching) ...[
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => Get.toNamed(AppRoutes.productCreate),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 11),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: SellerColors.primarySoft,
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(color: SellerColors.primary),
                      ),
                      child: Text(
                        l.prodAddProduct,
                        style: sText(
                          size: 12.5,
                          weight: FontWeight.w800,
                          color: SellerColors.primaryStrong,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: GestureDetector(
                    onTap: AppNav.toSnapToList,
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 11),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: SellerColors.primary,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        l.prodSnapToList,
                        style: sText(
                            size: 12.5,
                            weight: FontWeight.w800,
                            color: SellerColors.onPrimary),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _searchField(BuildContext context) {
    final l = context.l10n;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 2, 20, 8),
      child: TextField(
        onChanged: controller.setSearch,
        textInputAction: TextInputAction.search,
        style: sText(size: 14, weight: FontWeight.w500),
        decoration: InputDecoration(
          isDense: true,
          hintText: l.quickSearchHint,
          hintStyle: sText(size: 13.5, color: SellerColors.muted),
          prefixIcon: Padding(
            padding: const EdgeInsetsDirectional.only(start: 12, end: 8),
            child: PhosphorIcon(PhosphorIconsRegular.magnifyingGlass,
                size: 18, color: SellerColors.muted),
          ),
          prefixIconConstraints: const BoxConstraints(minWidth: 0),
          filled: true,
          fillColor: SellerColors.field,
          contentPadding: const EdgeInsets.symmetric(vertical: 11),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  /// Visible to customers (orderable, or shown as sold out).
  static bool _isLive(SellerProduct p) =>
      p.status == SellerProductStatus.active ||
      p.status == SellerProductStatus.outOfStock;

  /// Available ⇄ sold out without opening the editor. Hidden for drafts and
  /// paused products; locked (by an admin) shows a lock instead.
  Widget _quickSwitch(BuildContext context, SellerProduct product) {
    if (!_isLive(product)) return const SizedBox(width: 4);
    if (product.adminLocked) {
      return Tooltip(
        message: product.adminLockReason ?? context.l10n.quickLockedBody,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: PhosphorIcon(PhosphorIconsFill.lock,
              size: 18, color: SellerColors.muted),
        ),
      );
    }
    return Obx(() {
      final busy = controller.isBusy(product.id);
      return Semantics(
        label: context.l10n.quickAvailableLabel,
        child: Switch.adaptive(
          value: product.isAvailable,
          activeTrackColor: SellerColors.success,
          onChanged: busy
              ? null
              : (v) => v
                  ? _toggle(product, available: true)
                  : _askSoldOut(context, product),
        ),
      );
    });
  }

  Future<void> _askSoldOut(BuildContext context, SellerProduct product) async {
    final l = context.l10n;
    final choice = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: SellerColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheet) => SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(8, 16, 8, 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
                child: Text(product.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: sText(size: 16, weight: FontWeight.w800)),
              ),
              ListTile(
                leading: PhosphorIcon(PhosphorIconsRegular.moonStars,
                    color: SellerColors.ink),
                title: Text(l.quickSoldOutToday,
                    style: sText(size: 14.5, weight: FontWeight.w600)),
                subtitle: Text(l.quickSoldOutTodayBody,
                    style: sText(size: 12, color: SellerColors.muted)),
                onTap: () => Navigator.of(sheet).pop('today'),
              ),
              ListTile(
                leading: PhosphorIcon(PhosphorIconsRegular.prohibit,
                    color: SellerColors.ink),
                title: Text(l.quickMarkSoldOut,
                    style: sText(size: 14.5, weight: FontWeight.w600)),
                subtitle: Text(l.quickMarkSoldOutBody,
                    style: sText(size: 12, color: SellerColors.muted)),
                onTap: () => Navigator.of(sheet).pop('off'),
              ),
            ],
          ),
        ),
      ),
    );
    if (choice == null) return;
    await _toggle(product, available: false, untilTomorrow: choice == 'today');
  }

  Future<void> _toggle(SellerProduct product,
      {required bool available, bool untilTomorrow = false}) async {
    final error = await controller.setAvailability(product,
        available: available, untilTomorrow: untilTomorrow);
    if (error != null) {
      RapidToast.error(error);
    }
  }

  PopupMenuItem<String> _menuItem(String value, IconData icon, String label) =>
      PopupMenuItem(
        value: value,
        child: Row(
          children: [
            PhosphorIcon(icon, size: 18, color: SellerColors.ink),
            const SizedBox(width: 10),
            Text(label, style: sText(size: 14)),
          ],
        ),
      );

  // The editor refreshes this list itself after a save or delete.
  void _openEditor(SellerProduct product) =>
      Get.toNamed(AppRoutes.productEditWithId('${product.id}'));

  Future<void> _confirmDelete(
      BuildContext context, SellerProduct product) async {
    final l = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: SellerColors.surface,
        title: Text(l.prodDeleteTitle,
            style: sText(size: 17, weight: FontWeight.w800)),
        content: Text(
          l.prodDeleteBody(product.title),
          style: sText(
              size: 13.5,
              weight: FontWeight.w500,
              color: SellerColors.muted,
              height: 1.45),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l.commonCancel,
                style: sText(size: 14, color: SellerColors.ink)),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l.commonDelete,
                style: sText(
                    size: 14,
                    weight: FontWeight.w800,
                    color: SellerColors.danger)),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    final ok = await controller.deleteProduct(product.id);
    if (ok) {
      RapidToast.success(product.title, title: l10n.prodDeleted);
    } else {
      RapidToast.error(l10n.prodDeleteFailed);
    }
  }

  Widget _thumb(SellerProduct product) {
    final fallback = Center(
      child: PhosphorIcon(
        PhosphorIconsRegular.package,
        size: 24,
        color: SellerColors.muted.withValues(alpha: 0.6),
      ),
    );
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: Container(
        width: 58,
        height: 58,
        color: SellerColors.field,
        child: product.hasImage
            ? Image(
                image: NetworkImage(mediaUrl(product.heroImageUrl)!),
                fit: BoxFit.cover,
                width: 58,
                height: 58,
                errorBuilder: (_, __, ___) => fallback,
                frameBuilder: (_, child, frame, sync) =>
                    sync || frame != null ? child : fallback,
              )
            : fallback,
      ),
    );
  }

  Widget _productRow(BuildContext context, SellerProduct product) {
    final l = context.l10n;
    return SellerCard(
      padding: const EdgeInsetsDirectional.fromSTEB(11, 11, 2, 11),
      onTap: () => _openEditor(product),
      child: Row(
        children: [
          _thumb(product),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(product.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style:
                        sText(size: 14, weight: FontWeight.w600, height: 1.25)),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(product.priceLabel, style: sMono(size: 13)),
                    if (product.adminLocked)
                      SellerBadge(
                          label: l.quickLockedBadge,
                          variant: SellerBadgeVariant.danger,
                          icon: PhosphorIconsFill.lock)
                    else if (product.status == SellerProductStatus.outOfStock &&
                        !product.isOutOfStock)
                      SellerBadge(
                          label: product.availableAgainAt != null
                              ? l.quickBackAt(HoursFormat.of(context)
                                  .moment(product.availableAgainAt!))
                              : l.quickSoldOutBadge,
                          variant: SellerBadgeVariant.danger)
                    else if (product.isOutOfStock)
                      SellerBadge(
                          label: l.prodOutOfStock,
                          variant: SellerBadgeVariant.danger)
                    else if (product.stock != null && product.stock! <= 5)
                      SellerBadge(
                          label: l.prodStockLeft(product.stock!),
                          variant: SellerBadgeVariant.warning)
                    else
                      Text(
                        product.stockLabel,
                        style: sText(
                            size: 12,
                            weight: FontWeight.w500,
                            color: SellerColors.muted),
                      ),
                    if (product.ai)
                      SellerBadge(
                        label: l.prodAiBadge,
                        variant: SellerBadgeVariant.ai,
                        icon: PhosphorIconsFill.sparkle,
                      ),
                    if (product.status == SellerProductStatus.paused)
                      SellerBadge(
                          label: l.prodStatusPaused,
                          variant: SellerBadgeVariant.neutral),
                    if (product.status == SellerProductStatus.draft)
                      SellerBadge(
                          label: l.prodStatusDraft,
                          variant: SellerBadgeVariant.neutral),
                  ],
                ),
              ],
            ),
          ),
          _quickSwitch(context, product),
          PopupMenuButton<String>(
            tooltip: l.prodMoreActions,
            color: SellerColors.surface,
            icon: PhosphorIcon(
              PhosphorIconsRegular.dotsThreeVertical,
              size: 20,
              color: SellerColors.muted,
            ),
            onSelected: (action) {
              if (action == 'edit') _openEditor(product);
              if (action == 'delete') _confirmDelete(context, product);
              if (action == 'sold_out') _toggle(product, available: false);
              if (action == 'sold_out_today') {
                _toggle(product, available: false, untilTomorrow: true);
              }
              if (action == 'available') _toggle(product, available: true);
            },
            itemBuilder: (_) => [
              if (_isLive(product) && !product.adminLocked) ...[
                if (product.isAvailable) ...[
                  _menuItem('sold_out', PhosphorIconsRegular.prohibit,
                      l.quickMarkSoldOut),
                  _menuItem('sold_out_today', PhosphorIconsRegular.moonStars,
                      l.quickSoldOutToday),
                ] else
                  _menuItem('available', PhosphorIconsRegular.checkCircle,
                      l.quickMarkAvailable),
              ],
              PopupMenuItem(
                value: 'edit',
                child: Row(
                  children: [
                    PhosphorIcon(PhosphorIconsRegular.pencilSimple,
                        size: 18, color: SellerColors.ink),
                    const SizedBox(width: 10),
                    Text(l.commonEdit, style: sText(size: 14)),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'delete',
                child: Row(
                  children: [
                    PhosphorIcon(PhosphorIconsRegular.trash,
                        size: 18, color: SellerColors.danger),
                    const SizedBox(width: 10),
                    Text(l.commonDelete,
                        style: sText(size: 14, color: SellerColors.danger)),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
