import 'package:flutter/material.dart';

import '../../Model/medicine.dart';
import '../../View Model/Util/app_colors.dart';
import '../../View Model/Util/app_strings.dart';
import '../../View Model/Util/formatters.dart';
import 'medicine_image.dart';
import 'status_chip.dart';

/// سطر الدوا في نتايج البحث.
class MedicineTile extends StatelessWidget {
  const MedicineTile({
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
    final bool isArabic = strings.isArabic;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: colors.border),
        ),
        child: Row(
          children: <Widget>[
            MedicineImage(
              category: medicine.category,
              available: medicine.isAvailable,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    medicine.name(isArabic),
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: colors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    medicine.strength,
                    style: TextStyle(fontSize: 12, color: colors.textMuted),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: <Widget>[
                      StatusChip(available: medicine.isAvailable, compact: true),
                      const SizedBox(width: 8),
                      Text(
                        formatPrice(medicine.price, strings),
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: colors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: colors.textMuted,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}
