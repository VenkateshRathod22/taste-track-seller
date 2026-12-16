import 'dart:async';

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';
import 'package:rapidmart_ui/rapidmart_ui.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/navigation/app_nav.dart';
import '../../../core/theme/seller_colors.dart';
import '../../../core/widgets/seller_ui.dart';
import '../../../core/models/seller_product.dart';
import '../controllers/product_edit_controller.dart';
import '../../../core/money/money.dart';
import '../../../core/network/media_url.dart';

/// Dark wash over a photo so the pills on it stay readable in both themes.
const _photoScrim = Color(0x8C000000);

const _numberKeyboard = TextInputType.numberWithOptions(decimal: true);

class ProductEditScreen extends GetView<ProductEditController> {
  const ProductEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: RapidBrand.brightness == Brightness.dark
          ? SystemUiOverlayStyle.light
          : SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: SellerColors.page,
        body: Obx(() {
          final l = context.l10n;
          if (controller.isLoading.value) {
            return Center(
                child: CircularProgressIndicator(color: SellerColors.primary));
          }
          final busy = controller.isBusy;
          return Column(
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
                        controller.isNew.value
                            ? l.prodAddProduct
                            : l.prodEditProduct,
                        style: sText(size: 18, weight: FontWeight.w800),
                      ),
                    ),
                    if (!controller.isNew.value && controller.productId != null)
                      IconButton(
                        tooltip: l.prodDeleteProduct,
                        onPressed: busy ? null : () => _confirmDelete(context),
                        icon: controller.isDeleting.value
                            ? SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                    strokeWidth: 2, color: SellerColors.danger),
                              )
                            : PhosphorIcon(PhosphorIconsRegular.trash,
                                size: 20, color: SellerColors.danger),
                      ),
                  ],
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
                  children: [
                    if (controller.errorMessage.value.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Text(
                          controller.errorMessage.value,
                          style: sText(size: 13, color: SellerColors.danger),
                        ),
                      ),
                    if (controller.adminLocked.value) _lockBanner(context),
                    _photoBlock(context),
                    const SizedBox(height: 18),
                    _sectionTitle(l.prodSectionBasics),
                    _label(l.prodFieldTitle),
                    TextField(
                      controller: controller.title,
                      maxLength: ProductLimits.title,
                      textInputAction: TextInputAction.next,
                      decoration: _dec(
                        hint: l.prodFieldTitleHint,
                        error: controller.titleError.value,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _label(l.prodFieldDescription),
                    TextField(
                      controller: controller.description,
                      maxLines: 4,
                      maxLength: ProductLimits.description,
                      decoration: _dec(hint: l.prodFieldDescriptionHint),
                    ),
                    const SizedBox(height: 18),
                    _sectionTitle(l.prodSectionPricing),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _label(l.prodFieldSalePrice),
                              TextField(
                                controller: controller.price,
                                keyboardType: _numberKeyboard,
                                decoration: _dec(
                                  money: true,
                                  error: controller.priceError.value,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _label(l.prodFieldOriginalPrice),
                              TextField(
                                controller: controller.compareAtPrice,
                                keyboardType: _numberKeyboard,
                                decoration: _dec(
                                  hint: l.commonOptional,
                                  money: true,
                                  error: controller.compareError.value,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      l.prodPricingHelp,
                      style: sText(
                          size: 12,
                          weight: FontWeight.w500,
                          color: SellerColors.muted),
                    ),
                    if (controller.isPharmacy) ...[
                      const SizedBox(height: 18),
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(l.rxProductRequires,
                                    style: sText(
                                        size: 13.5, weight: FontWeight.w700)),
                                Text(l.rxProductRequiresHelp,
                                    style: sText(
                                        size: 12,
                                        weight: FontWeight.w500,
                                        color: SellerColors.muted,
                                        height: 1.35)),
                              ],
                            ),
                          ),
                          Switch.adaptive(
                            value: controller.requiresPrescription.value,
                            onChanged: (v) =>
                                controller.requiresPrescription.value = v,
                            activeTrackColor: SellerColors.primary,
                          ),
                        ],
                      ),
                    ],
                    const SizedBox(height: 18),
                    _sectionTitle(l.prodSectionInventory),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(l.quickTrackStock,
                                  style: sText(
                                      size: 13.5, weight: FontWeight.w700)),
                              Text(
                                controller.trackStock.value
                                    ? l.quickTrackStockOn
                                    : l.quickTrackStockOff,
                                style: sText(
                                    size: 12,
                                    weight: FontWeight.w500,
                                    color: SellerColors.muted,
                                    height: 1.35),
                              ),
                            ],
                          ),
                        ),
                        Switch.adaptive(
                          value: controller.trackStock.value,
                          onChanged: controller.setTrackStock,
                          activeTrackColor: SellerColors.primary,
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (controller.trackStock.value) ...[
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _label(l.prodFieldStock),
                                TextField(
                                  controller: controller.stock,
                                  keyboardType: TextInputType.number,
                                  decoration: _dec(
                                    hint: l.snapStockHint,
                                    error: controller.stockError.value,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 10),
                        ],
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _label(l.prodFieldSku),
                              TextField(
                                controller: controller.sku,
                                maxLength: ProductLimits.sku,
                                decoration: _dec(
                                  hint: l.commonOptional,
                                  error: controller.skuError.value,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    // For the store's till (docs/POS_PLAN.md §19).
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _label(l.prodBarcode),
                              TextField(
                                controller: controller.barcode,
                                maxLength: 32,
                                decoration: _dec(hint: l.commonOptional),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _label(l.posScaleCode),
                              TextField(
                                controller: controller.scaleCode,
                                maxLength: 5,
                                keyboardType: TextInputType.number,
                                decoration: _dec(
                                  hint: l.posScaleCodeHint,
                                  error: controller.scaleCodeError.value,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(l.posSoldByWeight,
                                  style: sText(
                                      size: 13.5, weight: FontWeight.w700)),
                              Text(l.posSoldByWeightBody,
                                  style: sText(
                                      size: 12,
                                      weight: FontWeight.w500,
                                      color: SellerColors.muted,
                                      height: 1.35)),
                            ],
                          ),
                        ),
                        Switch.adaptive(
                          value: controller.soldByWeight.value,
                          onChanged: (v) => controller.soldByWeight.value = v,
                          activeTrackColor: SellerColors.primary,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _label(l.prodFieldTags),
                    TextField(
                      controller: controller.tags,
                      decoration: _dec(hint: l.prodFieldTagsHint),
                    ),
                    const SizedBox(height: 18),
                    _sectionTitle(l.prodSectionListing),
                    _label(l.prodFieldStatus),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final s in [
                          'active',
                          'paused',
                          'out_of_stock',
                          'draft'
                        ])
                          Opacity(
                            opacity: _statusBlocked(s) ? 0.4 : 1,
                            child: SellerTabChip(
                              label: _statusLabel(context, s),
                              active: controller.status.value == s,
                              onTap: () {
                                if (_statusBlocked(s)) {
                                  RapidToast.info(
                                      controller.adminLockReason.value ??
                                          l.quickLockedBody,
                                      title: l.quickLockedBadge);
                                  return;
                                }
                                controller.status.value = s;
                              },
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _label(l.prodFieldCategory),
                    _categoryField(context),
                    if (controller.specFields.isNotEmpty) ...[
                      const SizedBox(height: 18),
                      _sectionTitle(l.prodSectionSpecs),
                      Text(
                        l.prodSpecsHelp,
                        style: sText(
                            size: 12.5,
                            weight: FontWeight.w500,
                            color: SellerColors.muted),
                      ),
                      const SizedBox(height: 10),
                      for (final field in controller.specFields) ...[
                        _label(field.unit == null
                            ? field.name
                            : '${field.name} (${field.unit})'),
                        _specInput(context, field),
                        const SizedBox(height: 10),
                      ],
                      if (controller.specsError.value case final error?)
                        Text(error,
                            style: sText(
                                size: 12,
                                weight: FontWeight.w500,
                                color: SellerColors.danger)),
                    ],
                    const SizedBox(height: 18),
                    _sectionTitle(l.prodSectionOptions),
                    Text(
                      l.prodOptionsHelp,
                      style: sText(
                          size: 12.5,
                          weight: FontWeight.w500,
                          color: SellerColors.muted,
                          height: 1.4),
                    ),
                    const SizedBox(height: 12),
                    for (var i = 0;
                        i < controller.optionGroups.length;
                        i++) ...[
                      _optionGroupCard(context, i),
                      const SizedBox(height: 10),
                    ],
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: controller.addVariationGroup,
                            icon: const PhosphorIcon(
                                PhosphorIconsRegular.squaresFour,
                                size: 16),
                            label: Text(l.prodAddVariation),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: SellerColors.ink,
                              side: BorderSide(color: SellerColors.border),
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14)),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: controller.addAddonGroup,
                            icon: const PhosphorIcon(
                                PhosphorIconsRegular.plusCircle,
                                size: 16),
                            label: Text(l.prodAddAddons),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: SellerColors.ink,
                              side: BorderSide(color: SellerColors.border),
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14)),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    IgnorePointer(
                      ignoring: busy,
                      child: AnimatedOpacity(
                        duration: const Duration(milliseconds: 150),
                        opacity: busy ? 0.55 : 1,
                        child: SellerPrimaryBtn(
                          label: controller.isUploading.value
                              ? l.prodUploadingPhoto
                              : controller.isSaving.value
                                  ? l.commonSaving
                                  : l.prodSaveProduct,
                          onPressed: controller.save,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        }),
      ),
    );
  }

  Future<void> _confirmDelete(BuildContext context) async {
    final l = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: SellerColors.surface,
        title: Text(l.prodDeleteTitle,
            style: sText(size: 17, weight: FontWeight.w800)),
        content: Text(
          l.prodDeleteBody(controller.title.text.trim()),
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
    if (confirmed == true) await controller.deleteProduct();
  }

  Widget _photoBlock(BuildContext context) {
    final l = context.l10n;
    final url = controller.heroImageUrl.value;
    final pending = controller.pendingImagePath.value;
    final uploading = controller.isUploading.value;
    ImageProvider? coverImage;
    ImageProvider? image1;
    ImageProvider? image2;
    ImageProvider? image3;
    ImageProvider? image4;
    ImageProvider? image5;

    if (pending != null) {
      coverImage = FileImage(File(pending));
    } else if (url != null) {
      coverImage = NetworkImage(mediaUrl(url)!);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: uploading ? null : controller.pickImage,
          child: Container(
            height: 160,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: SellerColors.field,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: SellerColors.border),
            ),
            child: Stack(
              fit: StackFit.expand,
              children: [
                if (coverImage != null)
                  Image(
                    image: coverImage,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Center(
                      child: PhosphorIcon(PhosphorIconsRegular.imageBroken,
                          size: 28, color: SellerColors.muted),
                    ),
                  )
                else
                  Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        PhosphorIcon(
                          PhosphorIconsRegular.camera,
                          size: 28,
                          color: SellerColors.muted,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          l.prodAddPhoto,
                          style: sText(
                            size: 13,
                            weight: FontWeight.w600,
                            color: SellerColors.muted,
                          ),
                        ),
                      ],
                    ),
                  ),
                if (uploading)
                  Container(
                    color: _photoScrim,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 26,
                          height: 26,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.6,
                            color: SellerColors.onPrimary,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          l.prodUploadingPhoto,
                          style: sText(
                            size: 12.5,
                            weight: FontWeight.w700,
                            color: SellerColors.onPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),

                // 3. CAMERA BUTTON - ALWAYS ON TOP
                Align(
                  alignment: AlignmentDirectional.topStart,
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _photoPill(
                          label: l.prodCoverImage,
                          icon: PhosphorIconsRegular.camera,
                          onTap: () {},
                        ),
                      ],
                    ),
                  ),
                ),

                if (url != null)
                  Align(
                    alignment: AlignmentDirectional.bottomEnd,
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _photoPill(
                            label: l.prodRemovePhoto,
                            icon: PhosphorIconsRegular.trash,
                            onTap: controller.removeImage,
                          ),
                          const SizedBox(width: 8),
                          _photoPill(
                            label: l.prodChangePhoto,
                            icon: PhosphorIconsRegular.camera,
                            onTap: controller.pickImage,
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: _label(l.prodOtherImageSubTitle),
        ),
        SizedBox(
          height: 98,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (int i = 0; i < 5; i++) ...[
                  _otherImage(i, l),
                  if (i != 4) const SizedBox(width: 10),
                ],
              ],
            ),
          ),
        )
      ],
    );
  }

  Widget _otherImage(int index, AppLocalizations l) {
    final uploading = controller.otherImageUploading[index].value;

    final path = controller.otherImagePaths[index];
    final url = controller.otherImageUrls[index];

    ImageProvider? image;

    if (path != null) {
      image = FileImage(File(path));
    } else if (url != null) {
      image = NetworkImage(mediaUrl(url)!);
    }

    return SizedBox(
      width: 98,
      height: 98,
      child: GestureDetector(
        onTap: uploading ? null : () => controller.pickOtherImage(index),
        child: Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: SellerColors.field,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: SellerColors.border),
          ),
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (image != null)
                Image(
                  image: image,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Center(
                    child: PhosphorIcon(
                      PhosphorIconsRegular.imageBroken,
                      size: 28,
                      color: SellerColors.muted,
                    ),
                  ),
                )
              else
                Center(
                  child: PhosphorIcon(
                    PhosphorIconsRegular.plus,
                    size: 28,
                    color: SellerColors.muted,
                  ),
                ),
              if (uploading)
                Container(
                  color: _photoScrim,
                  child: Center(
                    child: SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.5,
                        color: SellerColors.onPrimary,
                      ),
                    ),
                  ),
                ),
              if (!uploading && image != null)
                Positioned(
                  top: 4,
                  right: 4,
                  child: GestureDetector(
                    onTap: () => controller.removeOtherImage(index),
                    child: Container(
                      padding: const EdgeInsets.all(5),
                      decoration: const BoxDecoration(
                        color: _photoScrim,
                        shape: BoxShape.circle,
                      ),
                      child: const PhosphorIcon(
                        PhosphorIconsRegular.x,
                        size: 13,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _photoPill({
    required String label,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Material(
      color: _photoScrim,
      borderRadius: BorderRadius.circular(999),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              PhosphorIcon(icon, size: 14, color: SellerColors.onPrimary),
              const SizedBox(width: 5),
              Text(
                label,
                style: sText(
                  size: 12,
                  weight: FontWeight.w700,
                  color: SellerColors.onPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _categoryField(BuildContext context) {
    final l = context.l10n;
    final selected = controller.categories
        .where((c) => c.id == controller.categoryId.value)
        .firstOrNull;
    final name = selected?.name ??
        (controller.categoryId.value != null
            ? controller.categoryName.value
            : null);
    final error = controller.categoryError.value;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () => _openCategoryPicker(context),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            decoration: BoxDecoration(
              color: SellerColors.surface,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                  color: error != null
                      ? SellerColors.danger
                      : SellerColors.border),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    name ?? l.prodSelectCategoryHint,
                    style: sText(
                      size: 14,
                      weight: FontWeight.w600,
                      color:
                          name == null ? SellerColors.muted : SellerColors.ink,
                    ),
                  ),
                ),
                PhosphorIcon(
                  PhosphorIconsRegular.caretDown,
                  size: 16,
                  color: SellerColors.muted,
                ),
              ],
            ),
          ),
        ),
        if (error != null)
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 12, top: 6),
            child: Text(error,
                style: sText(
                    size: 12,
                    weight: FontWeight.w500,
                    color: SellerColors.danger)),
          ),
      ],
    );
  }

  Future<void> _openCategoryPicker(BuildContext context) async {
    if (controller.categories.isEmpty) controller.reloadCategories();
    final selectedId = await Get.bottomSheet<int>(
      Container(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.72,
        ),
        decoration: BoxDecoration(
          color: SellerColors.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 10),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: SellerColors.border,
                borderRadius: BorderRadius.circular(999),
              ),
            ),
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(20, 16, 12, 8),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      context.l10n.prodSelectCategoryTitle,
                      style: sText(
                          size: 17,
                          weight: FontWeight.w800,
                          letterSpacing: -0.01 * 17),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).maybePop(),
                    tooltip: context.l10n.commonClose,
                    icon: PhosphorIcon(
                      PhosphorIconsRegular.x,
                      size: 18,
                      color: SellerColors.muted,
                    ),
                  ),
                ],
              ),
            ),
            Divider(height: 1, color: SellerColors.border),
            Flexible(
              child: Obx(() {
                if (controller.categories.isEmpty) {
                  return Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(
                      context.l10n.prodNoCategories,
                      style: sText(size: 13, color: SellerColors.muted),
                    ),
                  );
                }
                return ListView.separated(
                  padding: EdgeInsets.fromLTRB(
                    12,
                    8,
                    12,
                    16 + MediaQuery.paddingOf(context).bottom,
                  ),
                  itemCount: controller.categories.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 4),
                  itemBuilder: (sheetContext, i) {
                    final category = controller.categories[i];
                    final active = controller.categoryId.value == category.id;
                    return Material(
                      color: active
                          ? SellerColors.primarySoft
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(14),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(14),
                        onTap: () =>
                            Navigator.of(sheetContext).pop(category.id),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 14),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  category.name,
                                  style: sText(
                                    size: 14.5,
                                    weight: active
                                        ? FontWeight.w800
                                        : FontWeight.w600,
                                    color: active
                                        ? SellerColors.primaryStrong
                                        : SellerColors.ink,
                                  ),
                                ),
                              ),
                              if (active)
                                PhosphorIcon(
                                  PhosphorIconsBold.check,
                                  size: 18,
                                  color: SellerColors.primary,
                                ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
    );

    if (selectedId != null) {
      controller.categoryId.value = selectedId;
      controller.categoryError.value = null;
    }
  }

  Widget _specInput(BuildContext context, SpecField field) {
    final l = context.l10n;
    switch (field.type) {
      case 'select':
      case 'boolean':
        final choices = field.type == 'boolean'
            ? {'yes': l.commonYes, 'no': l.commonNo}
            : {for (final o in field.options) o: o};
        final current = controller.specValues[field.key] ?? '';
        return Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final entry in choices.entries)
              SellerTabChip(
                label: entry.value,
                active: current == entry.key,
                // Tap again to clear.
                onTap: () => controller.specValues[field.key] =
                    current == entry.key ? '' : entry.key,
              ),
          ],
        );
      default:
        return TextField(
          controller: controller.specText(field.key),
          keyboardType: field.type == 'number'
              ? const TextInputType.numberWithOptions(decimal: true)
              : TextInputType.text,
          maxLength: 255,
          decoration: _dec(hint: l.prodSpecNotSet),
        );
    }
  }

  /// Locked by an admin: only paused or draft may be picked.
  bool _statusBlocked(String status) =>
      controller.adminLocked.value &&
      (status == 'active' || status == 'out_of_stock');

  Widget _lockBanner(BuildContext context) {
    final l = context.l10n;
    final reason = controller.adminLockReason.value;
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: SellerColors.dangerSoft,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PhosphorIcon(PhosphorIconsFill.lock,
              size: 18, color: SellerColors.danger),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.quickLockedTitle,
                    style: sText(
                        size: 13.5,
                        weight: FontWeight.w800,
                        color: SellerColors.danger)),
                const SizedBox(height: 3),
                Text(
                  reason == null || reason.isEmpty
                      ? l.quickLockedBody
                      : l.quickLockedReason(reason),
                  style: sText(
                      size: 12.5,
                      weight: FontWeight.w500,
                      color: SellerColors.ink,
                      height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _statusLabel(BuildContext context, String status) {
    final l = context.l10n;
    return switch (status) {
      'active' => l.prodStatusActive,
      'paused' => l.prodStatusPaused,
      'out_of_stock' => l.prodStatusOutOfStock,
      _ => l.prodStatusDraft,
    };
  }

  Widget _optionGroupCard(BuildContext context, int index) {
    final l = context.l10n;
    final group = controller.optionGroups[index];
    final isMultiple = group.selectionType == 'multiple';

    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(14, 12, 10, 10),
      decoration: BoxDecoration(
        color: SellerColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: SellerColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(
                  color: SellerColors.primarySoft,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  isMultiple ? l.prodGroupAddons : l.prodGroupVariation,
                  style: sText(
                      size: 11,
                      weight: FontWeight.w800,
                      color: SellerColors.primaryStrong),
                ),
              ),
              const Spacer(),
              IconButton(
                onPressed: () => controller.removeGroup(index),
                tooltip: l.commonDelete,
                icon: PhosphorIcon(PhosphorIconsRegular.trash,
                    size: 18, color: SellerColors.danger),
                visualDensity: VisualDensity.compact,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
              ),
            ],
          ),
          const SizedBox(height: 8),
          TextField(
            controller: group.name,
            maxLength: ProductLimits.optionText,
            decoration: _dec(
                hint: isMultiple
                    ? l.prodGroupNameHintAddons
                    : l.prodGroupNameHintVariation),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              SellerTabChip(
                label: l.prodSingleChoice,
                active: !isMultiple,
                onTap: () => controller.setGroupSelectionType(index, 'single'),
              ),
              SellerTabChip(
                label: l.prodMultiChoice,
                active: isMultiple,
                onTap: () =>
                    controller.setGroupSelectionType(index, 'multiple'),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Expanded(
                child: Text(
                  l.prodRequiredForCheckout,
                  style: sText(
                      size: 13,
                      weight: FontWeight.w600,
                      color: SellerColors.ink),
                ),
              ),
              Switch.adaptive(
                value: group.isRequired,
                onChanged: (v) => controller.setGroupRequired(index, v),
                activeTrackColor: SellerColors.primary,
              ),
            ],
          ),
          const SizedBox(height: 4),
          for (var o = 0; o < group.options.length; o++)
            _optionRow(context, index, o),
          TextButton.icon(
            onPressed: () => controller.addOption(index),
            icon: const PhosphorIcon(PhosphorIconsRegular.plus, size: 14),
            label: Text(l.prodAddOption),
            style: TextButton.styleFrom(
              foregroundColor: SellerColors.primaryStrong,
              padding: const EdgeInsets.symmetric(horizontal: 4),
            ),
          ),
        ],
      ),
    );
  }

  Widget _optionRow(BuildContext context, int groupIndex, int o) {
    final l = context.l10n;
    final group = controller.optionGroups[groupIndex];
    final option = group.options[o];
    final isMultiple = group.selectionType == 'multiple';
    InputDecoration compact(InputDecoration d) => d.copyWith(
          filled: true,
          fillColor: SellerColors.surface,
          isDense: true,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        );

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsetsDirectional.fromSTEB(10, 10, 4, 6),
      decoration: BoxDecoration(
        color: SellerColors.field,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: option.value,
                  maxLength: ProductLimits.optionText,
                  decoration: compact(_dec(
                    hint: isMultiple
                        ? l.prodOptionNameHint
                        : l.prodOptionValueHint,
                  )),
                ),
              ),
              IconButton(
                onPressed: () => controller.removeOption(groupIndex, o),
                tooltip: l.commonDelete,
                icon: PhosphorIcon(PhosphorIconsRegular.x,
                    size: 16, color: SellerColors.muted),
                visualDensity: VisualDensity.compact,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: TextField(
                  controller: option.priceDelta,
                  keyboardType: const TextInputType.numberWithOptions(
                      decimal: true, signed: true),
                  decoration: compact(_dec(
                    hint: l.prodOptionPriceHint,
                    money: true,
                    error: option.priceError,
                  )),
                ),
              ),
              const SizedBox(width: 8),
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Column(
                  children: [
                    Switch.adaptive(
                      value: option.isAvailable,
                      onChanged: option.id != null &&
                              controller.optionBusy.contains(option.id)
                          ? null
                          : (v) =>
                              controller.setOptionAvailable(groupIndex, o, v),
                      activeTrackColor: SellerColors.success,
                    ),
                    Text(
                      option.isAvailable
                          ? l.prodOptionAvailable
                          : l.prodOptionUnavailable,
                      style: sText(
                        size: 11,
                        weight: FontWeight.w700,
                        color: option.isAvailable
                            ? SellerColors.success
                            : SellerColors.muted,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 6),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: TextField(
                  controller: option.stock,
                  keyboardType: TextInputType.number,
                  decoration: compact(_dec(
                    hint: l.prodOptStockHint,
                    error: option.stockError,
                  )).copyWith(
                    labelText: l.prodOptStock,
                    floatingLabelBehavior: FloatingLabelBehavior.always,
                  ),
                ),
              ),
              if (option.initialStock != null) ...[
                const SizedBox(width: 8),
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: _stockBadge(
                    option.isOutOfStock
                        ? l.prodOptOutOfStock
                        : l.prodOptStockLeft(option.initialStock!),
                    outOfStock: option.isOutOfStock,
                    low: option.initialStock! <= 3,
                  ),
                ),
              ],
              const SizedBox(width: 6),
            ],
          ),
        ],
      ),
    );
  }

  /// The option's saved stock: "Out of stock" (red), or "N left" (amber
  /// when running low).
  Widget _stockBadge(String text,
      {required bool outOfStock, required bool low}) {
    final (bg, fg) = outOfStock
        ? (SellerColors.dangerSoft, SellerColors.danger)
        : low
            ? (SellerColors.warningSoft, SellerColors.warning)
            : (SellerColors.primarySoft, SellerColors.primaryStrong);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: sText(size: 11, weight: FontWeight.w800, color: fg),
      ),
    );
  }

  Widget _sectionTitle(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Text(
          text,
          style: sText(
              size: 15, weight: FontWeight.w800, letterSpacing: -0.01 * 15),
        ),
      );

  Widget _label(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: Text(text,
            style: sText(
                size: 12, weight: FontWeight.w700, color: SellerColors.muted)),
      );

  /// [money] puts the currency symbol on the market's side of the field.
  InputDecoration _dec({String? hint, bool money = false, String? error}) =>
      InputDecoration(
        hintText: hint,
        errorText: error,
        errorMaxLines: 2,
        counterText: '',
        filled: true,
        fillColor: SellerColors.surface,
        prefixText: money ? Money.inputPrefix : null,
        suffixText: money ? Money.inputSuffix : null,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: SellerColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: SellerColors.primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: SellerColors.danger),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: SellerColors.danger, width: 1.5),
        ),
      );
}
