import 'package:flutter/material.dart';

import '../../View Model/Util/app_colors.dart';

/// رسمة زجاجة الدوا اللي في شاشة الترحيب: دوايرة فاتحة، زجاجة،
/// وكبسولات حواليها.
class BottleIllustration extends StatelessWidget {
  const BottleIllustration({super.key, this.size = 180});

  final double size;

  @override
  Widget build(BuildContext context) {
    final AppPalette colors = AppPalette.of(context);
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: <Widget>[
          Container(
            width: size * 0.9,
            height: size * 0.9,
            decoration: BoxDecoration(
              color: colors.primarySoft,
              shape: BoxShape.circle,
            ),
          ),
          Icon(
            Icons.medication_liquid,
            size: size * 0.45,
            color: colors.primary,
          ),
          Positioned(
            bottom: size * 0.16,
            left: size * 0.12,
            child: _Capsule(
              width: size * 0.16,
              height: size * 0.08,
              color: colors.secondary,
            ),
          ),
          Positioned(
            bottom: size * 0.26,
            right: size * 0.1,
            child: _Capsule(
              width: size * 0.2,
              height: size * 0.1,
              color: colors.primary,
            ),
          ),
        ],
      ),
    );
  }
}

class _Capsule extends StatelessWidget {
  const _Capsule({required this.width, required this.height, required this.color});

  final double width;
  final double height;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(height),
      ),
    );
  }
}
