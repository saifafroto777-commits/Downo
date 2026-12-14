import 'package:flutter/material.dart';

import '../../../../View Model/Util/app_colors.dart';
import '../../../widgets/bottle_illustration.dart';

/// صفحة واحدة من صفحات الترحيب: رسمة + عنوان + كلام.
class OnboardingSlide extends StatelessWidget {
  const OnboardingSlide({
    super.key,
    required this.title,
    required this.body,
  });

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final AppPalette colors = AppPalette.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          const BottleIllustration(size: 200),
          const SizedBox(height: 36),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              color: colors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            body,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              height: 1.6,
              color: colors.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}
