import 'package:flutter/material.dart';

import '../../../../Model/cart_line.dart';
import '../../../../View Model/Util/app_colors.dart';
import '../../../../View Model/Util/app_strings.dart';
import '../../../../View Model/Util/formatters.dart';
import '../../../widgets/medicine_image.dart';
import '../../../widgets/quantity_stepper.dart';

/// سطر دوا واحد في السلة.
class CartLineTile extends StatelessWidget {
  const CartLineTile({
    super.key,
    required this.line,
    required this.onIncrease,
    required this.onDecrease,
    required this.onRemove,
  });

  final CartLine line;
  final VoidCallback onIncrease;
  final VoidCallback onDecrease;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final AppPalette colors = AppPalette.of(context);
    final AppStrings strings = AppStrings.of(context);

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.border),
      ),
      child: Row(
        children: <Widget>[
          MedicineImage(category: line.medicine.category, size: 50),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  line.medicine.name(strings.isArabic),
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: colors.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  formatPrice(line.medicine.price, strings),
                  style: TextStyle(fontSize: 12, color: colors.textMuted),
                ),
                const SizedBox(height: 8),
                QuantityStepper(
                  quantity: line.quantity,
                  onIncrease: onIncrease,
                  onDecrease: onDecrease,
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: <Widget>[
              IconButton(
                onPressed: onRemove,
                tooltip: strings.remove,
                icon: Icon(Icons.delete_outline, size: 20, color: colors.danger),
              ),
              Text(
                formatPrice(line.lineTotal, strings),
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: colors.textPrimary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
