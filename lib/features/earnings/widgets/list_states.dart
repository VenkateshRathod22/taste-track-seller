import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/widgets/load_error.dart';
import '../../../core/theme/seller_colors.dart';
import '../../../core/widgets/seller_ui.dart';

/// Status bar icons that stay readable on the page background in both themes.
SystemUiOverlayStyle sellerOverlayStyle() => SellerColors.overlay;

/// Centered icon + title + body card for an empty list. A load that failed
/// uses LoadErrorPage instead.
class ListMessageCard extends StatelessWidget {
  const ListMessageCard({
    super.key,
    required this.icon,
    required this.title,
    this.body,
  });

  final IconData icon;
  final String title;
  final String? body;

  @override
  Widget build(BuildContext context) {
    final fg = SellerColors.primary;
    final bg = SellerColors.primarySoft;
    return SellerCard(
      margin: const EdgeInsets.fromLTRB(20, 8, 20, 12),
      padding: const EdgeInsets.fromLTRB(16, 22, 16, 20),
      child: Column(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Center(child: PhosphorIcon(icon, size: 24, color: fg)),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            textAlign: TextAlign.center,
            style: sText(size: 15, weight: FontWeight.w800),
          ),
          if (body != null && body!.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              body!,
              textAlign: TextAlign.center,
              style: sText(
                size: 12.5,
                weight: FontWeight.w500,
                color: SellerColors.muted,
                height: 1.4,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Footer for an infinite list: spinner while loading, the inline load error
/// with Retry when a page failed, nothing otherwise.
class LoadMoreFooter extends StatelessWidget {
  const LoadMoreFooter({
    super.key,
    required this.isLoading,
    required this.error,
    required this.onRetry,
  });

  final bool isLoading;
  final String error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 16),
        child: Center(
          child: SizedBox(
            width: 22,
            height: 22,
            child: CircularProgressIndicator(strokeWidth: 2.4),
          ),
        ),
      );
    }
    if (error.isEmpty) return const SizedBox.shrink();
    return LoadErrorInline(
      title: context.l10n.loadErrorMore,
      margin: const EdgeInsets.fromLTRB(20, 8, 20, 12),
      onRetry: onRetry,
    );
  }
}

/// True when [n] is a scroll update close enough to the end to fetch the next
/// page.
bool nearListEnd(ScrollNotification n, {double threshold = 320}) =>
    n.metrics.axis == Axis.vertical &&
    n.metrics.maxScrollExtent > 0 &&
    n.metrics.extentAfter < threshold;
