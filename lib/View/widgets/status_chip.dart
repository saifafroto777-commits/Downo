import 'package:flutter/material.dart';

import '../../View Model/Util/app_colors.dart';
import '../../View Model/Util/app_strings.dart';

/// الشريط الصغير "متوفر" / "غير متوفر".
class StatusChip extends StatelessWidget {
  const StatusChip({super.key, required this.available, this.compact = false});

  final bool available;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final AppPalette colors = AppPalette.of(context);
    final AppStrings strings = AppStrings.of(context);
    final Color color = available ? colors.success : colors.danger;
    final Color background = available ? colors.successSoft : colors.dangerSoft;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8 : 10,
        vertical: compact ? 3 : 5,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(
            available ? strings.available : strings.outOfStock,
            style: TextStyle(
              color: color,
              fontSize: compact ? 10 : 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
