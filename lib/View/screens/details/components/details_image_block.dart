import 'package:flutter/material.dart';

import '../../../../Model/medicine.dart';
import '../../../../View Model/Util/app_colors.dart';
import '../../../widgets/medicine_image.dart';

/// بلوك صورة الدوا في أعلى شاشة التفاصيل.
class DetailsImageBlock extends StatelessWidget {
  const DetailsImageBlock({super.key, required this.medicine});

  final Medicine medicine;

  @override
  Widget build(BuildContext context) {
    final AppPalette colors = AppPalette.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 22),
      decoration: BoxDecoration(
        color: medicine.isAvailable ? colors.primarySoft : colors.dangerSoft,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Center(
        child: MedicineImage(
          category: medicine.category,
          size: 96,
          available: medicine.isAvailable,
        ),
      ),
    );
  }
}
