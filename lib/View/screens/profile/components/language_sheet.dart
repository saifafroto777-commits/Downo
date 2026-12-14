import 'package:flutter/material.dart';

import '../../../../View Model/Util/app_colors.dart';
import '../../../../View Model/Util/app_strings.dart';

/// الشيت اللي بيختار منه المستخدم العربي أو الإنجليزي.
class LanguageSheet extends StatelessWidget {
  const LanguageSheet({
    super.key,
    required this.currentCode,
    required this.onSelect,
  });

  final String currentCode;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    final AppPalette colors = AppPalette.of(context);
    final AppStrings strings = AppStrings.of(context);

    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              strings.language,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.language),
            title: Text(strings.arabic),
            trailing: currentCode == 'ar'
                ? Icon(Icons.check, color: colors.primary, size: 20)
                : null,
            onTap: () => onSelect('ar'),
          ),
          ListTile(
            leading: const Icon(Icons.language),
            title: Text(strings.english),
            trailing: currentCode == 'en'
                ? Icon(Icons.check, color: colors.primary, size: 20)
                : null,
            onTap: () => onSelect('en'),
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}
