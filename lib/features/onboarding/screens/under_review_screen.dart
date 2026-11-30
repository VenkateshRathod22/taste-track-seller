import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/theme/seller_colors.dart';
import '../controllers/under_review_controller.dart';
import '../widgets/onboarding_widgets.dart';

/// Waiting for the team's decision. Animated so the wait reads as work in
/// progress: the hero badge ripples and breathes, the finished steps tick in,
/// the current one pulses, and approval plays a short hand-off before the
/// controller moves on. Everything holds still under reduced motion.
class UnderReviewScreen extends GetView<UnderReviewController> {
  const UnderReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SellerColors.overlay,
      child: Scaffold(
        backgroundColor: SellerColors.page,
        body: SafeArea(child: _UnderReviewBody(controller: controller)),
      ),
    );
  }
}

class _UnderReviewBody extends StatefulWidget {
  const _UnderReviewBody({required this.controller});

  final UnderReviewController controller;

  @override
  State<_UnderReviewBody> createState() => _UnderReviewBodyState();
}

class _UnderReviewBodyState extends State<_UnderReviewBody>
    with TickerProviderStateMixin {
  /// One-off entrance: hero, rows and buttons rise in; done steps tick.
  late final AnimationController _enter = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 1500));

  /// The approval hand-off, a little shorter than the controller's delay.
  late final AnimationController _approve = AnimationController(
      vsync: this,
      duration: UnderReviewController.approvedHandOff -
          const Duration(milliseconds: 200));

  /// Seconds of looping motion; runs faster while a manual check is going.
  final _clock = ValueNotifier<double>(0);
  late final Ticker _ticker = createTicker(_onTick);
  Duration _lastTick = Duration.zero;

  Worker? _approvedWorker;
  bool _reduceMotion = false;

  UnderReviewController get _c => widget.controller;

  @override
  void initState() {
    super.initState();
    _approvedWorker = ever<bool>(_c.approved, (approved) {
      if (!approved) return;
      HapticFeedback.mediumImpact();
      if (_reduceMotion) {
        _approve.value = 1;
      } else {
        _approve.forward(from: 0);
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _reduceMotion = MediaQuery.of(context).disableAnimations;
    if (_reduceMotion) {
      _ticker.stop();
      _enter.value = 1;
      if (_c.approved.value) _approve.value = 1;
    } else {
      if (!_ticker.isActive) _ticker.start();
      if (_enter.isDismissed) _enter.forward();
    }
  }

  void _onTick(Duration elapsed) {
    final dt = (elapsed - _lastTick).inMicroseconds / 1e6;
    _lastTick = elapsed;
    final speed = _c.isRefreshing.value ? 1.6 : 1.0;
    _clock.value += dt * speed;
  }

  @override
  void dispose() {
    _approvedWorker?.dispose();
    _ticker.dispose();
    _enter.dispose();
    _approve.dispose();
    _clock.dispose();
    super.dispose();
  }

  /// [controller]'s value through [start]–[end], curved.
  double _seg(AnimationController controller, double start, double end,
          [Curve curve = Curves.easeOut]) =>
      Interval(start, end, curve: curve).transform(controller.value);

  Widget _rise(double start, Widget child) {
    return AnimatedBuilder(
      animation: _enter,
      child: child,
      builder: (context, child) {
        final v =
            _seg(_enter, start, math.min(start + 0.28, 1), Curves.easeOutCubic);
        return Opacity(
          opacity: v,
          child: Transform.translate(
              offset: Offset(0, 14 * (1 - v)), child: child),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final rtl = context.isRtl;
    return ListView(
      children: [
        _rise(0, _hero(context)),
        _rise(
          0.08,
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 6, 22, 8),
            child: Text(
              l10n.onbProgress,
              style: sellerText(
                size: 12,
                weight: FontWeight.w700,
                color: SellerColors.muted,
                letterSpacing: rtl ? 0 : 0.04 * 12,
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 18),
          child: AnimatedBuilder(
            animation: Listenable.merge([_enter, _approve]),
            builder: (context, _) => _steps(context),
          ),
        ),
        _rise(
          0.36,
          Container(
            margin: const EdgeInsets.fromLTRB(20, 0, 20, 14),
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
            decoration: BoxDecoration(
              color: SellerColors.field,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                PhosphorIcon(
                  PhosphorIconsFill.lightbulb,
                  size: 18,
                  color: SellerColors.primary,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    l10n.onbReviewAutoRefresh,
                    style: sellerText(
                      size: 12.5,
                      height: 1.45,
                      weight: FontWeight.w600,
                      color: SellerColors.ink,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Obx(() => SellerErrorText(_c.errorMessage.value)),
        // Gone once approved: the hand-off moves on by itself.
        Obx(
          () => IgnorePointer(
            ignoring: _c.approved.value,
            child: AnimatedOpacity(
              opacity: _c.approved.value ? 0 : 1,
              duration: const Duration(milliseconds: 250),
              child: _rise(0.42, _actions(context)),
            ),
          ),
        ),
      ],
    );
  }

  Widget _actions(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
          child: Obx(
            () => SellerPrimaryButton(
              label: _c.isRefreshing.value
                  ? l10n.onbChecking
                  : l10n.onbRefreshStatus,
              icon: PhosphorIconsBold.arrowClockwise,
              loading: _c.isRefreshing.value,
              onPressed: _c.refreshStatus,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
          child: SellerPrimaryButton(
            label: l10n.onbViewDocuments,
            ghost: true,
            icon: PhosphorIconsBold.identificationCard,
            onPressed: _c.viewDocuments,
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
          child: SellerPrimaryButton(
            label: l10n.profSignOut,
            ghost: true,
            icon: PhosphorIconsBold.signOut,
            onPressed: _c.signOut,
          ),
        ),
        // App Store 5.1.1(v): deletable without being approved.
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
          child: Center(
            child: TextButton(
              key: const ValueKey('under-review-delete-account'),
              onPressed: () => Get.toNamed(AppRoutes.accountDeletion),
              child: Text(l10n.profDeleteAccount,
                  style: sellerText(
                      size: 13.5,
                      weight: FontWeight.w700,
                      color: SellerColors.danger)),
            ),
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------- hero

  Widget _hero(BuildContext context) {
    final l10n = context.l10n;
    final rtl = context.isRtl;
    return AnimatedBuilder(
      animation: _approve,
      builder: (context, _) {
        final turn = _seg(_approve, 0.12, 0.3);
        final approved = _approve.value > 0.2;
        final background =
            Color.lerp(SellerColors.primary, SellerColors.success, turn)!;
        return Container(
          margin: const EdgeInsets.fromLTRB(20, 20, 20, 18),
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: background,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Stack(
            children: [
              PositionedDirectional(
                top: -130,
                end: -90,
                child: Container(
                  width: 260,
                  height: 260,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: SellerColors.onPrimary.withValues(alpha: 0.06),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 22),
                child: Column(
                  children: [
                    _HeroBadge(clock: _clock, approve: _approve),
                    const SizedBox(height: 12),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      child: Column(
                        key: ValueKey(approved),
                        children: [
                          Text(
                            approved
                                ? l10n.onbApprovedTitle
                                : l10n.onbReviewTitle,
                            textAlign: TextAlign.center,
                            style: sellerText(
                              size: 22,
                              weight: FontWeight.w800,
                              color: SellerColors.onPrimary,
                              letterSpacing: rtl ? 0 : -0.02 * 22,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            approved
                                ? l10n.onbApprovedBody
                                : l10n.onbReviewBody,
                            textAlign: TextAlign.center,
                            style: sellerText(
                              size: 13.5,
                              height: 1.45,
                              weight: FontWeight.w500,
                              color: SellerColors.onPrimary
                                  .withValues(alpha: 0.92),
                            ),
                          ),
                          const SizedBox(height: 14),
                          if (approved) _handOffBar() else _etaPill(context),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _etaPill(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: SellerColors.onPrimary.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          PhosphorIcon(
            PhosphorIconsRegular.clock,
            size: 14,
            color: SellerColors.onPrimary,
          ),
          const SizedBox(width: 6),
          Text(
            context.l10n.onbReviewEta,
            style: sellerText(
              size: 12,
              weight: FontWeight.w700,
              color: SellerColors.onPrimary,
            ),
          ),
        ],
      ),
    );
  }

  /// Fills while the hand-off plays, then the controller moves on.
  Widget _handOffBar() {
    return Container(
      width: 160,
      height: 4,
      alignment: AlignmentDirectional.centerStart,
      decoration: BoxDecoration(
        color: SellerColors.onPrimary.withValues(alpha: 0.28),
        borderRadius: BorderRadius.circular(4),
      ),
      child: FractionallySizedBox(
        widthFactor: _seg(_approve, 0.35, 1, Curves.linear),
        child: Container(
          decoration: BoxDecoration(
            color: SellerColors.onPrimary,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ),
    );
  }

  // --------------------------------------------------------------- steps

  Widget _steps(BuildContext context) {
    final l10n = context.l10n;
    // Entrance: step 1 ticks, its line fills, then step 2.
    final pop1 = _seg(_enter, 0.16, 0.36, Curves.easeOutBack);
    final line1 = _seg(_enter, 0.36, 0.48);
    final pop2 = _seg(_enter, 0.46, 0.64, Curves.easeOutBack);
    final line2 = _seg(_enter, 0.64, 0.76);
    // Approval: the review step ticks, its line fills, the store goes live.
    final passed = _approve.value > 0.3;
    final pop3 = _seg(_approve, 0.3, 0.42, Curves.easeOutBack);
    final line3 = _seg(_approve, 0.4, 0.5);
    final live = _seg(_approve, 0.5, 0.6);

    Widget row(double start, Widget child) {
      final v =
          _seg(_enter, start, math.min(start + 0.28, 1), Curves.easeOutCubic);
      return Opacity(
        opacity: v,
        child:
            Transform.translate(offset: Offset(0, 14 * (1 - v)), child: child),
      );
    }

    return Column(
      children: [
        row(
          0.1,
          _Step(
            node: _DoneNode(scale: pop1),
            line: _SolidLine(fill: line1),
            title: l10n.onbStepDetailsSubmitted,
            subtitle: l10n.onbStepDetailsSubmittedSub,
          ),
        ),
        row(
          0.16,
          _Step(
            node: _DoneNode(scale: pop2),
            line: _SolidLine(fill: line2),
            title: l10n.onbStepDocsReceived,
            subtitle: l10n.onbStepDocsReceivedSub,
          ),
        ),
        row(
          0.22,
          passed
              ? _Step(
                  node: _DoneNode(scale: pop3),
                  line: _SolidLine(fill: line3),
                  title: l10n.onbStepReviewPassed,
                  subtitle: l10n.onbStepReviewPassedSub,
                )
              : _Step(
                  node: _NowNode(clock: _clock),
                  line: _PendingLine(clock: _clock),
                  title: l10n.onbStepUnderReview,
                  titleColor: SellerColors.primaryStrong,
                  badge: _Chip(
                    label: l10n.onbStepNow,
                    color: SellerColors.primaryStrong,
                    background: SellerColors.primarySoft,
                  ),
                  subtitle: l10n.onbStepUnderReviewSub,
                  subtitleTrailing: _Ellipsis(clock: _clock),
                ),
        ),
        row(
          0.28,
          _Step(
            node: _LiveNode(progress: live),
            title: l10n.onbStepActivated,
            titleColor: live > 0.5 ? SellerColors.successInk : null,
            badge: live > 0.5
                ? _Chip(
                    label: l10n.onbStepReady,
                    color: SellerColors.successInk,
                    background: SellerColors.successSoft,
                  )
                : null,
            subtitle: l10n.onbStepActivatedSub,
          ),
        ),
      ],
    );
  }
}

// ------------------------------------------------------------ hero badge

/// The shield in a still dashed ring with two ripples, breathing; on
/// approval the ring and shield give way to a white check badge with a
/// small burst.
class _HeroBadge extends StatelessWidget {
  const _HeroBadge({required this.clock, required this.approve});

  final ValueListenable<double> clock;
  final AnimationController approve;

  static const _size = 124.0;

  double _seg(double start, double end, [Curve curve = Curves.easeOut]) =>
      Interval(start, end, curve: curve).transform(approve.value);

  @override
  Widget build(BuildContext context) {
    final white = SellerColors.onPrimary;
    return SizedBox(
      width: _size,
      height: _size,
      child: AnimatedBuilder(
        animation: Listenable.merge([clock, approve]),
        builder: (context, _) {
          final t = clock.value;
          final waiting = 1 - _seg(0.06, 0.16);
          final breathe = 1 + 0.06 * math.sin(t / 3 * 2 * math.pi);
          final badge = _seg(0.18, 0.34, Curves.easeOutBack);
          final burst = _seg(0.2, 0.5, Curves.easeOutCubic);
          final ring = _seg(0.2, 0.46);

          Widget ripple(double offset) {
            final p = (t / 2.4 + offset) % 1;
            return Transform.scale(
              scale: 0.62 + 0.7 * p,
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                      color: white.withValues(alpha: 0.55 * (1 - p) * waiting),
                      width: 1.5),
                ),
              ),
            );
          }

          return Stack(
            alignment: Alignment.center,
            children: [
              if (waiting > 0) ...[
                Positioned.fill(child: ripple(0)),
                Positioned.fill(child: ripple(0.5)),
                Opacity(
                  opacity: waiting,
                  child: CustomPaint(
                    size: const Size.square(100),
                    painter: _DashedCirclePainter(
                        color: white.withValues(alpha: 0.5)),
                  ),
                ),
                Opacity(
                  opacity: waiting,
                  child: Transform.scale(
                    scale: breathe,
                    child: Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: white.withValues(alpha: 0.2),
                      ),
                      child: Center(
                        child: PhosphorIcon(PhosphorIconsFill.shieldCheck,
                            size: 36, color: white),
                      ),
                    ),
                  ),
                ),
              ],
              if (ring > 0 && ring < 1)
                Transform.scale(
                  scale: 0.7 + 0.9 * ring,
                  child: Container(
                    width: 84,
                    height: 84,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                          color: white.withValues(alpha: 0.8 * (1 - ring)),
                          width: 2),
                    ),
                  ),
                ),
              if (burst > 0 && burst < 1)
                for (var i = 0; i < 8; i++)
                  Transform.translate(
                    offset: Offset.fromDirection(i * math.pi / 4, 62 * burst),
                    child: Opacity(
                      opacity: 1 - burst,
                      child: Container(
                        width: i.isEven ? 8 : 6,
                        height: i.isEven ? 8 : 6,
                        decoration: BoxDecoration(
                          color: i.isEven ? white : const Color(0xFFFDE68A),
                          shape:
                              i.isEven ? BoxShape.circle : BoxShape.rectangle,
                          borderRadius:
                              i.isEven ? null : BorderRadius.circular(2),
                        ),
                      ),
                    ),
                  ),
              if (badge > 0)
                Transform.scale(
                  scale: badge,
                  child: Container(
                    width: 74,
                    height: 74,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.18),
                          blurRadius: 18,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Center(
                      child: PhosphorIcon(PhosphorIconsBold.check,
                          size: 36, color: SellerColors.success),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _DashedCirclePainter extends CustomPainter {
  const _DashedCirclePainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    final radius = size.width / 2 - 1;
    final rect =
        Rect.fromCircle(center: size.center(Offset.zero), radius: radius);
    const dashes = 28;
    const sweep = 2 * math.pi / dashes;
    for (var i = 0; i < dashes; i++) {
      canvas.drawArc(rect, i * sweep, sweep * 0.55, false, paint);
    }
  }

  @override
  bool shouldRepaint(_DashedCirclePainter old) => old.color != color;
}

// ----------------------------------------------------------------- steps

class _Step extends StatelessWidget {
  const _Step({
    required this.node,
    required this.title,
    required this.subtitle,
    this.line,
    this.titleColor,
    this.badge,
    this.subtitleTrailing,
  });

  final Widget node;
  final Widget? line;
  final String title;
  final Color? titleColor;
  final Widget? badge;
  final String subtitle;
  final Widget? subtitleTrailing;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 28,
            child: Column(
              children: [
                node,
                if (line != null)
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: line,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 3, bottom: 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          title,
                          style: sellerText(
                            size: 14,
                            weight: FontWeight.w700,
                            color: titleColor ?? SellerColors.ink,
                          ),
                        ),
                      ),
                      if (badge != null) ...[
                        const SizedBox(width: 8),
                        badge!,
                      ],
                    ],
                  ),
                  const SizedBox(height: 2),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Flexible(
                        child: Text(
                          subtitle,
                          style: sellerText(
                            size: 12,
                            weight: FontWeight.w500,
                            color: SellerColors.muted,
                          ),
                        ),
                      ),
                      if (subtitleTrailing != null) subtitleTrailing!,
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DoneNode extends StatelessWidget {
  const _DoneNode({required this.scale});

  final double scale;

  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scale: scale,
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: SellerColors.success,
          shape: BoxShape.circle,
        ),
        child: Center(
          child: PhosphorIcon(PhosphorIconsBold.check,
              size: 15, color: SellerColors.onPrimary),
        ),
      ),
    );
  }
}

/// The current step: pulses outward, its magnifier breathing.
class _NowNode extends StatelessWidget {
  const _NowNode({required this.clock});

  final ValueListenable<double> clock;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<double>(
      valueListenable: clock,
      builder: (context, t, _) {
        final p = (t / 1.6) % 1;
        return Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: SellerColors.primary,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: SellerColors.primary.withValues(alpha: 0.45 * (1 - p)),
                spreadRadius: 10 * p,
              ),
            ],
          ),
          child: Center(
            child: Transform.scale(
              scale: 1 + 0.08 * math.sin(t / 1.6 * 2 * math.pi),
              child: PhosphorIcon(PhosphorIconsBold.magnifyingGlass,
                  size: 14, color: SellerColors.onPrimary),
            ),
          ),
        );
      },
    );
  }
}

/// The last step: grey until approval, then turns green.
class _LiveNode extends StatelessWidget {
  const _LiveNode({required this.progress});

  final double progress;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        color: Color.lerp(SellerColors.surface, SellerColors.success, progress),
        shape: BoxShape.circle,
        border: Border.all(
            color: Color.lerp(
                SellerColors.border, SellerColors.success, progress)!),
      ),
      child: Center(
        child: PhosphorIcon(
          progress > 0.5
              ? PhosphorIconsFill.storefront
              : PhosphorIconsRegular.storefront,
          size: 15,
          color:
              Color.lerp(SellerColors.muted, SellerColors.onPrimary, progress),
        ),
      ),
    );
  }
}

/// A connector that fills top-down in green over the border colour.
class _SolidLine extends StatelessWidget {
  const _SolidLine({required this.fill});

  final double fill;

  // Painted: a FractionallySizedBox at 0 reports an infinite intrinsic
  // height, which breaks the step's IntrinsicHeight.
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 2,
      child: CustomPaint(
        painter: _SolidLinePainter(
          fill: fill,
          track: SellerColors.border,
          color: SellerColors.success,
        ),
      ),
    );
  }
}

class _SolidLinePainter extends CustomPainter {
  const _SolidLinePainter({
    required this.fill,
    required this.track,
    required this.color,
  });

  final double fill;
  final Color track;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = track);
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height * fill),
        Paint()..color = color);
  }

  @override
  bool shouldRepaint(_SolidLinePainter old) =>
      old.fill != fill || old.track != track || old.color != color;
}

/// The connector after the current step: dashed, with a dot travelling down.
class _PendingLine extends StatelessWidget {
  const _PendingLine({required this.clock});

  final ValueListenable<double> clock;

  // Painted rather than laid out: it sits in the step's IntrinsicHeight,
  // which can't measure a LayoutBuilder.
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 6,
      child: CustomPaint(
        painter: _PendingLinePainter(
          clock: clock,
          dash: SellerColors.border,
          dot: SellerColors.primary,
        ),
      ),
    );
  }
}

class _PendingLinePainter extends CustomPainter {
  _PendingLinePainter({
    required this.clock,
    required this.dash,
    required this.dot,
  }) : super(repaint: clock);

  final ValueListenable<double> clock;
  final Color dash;
  final Color dot;

  @override
  void paint(Canvas canvas, Size size) {
    final x = size.width / 2;
    final line = Paint()
      ..color = dash
      ..strokeWidth = 2;
    for (var y = 0.0; y < size.height; y += 6) {
      canvas.drawLine(
          Offset(x, y), Offset(x, math.min(y + 3, size.height)), line);
    }
    final p = (clock.value / 1.8) % 1;
    final fade = p < 0.15 ? p / 0.15 : (p > 0.85 ? (1 - p) / 0.15 : 1.0);
    canvas.drawCircle(Offset(x, size.height * p), 3,
        Paint()..color = dot.withValues(alpha: fade));
  }

  @override
  bool shouldRepaint(_PendingLinePainter old) =>
      old.dash != dash || old.dot != dot || old.clock != clock;
}

/// "…" that fills in and resets, after the current step's subtitle.
class _Ellipsis extends StatelessWidget {
  const _Ellipsis({required this.clock});

  final ValueListenable<double> clock;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 14,
      child: ValueListenableBuilder<double>(
        valueListenable: clock,
        builder: (context, t, _) => Text(
          '.' * ((t / 0.4).floor() % 4),
          style: sellerText(
            size: 12,
            weight: FontWeight.w500,
            color: SellerColors.muted,
          ),
        ),
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({
    required this.label,
    required this.color,
    required this.background,
  });

  final String label;
  final Color color;
  final Color background;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label.toUpperCase(),
        style: sellerText(
          size: 10,
          weight: FontWeight.w800,
          color: color,
          letterSpacing: context.isRtl ? 0 : 0.4,
        ),
      ),
    );
  }
}
