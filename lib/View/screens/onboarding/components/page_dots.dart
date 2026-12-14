import 'package:flutter/material.dart';

import '../../../../View Model/Util/app_colors.dart';

/// النقط اللي تحت بتوريك إنت في صفحة كام.
class PageDots extends StatelessWidget {
  const PageDots({super.key, required this.count, required this.current});

  final int count;
  final int current;

  @override
  Widget build(BuildContext context) {
    final AppPalette colors = AppPalette.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        for (int i = 0; i < count; i++)
          Container(
            width: current == i ? 22 : 8,
            height: 8,
            margin: const EdgeInsets.symmetric(horizontal: 3),
            decoration: BoxDecoration(
              color: current == i ? colors.primary : colors.border,
              borderRadius: BorderRadius.circular(8),
            ),
          ),
      ],
    );
  }
}
