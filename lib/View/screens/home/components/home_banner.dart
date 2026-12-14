import 'package:flutter/material.dart';

import '../../../../View Model/Util/app_colors.dart';
import '../../../../View Model/Util/app_strings.dart';
import '../../../widgets/app_logo.dart';

/// البانر الأخضر اللي في أول الرئيسية.
class HomeBanner extends StatelessWidget {
  const HomeBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final AppPalette colors = AppPalette.of(context);
    final AppStrings strings = AppStrings.of(context);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: <Color>[colors.primary, colors.secondary],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  strings.bannerTitle,
                  style: TextStyle(
                    fontSize: 13,
                    color: colors.onPrimary.withValues(alpha: 0.85),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  strings.bannerSubtitle,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: colors.onPrimary,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: <Widget>[
                    Icon(
                      Icons.inventory_2_outlined,
                      size: 14,
                      color: colors.onPrimary,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      strings.bannerNote,
                      style: TextStyle(fontSize: 11, color: colors.onPrimary),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const AppLogo(size: 56),
        ],
      ),
    );
  }
}
