import 'package:flutter/material.dart';

import '../../Model/medicine.dart';
import '../../View Model/Util/app_colors.dart';

/// مكان صورة الدوا. دوانو بيستخدم أيقونة بدل صورة، فالتطبيق بيشتغل
/// من غير أي ملفات صور وبيبان مظبوط في الوضعين.
class MedicineImage extends StatelessWidget {
  const MedicineImage({
    super.key,
    required this.category,
    this.size = 52,
    this.available = true,
  });

  final MedicineCategory category;
  final double size;
  final bool available;

  static IconData iconFor(MedicineCategory category) {
    switch (category) {
      case MedicineCategory.medicines:
        return Icons.medication_outlined;
      case MedicineCategory.vitamins:
        return Icons.eco_outlined;
      case MedicineCategory.chronic:
        return Icons.favorite_border;
      case MedicineCategory.care:
        return Icons.spa_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppPalette colors = AppPalette.of(context);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: available ? colors.primarySoft : colors.dangerSoft,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Icon(
        iconFor(category),
        color: available ? colors.primary : colors.danger,
        size: size * 0.5,
      ),
    );
  }
}
