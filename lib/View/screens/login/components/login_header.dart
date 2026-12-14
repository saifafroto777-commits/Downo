import 'package:flutter/material.dart';

import '../../../../View Model/Util/app_colors.dart';
import '../../../widgets/app_logo.dart';

/// اللوجو والعنوان فوق فورم تسجيل الدخول.
class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key, required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final AppPalette colors = AppPalette.of(context);
    return Column(
      children: <Widget>[
        const AppLogo(size: 96),
        const SizedBox(height: 12),
        Text(
          title,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w800,
            color: colors.textPrimary,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          subtitle,
          style: TextStyle(fontSize: 13, color: colors.textMuted),
        ),
      ],
    );
  }
}
