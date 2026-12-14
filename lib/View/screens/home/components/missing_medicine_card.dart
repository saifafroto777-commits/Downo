import 'package:flutter/material.dart';

import '../../../../Model/medicine.dart';
import '../../../../View Model/Util/app_colors.dart';
import '../../../../View Model/Util/app_strings.dart';
import '../../../widgets/medicine_image.dart';
import '../../../widgets/status_chip.dart';

/// كارت الدوا الناقص في القايمة الأفقية.
class MissingMedicineCard extends StatelessWidget {
  const MissingMedicineCard({
    super.key,
    required this.medicine,
    required this.onTap,
  });

  final Medicine medicine;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppPalette colors = AppPalette.of(context);
    final AppStrings strings = AppStrings.of(context);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: 150,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: colors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Center(
              child: MedicineImage(
                category: medicine.category,
                size: 64,
                available: false,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              medicine.name(strings.isArabic),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: colors.textPrimary,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              medicine.strength,
              style: TextStyle(fontSize: 11, color: colors.textMuted),
            ),
            const SizedBox(height: 8),
            const StatusChip(available: false, compact: true),
          ],
        ),
      ),
    );
  }
}
