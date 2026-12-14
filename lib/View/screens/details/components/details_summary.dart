import 'package:flutter/material.dart';

import '../../../../Model/medicine.dart';
import '../../../../View Model/Util/app_colors.dart';
import '../../../../View Model/Util/app_strings.dart';
import '../../../../View Model/Util/formatters.dart';
import '../../../widgets/status_chip.dart';

/// الاسم والتركيز والسعر وحالة التوفر.
class DetailsSummary extends StatelessWidget {
  const DetailsSummary({super.key, required this.medicine});

  final Medicine medicine;

  @override
  Widget build(BuildContext context) {
    final AppPalette colors = AppPalette.of(context);
    final AppStrings strings = AppStrings.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          medicine.name(strings.isArabic),
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: colors.textPrimary,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          medicine.strength,
          style: TextStyle(fontSize: 13, color: colors.textMuted),
        ),
        const SizedBox(height: 12),
        Row(
          children: <Widget>[
            StatusChip(available: medicine.isAvailable),
            const Spacer(),
            Text(
              formatPrice(medicine.price, strings),
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: colors.primary,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
