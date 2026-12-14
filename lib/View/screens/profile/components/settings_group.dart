import 'package:flutter/material.dart';

import '../../../../View Model/Util/app_colors.dart';

/// صندوق بيجمع كام سطر إعدادات مع خط فاصل بينهم.
class SettingsGroup extends StatelessWidget {
  const SettingsGroup({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final AppPalette colors = AppPalette.of(context);
    final List<Widget> rows = <Widget>[];

    for (int i = 0; i < children.length; i++) {
      rows.add(children[i]);
      if (i != children.length - 1) {
        rows.add(Divider(height: 1, color: colors.border, indent: 60));
      }
    }

    // الـ Material هي اللي بترسم الخلفية، عشان تأثير الدوس على السطر يبان.
    return Material(
      color: colors.surface,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: colors.border),
        ),
        child: Column(children: rows),
      ),
    );
  }
}
