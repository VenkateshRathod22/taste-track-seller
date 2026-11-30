import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../i18n/l10n.dart';
import '../location/address_picker.dart';
import '../theme/seller_colors.dart';
import 'seller_ui.dart';

/// Search field + suggestion list for an [AddressPicker].
class AddressPickerField extends StatelessWidget {
  const AddressPickerField({super.key, required this.picker, this.hint});

  final AddressPicker picker;
  final String? hint;

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(color: SellerColors.border),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: picker.text,
          maxLength: 255,
          style: sText(size: 14, weight: FontWeight.w600),
          decoration: InputDecoration(
            counterText: '',
            hintText: hint,
            hintStyle: sText(
                size: 14, weight: FontWeight.w600, color: SellerColors.muted),
            prefixIcon: PhosphorIcon(PhosphorIconsFill.mapPin,
                size: 18, color: SellerColors.primary),
            suffixIcon: Obx(() {
              if (!picker.isSearching.value) return const SizedBox.shrink();
              return Padding(
                padding: const EdgeInsets.all(12),
                child: SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(
                      strokeWidth: 2, color: SellerColors.primary),
                ),
              );
            }),
            filled: true,
            fillColor: SellerColors.surface,
            isDense: true,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 13, vertical: 12),
            border: border,
            enabledBorder: border,
            focusedBorder: border.copyWith(
                borderSide:
                    BorderSide(color: SellerColors.primary, width: 1.5)),
          ),
        ),
        Obx(() {
          final items = picker.suggestions.toList();
          if (!picker.showSuggestions.value || items.isEmpty) {
            return const SizedBox.shrink();
          }
          return Container(
            margin: const EdgeInsets.only(top: 8),
            decoration: BoxDecoration(
              color: SellerColors.surface,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: SellerColors.border),
            ),
            child: Column(
              children: [
                for (var i = 0; i < items.length; i++) ...[
                  if (i > 0) Divider(height: 1, color: SellerColors.border),
                  InkWell(
                    onTap: () => picker.select(items[i]),
                    borderRadius: BorderRadius.circular(14),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 11),
                      child: Row(
                        children: [
                          PhosphorIcon(PhosphorIconsRegular.mapPin,
                              size: 16, color: SellerColors.muted),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  items[i].mainText,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: sText(
                                      size: 13.5, weight: FontWeight.w700),
                                ),
                                if (items[i].secondaryText?.isNotEmpty ?? false)
                                  Text(
                                    items[i].secondaryText!,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: sText(
                                        size: 12,
                                        weight: FontWeight.w500,
                                        color: SellerColors.muted),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
          );
        }),
        // Which delivery zone the picked pin is in.
        Obx(() {
          if (!picker.zoneChecked.value) return const SizedBox.shrink();
          final zone = picker.zone.value;
          final t = context.l10n;
          return Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Row(
              children: [
                PhosphorIcon(
                  zone != null
                      ? PhosphorIconsFill.checkCircle
                      : PhosphorIconsFill.warning,
                  size: 15,
                  color: zone != null
                      ? SellerColors.success
                      : SellerColors.warning,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    zone != null ? t.zoneInside(zone.name) : t.zoneOutside,
                    style: sText(
                        size: 12,
                        weight: FontWeight.w600,
                        color: zone != null
                            ? SellerColors.success
                            : SellerColors.warning),
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}
