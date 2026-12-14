import 'package:flutter/material.dart';

import '../../../../Model/medicine.dart';
import '../../../../View Model/Util/app_colors.dart';
import '../../../../View Model/Util/app_strings.dart';

/// كارت "عن الدواء".
class DetailsDescription extends StatelessWidget {
  const DetailsDescription({super.key, required this.medicine});

  final Medicine medicine;

  @override
  Widget build(BuildContext context) {
    final AppPalette colors = AppPalette.of(context);
    final AppStrings strings = AppStrings.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: colors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            strings.aboutMedicine,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: colors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            medicine.description(strings.isArabic),
            style: TextStyle(
              fontSize: 13,
              height: 1.6,
              color: colors.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}
