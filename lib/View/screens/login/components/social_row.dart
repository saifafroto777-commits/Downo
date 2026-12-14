import 'package:flutter/material.dart';

import '../../../../View Model/Util/app_colors.dart';
import '../../../../View Model/Util/app_strings.dart';

/// زرارين جوجل وفيسبوك تحت الفورم.
class SocialRow extends StatelessWidget {
  const SocialRow({super.key, required this.onUnavailable});

  /// بيتنده لما المستخدم يدوس، لأنها محتاجة إعداد فايربيز.
  final VoidCallback onUnavailable;

  @override
  Widget build(BuildContext context) {
    final AppStrings strings = AppStrings.of(context);
    return Row(
      children: <Widget>[
        Expanded(
          child: _SocialButton(
            label: strings.continueWithGoogle,
            icon: Icons.g_mobiledata,
            onTap: onUnavailable,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _SocialButton(
            label: strings.continueWithFacebook,
            icon: Icons.facebook,
            onTap: onUnavailable,
          ),
        ),
      ],
    );
  }
}

class _SocialButton extends StatelessWidget {
  const _SocialButton({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppPalette colors = AppPalette.of(context);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: colors.border),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Icon(icon, size: 22, color: colors.textPrimary),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: colors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
