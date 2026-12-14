import 'package:flutter/material.dart';

import '../../../../View Model/Util/app_colors.dart';
import '../../../../View Model/Util/app_strings.dart';
import '../../../widgets/app_logo.dart';

/// اللوجو + اسم التطبيق + الجملة اللي تحته، في نص شاشة البداية.
class SplashBrand extends StatelessWidget {
  const SplashBrand({super.key, required this.onDark});

  /// true لما تكون الخلفية غامقة، عشان النص يبقى أبيض.
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final AppPalette colors = AppPalette.of(context);
    final AppStrings strings = AppStrings.of(context);
    final Color textColor = onDark ? Colors.white : colors.textPrimary;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        const AppLogo(size: 150),
        const SizedBox(height: 18),
        Text(
          'Dwano',
          style: TextStyle(
            fontSize: 44,
            fontWeight: FontWeight.w800,
            letterSpacing: -1,
            color: textColor,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          strings.tagline,
          style: TextStyle(
            fontSize: 14,
            color: onDark ? Colors.white70 : colors.textMuted,
          ),
        ),
      ],
    );
  }
}
