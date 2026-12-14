import 'package:flutter/material.dart';

import '../../../../Model/medicine.dart';
import '../../../../View Model/Util/app_colors.dart';

/// دايرة قسم واحدة في صف الأقسام.
class CategoryButton extends StatelessWidget {
  const CategoryButton({
    super.key,
    required this.category,
    required this.label,
    required this.onTap,
  });

  final MedicineCategory category;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppPalette colors = AppPalette.of(context);

    IconData icon;
    switch (category) {
      case MedicineCategory.medicines:
        icon = Icons.medication_outlined;
        break;
      case MedicineCategory.vitamins:
        icon = Icons.eco_outlined;
        break;
      case MedicineCategory.chronic:
        icon = Icons.favorite_border;
        break;
      case MedicineCategory.care:
        icon = Icons.spa_outlined;
        break;
    }

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: SizedBox(
        width: 78,
        child: Column(
          children: <Widget>[
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: colors.surface,
                shape: BoxShape.circle,
                border: Border.all(color: colors.border),
              ),
              child: Icon(icon, color: colors.primary, size: 26),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 2,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: colors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
