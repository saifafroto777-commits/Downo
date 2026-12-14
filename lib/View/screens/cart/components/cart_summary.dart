import 'package:flutter/material.dart';

import '../../../../View Model/Util/app_colors.dart';
import '../../../../View Model/Util/app_strings.dart';
import '../../../../View Model/Util/formatters.dart';
import '../../../widgets/primary_button.dart';

/// شريط الإجمالي وزرار الشراء اللي تحت في السلة.
class CartSummary extends StatelessWidget {
  const CartSummary({
    super.key,
    required this.total,
    required this.count,
    required this.onCheckout,
  });

  final double total;
  final int count;
  final VoidCallback onCheckout;

  @override
  Widget build(BuildContext context) {
    final AppPalette colors = AppPalette.of(context);
    final AppStrings strings = AppStrings.of(context);

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border(top: BorderSide(color: colors.border)),
      ),
      child: Column(
        children: <Widget>[
          Row(
            children: <Widget>[
              Text(
                strings.itemCount(count),
                style: TextStyle(fontSize: 12, color: colors.textMuted),
              ),
              const Spacer(),
              Text(
                strings.total,
                style: TextStyle(fontSize: 13, color: colors.textMuted),
              ),
              const SizedBox(width: 8),
              Text(
                formatPrice(total, strings),
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: colors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          PrimaryButton(label: strings.checkout, onPressed: onCheckout),
        ],
      ),
    );
  }
}
