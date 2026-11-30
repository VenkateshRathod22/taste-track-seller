import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';
import 'package:rapidmart_ui/rapidmart_ui.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/models/seller_onboarding.dart';
import '../../../core/money/money.dart';
import '../../../core/navigation/app_nav.dart';
import '../../../core/theme/seller_colors.dart';
import '../../../core/widgets/seller_ui.dart';
import '../controllers/snap_to_list_controller.dart';

/// Dark wash over the photo while it's analysed; dark in both themes.
const _photoScrim = Color(0xD21A1512);

class SnapToListScreen extends GetView<SnapToListController> {
  const SnapToListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: RapidBrand.brightness == Brightness.dark
          ? SystemUiOverlayStyle.light
          : SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: SellerColors.page,
        body: Obx(() {
          final phase = controller.phase.value;
          final reviewing = phase == 'review';
          final analyzing = phase == 'analyzing';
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
                        context.l10n.snapTitle,
                        style: sText(
                            size: 18,
                            weight: FontWeight.w800,
                            letterSpacing: -0.02 * 18),
                      ),
                    ),
                    SellerBadge(
                      label: context.l10n.snapAiBadge,
                      variant: SellerBadgeVariant.ai,
                      icon: PhosphorIconsFill.sparkle,
                    ),
                  ],
                ),
              ),
              if (controller.errorMessage.value.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
                  child: Text(
                    controller.errorMessage.value,
                    style: sText(size: 13, color: SellerColors.danger),
                  ),
                ),
              Expanded(
                child: ListView(
                  children: [
                    _photoBlock(context,
                        reviewing: reviewing, analyzing: analyzing),
                    if (phase == 'pick') _pickActions(context),
                    if (reviewing) ..._reviewFields(context),
                    SizedBox(height: reviewing ? 88 : 24),
                  ],
                ),
              ),
              if (reviewing)
                SellerStickyFooter(
                  child: Row(
                    children: [
                      Expanded(
                        child: IgnorePointer(
                          ignoring: controller.isPublishing.value,
                          child: SellerPrimaryBtn(
                            label: context.l10n.snapDiscard,
                            ghost: true,
                            onPressed: controller.discard,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: IgnorePointer(
                          ignoring: controller.isPublishing.value,
                          child: AnimatedOpacity(
                            duration: const Duration(milliseconds: 150),
                            opacity: controller.isPublishing.value ? 0.6 : 1,
                            child: SellerPrimaryBtn(
                              label: controller.isPublishing.value
                                  ? context.l10n.snapPublishing
                                  : context.l10n.snapPublish,
                              icon: controller.isPublishing.value
                                  ? null
                                  : PhosphorIconsBold.check,
                              onPressed: controller.publish,
                            ),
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

  Widget _pickActions(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
      child: Row(
        children: [
          Expanded(
            child: SellerPrimaryBtn(
              label: context.l10n.snapCamera,
              icon: PhosphorIconsBold.camera,
              onPressed: controller.pickFromCamera,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: SellerPrimaryBtn(
              label: context.l10n.snapGallery,
              ghost: true,
              icon: PhosphorIconsBold.image,
              onPressed: controller.pickFromGallery,
            ),
          ),
        ],
      ),
    );
  }

  Widget _photoBlock(BuildContext context,
      {required bool reviewing, required bool analyzing}) {
    final path = controller.imagePath.value;
    // Mirrored in RTL so the sheen runs from the reading-start corner.
    final rtl = context.isRtl;
    final tint = Color.lerp(SellerColors.field, SellerColors.border, 0.7)!;
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 4, 20, 16),
      child: AspectRatio(
        aspectRatio: 4 / 3,
        child: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: SellerColors.border),
                gradient: LinearGradient(
                  begin: Alignment(rtl ? 1 : -1, -1),
                  end: Alignment(rtl ? -1 : 1, 1),
                  colors: [tint, SellerColors.field, tint],
                  stops: const [0, 0.5, 1],
                  transform: GradientRotation(rtl ? -0.785 : 0.785),
                ),
                image: path != null
                    ? DecorationImage(
                        image: FileImage(File(path)), fit: BoxFit.cover)
                    : null,
              ),
              child: path == null
                  ? Center(
                      child: PhosphorIcon(PhosphorIconsRegular.image,
                          size: 46,
                          color: SellerColors.muted.withValues(alpha: 0.5)),
                    )
                  : null,
            ),
            if (analyzing)
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    color: _photoScrim,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _AiSparkle(size: 36, color: SellerColors.onPrimary),
                      const SizedBox(height: 12),
                      Text(context.l10n.snapAnalyzing,
                          style: sText(
                              size: 16,
                              weight: FontWeight.w800,
                              color: SellerColors.onPrimary)),
                      const SizedBox(height: 6),
                      Text(
                        context.l10n.snapAnalyzingSub,
                        textAlign: TextAlign.center,
                        style: sText(
                            size: 13,
                            weight: FontWeight.w500,
                            color:
                                SellerColors.onPrimary.withValues(alpha: 0.7)),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  List<Widget> _reviewFields(BuildContext context) {
    final l = context.l10n;
    final suggested = controller.suggestedPrice.value;
    final confidence = controller.confidencePercent.value;
    final benchmark = suggested == null || confidence == null
        ? ''
        : l.snapBenchmark(Money.format(suggested), confidence);
    return [
      Container(
        margin: const EdgeInsets.fromLTRB(20, 0, 20, 14),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: SellerColors.primarySoft,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            PhosphorIcon(PhosphorIconsFill.checkCircle,
                size: 18, color: SellerColors.primaryStrong),
            const SizedBox(width: 9),
            Expanded(
              child: Text(
                l.snapDraftReady,
                style: sText(
                    size: 13,
                    weight: FontWeight.w600,
                    color: SellerColors.primaryStrong),
              ),
            ),
          ],
        ),
      ),
      _field(
        label: l.snapFieldTitle,
        child: _input(
          value: controller.title.value,
          maxLength: SnapToListController.titleMaxLength,
          error: controller.titleError.value,
          onChanged: (v) {
            controller.title.value = v;
            controller.titleError.value = null;
          },
        ),
      ),
      _field(
        label: l.snapFieldCategory,
        child: InkWell(
          onTap: () => _pickCategory(context),
          borderRadius: BorderRadius.circular(14),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 12),
            decoration: BoxDecoration(
              color: SellerColors.surface,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                  color: controller.categoryError.value != null
                      ? SellerColors.danger
                      : SellerColors.border),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    controller.category.value.isEmpty
                        ? l.snapChooseCategory
                        : controller.category.value,
                    style: sText(
                      size: 14,
                      weight: FontWeight.w600,
                      color: controller.category.value.isEmpty
                          ? SellerColors.muted
                          : SellerColors.ink,
                    ),
                  ),
                ),
                PhosphorIcon(PhosphorIconsRegular.caretDown,
                    size: 16, color: SellerColors.muted),
              ],
            ),
          ),
        ),
        error: controller.categoryError.value,
      ),
      _field(
        label: l.snapFieldStock,
        child: SizedBox(
          width: 180,
          child: _input(
            value: controller.stock.value,
            hint: l.snapStockHint,
            keyboardType: TextInputType.number,
            error: controller.stockError.value,
            onChanged: (v) {
              controller.stock.value = v;
              controller.stockError.value = null;
            },
          ),
        ),
      ),
      _field(
        label: l.snapFieldSuggestedPrice,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 160,
              child: _input(
                value: controller.price.value,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                prefix: Money.inputPrefix,
                suffix: Money.inputSuffix,
                error: controller.priceError.value,
                onChanged: (v) {
                  controller.price.value = v;
                  controller.priceError.value = null;
                },
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(
                  benchmark,
                  style: sText(
                      size: 12,
                      weight: FontWeight.w500,
                      color: SellerColors.muted),
                ),
              ),
            ),
          ],
        ),
      ),
      _field(
        label: l.snapFieldDescription,
        child: _input(
          value: controller.description.value,
          onChanged: (v) => controller.description.value = v,
          maxLines: 4,
          maxLength: SnapToListController.descriptionMaxLength,
        ),
      ),
    ];
  }

  Widget _field({required String label, required Widget child, String? error}) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              PhosphorIcon(PhosphorIconsFill.sparkle,
                  size: 14, color: SellerColors.primary),
              const SizedBox(width: 6),
              Text(label,
                  style: sText(
                      size: 12,
                      weight: FontWeight.w700,
                      color: SellerColors.muted)),
            ],
          ),
          const SizedBox(height: 7),
          child,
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
      ),
    );
  }

  Future<void> _pickCategory(BuildContext context) async {
    if (controller.categories.isEmpty) {
      await controller.reloadCategories();
    }
    if (controller.categories.isEmpty) {
      controller.errorMessage.value = l10n.snapNoCategories;
      return;
    }
    if (!context.mounted) return;
    final picked = await showModalBottomSheet<CatalogCategory>(
      context: context,
      backgroundColor: SellerColors.surface,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (sheetContext) => SafeArea(
        child: ConstrainedBox(
          constraints: BoxConstraints(
              maxHeight: MediaQuery.sizeOf(sheetContext).height * 0.6),
          child: ListView(
            shrinkWrap: true,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
                child: Text(sheetContext.l10n.snapChooseCategory,
                    style: sText(size: 16, weight: FontWeight.w800)),
              ),
              for (final c in controller.categories)
                ListTile(
                  title: Text(c.name,
                      style: sText(size: 14, weight: FontWeight.w600)),
                  trailing: c.id == controller.categoryId.value
                      ? PhosphorIcon(PhosphorIconsFill.checkCircle,
                          size: 20, color: SellerColors.primary)
                      : null,
                  onTap: () => Navigator.of(sheetContext).pop(c),
                ),
            ],
          ),
        ),
      ),
    );
    if (picked != null) controller.selectCategory(picked);
  }

  Widget _input({
    required String value,
    required ValueChanged<String> onChanged,
    int maxLines = 1,
    String? hint,
    TextInputType? keyboardType,
    int? maxLength,
    String? prefix,
    String? suffix,
    String? error,
  }) {
    return TextFormField(
      initialValue: value,
      onChanged: onChanged,
      maxLines: maxLines,
      maxLength: maxLength,
      keyboardType: keyboardType,
      style: sText(size: 14, weight: FontWeight.w600),
      decoration: InputDecoration(
        hintText: hint,
        prefixText: prefix,
        suffixText: suffix,
        errorText: error,
        errorMaxLines: 2,
        counterText: '',
        filled: true,
        fillColor: SellerColors.surface,
        isDense: true,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 13, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: SellerColors.border),
        ),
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
      ),
    );
  }
}

/// The analyzing overlay's sparkle: a warm light sweeps across it and it
/// pulses softly, so the wait reads as work in progress. Still when the
/// system asks for reduced motion.
class _AiSparkle extends StatefulWidget {
  const _AiSparkle({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  State<_AiSparkle> createState() => _AiSparkleState();
}

class _AiSparkleState extends State<_AiSparkle>
    with SingleTickerProviderStateMixin {
  static const _highlight = Color(0xFFFFB37A);

  late final AnimationController _controller = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 1600));

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.of(context).disableAnimations) {
      _controller.stop();
    } else if (!_controller.isAnimating) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      child: PhosphorIcon(PhosphorIconsFill.sparkle,
          size: widget.size, color: widget.color),
      builder: (context, icon) {
        final t = _controller.value;
        final wave = math.sin(t * 2 * math.pi);
        // The light band travels from beyond the left edge to beyond the right.
        final x = -1.6 + 3.2 * t;
        return DecoratedBox(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color:
                    SellerColors.primary.withValues(alpha: 0.3 + 0.15 * wave),
                blurRadius: widget.size * 0.8,
              ),
            ],
          ),
          child: Transform.scale(
            scale: 1 + 0.07 * wave,
            child: ShaderMask(
              blendMode: BlendMode.srcIn,
              shaderCallback: (rect) => LinearGradient(
                begin: Alignment(x - 0.7, -0.5),
                end: Alignment(x + 0.7, 0.5),
                colors: [widget.color, _highlight, widget.color],
                stops: const [0.3, 0.5, 0.7],
              ).createShader(rect),
              child: icon,
            ),
          ),
        );
      },
    );
  }
}
