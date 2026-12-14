import 'package:flutter/material.dart';

import '../../../../View Model/Util/app_colors.dart';

/// سطر إعداد واحد: أيقونة + عنوان + حاجة على اليمين.
class SettingsTile extends StatelessWidget {
  const SettingsTile({
    super.key,
    required this.icon,
    required this.title,
    this.trailing,
    this.onTap,
    this.danger = false,
  });

  final IconData icon;
  final String title;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool danger;

  @override
  Widget build(BuildContext context) {
    final AppPalette colors = AppPalette.of(context);
    final Color color = danger ? colors.danger : colors.textPrimary;

    return ListTile(
      onTap: onTap,
      leading: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: danger ? colors.dangerSoft : colors.primarySoft,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(
          icon,
          size: 18,
          color: danger ? colors.danger : colors.primary,
        ),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
      trailing: trailing ??
          Icon(Icons.chevron_right, size: 18, color: colors.textMuted),
    );
  }
}
