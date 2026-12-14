import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../View Model/Cubit/auth_cubit.dart';
import '../../../View Model/Cubit/settings_cubit.dart';
import '../../../View Model/Util/app_colors.dart';
import '../../../View Model/Util/app_strings.dart';
import '../login/login_screen.dart';
import 'components/language_sheet.dart';
import 'components/profile_card.dart';
import 'components/settings_group.dart';
import 'components/settings_tile.dart';

/// الحساب والإعدادات: اللغة، الوضع الليلي، والخروج.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  void _showInfo(BuildContext context, String title, String body) {
    final AppStrings strings = AppStrings.of(context);
    showDialog<void>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: Text(title),
          content: Text(body),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(strings.ok),
            ),
          ],
        );
      },
    );
  }

  Future<void> _confirmLogout(BuildContext context) async {
    final AppStrings strings = AppStrings.of(context);
    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: Text(strings.logout),
          content: Text(strings.logoutConfirm),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(strings.cancel),
            ),
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(strings.logout),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !context.mounted) {
      return;
    }

    await context.read<AuthCubit>().signOut();
    if (!context.mounted) {
      return;
    }
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(
        builder: (BuildContext context) => const LoginScreen(),
      ),
      (Route<dynamic> route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppStrings strings = AppStrings.of(context);
    final AppPalette colors = AppPalette.of(context);
    final AuthState auth = context.watch<AuthCubit>().state;
    final SettingsState settings = context.watch<SettingsCubit>().state;

    return Scaffold(
      appBar: AppBar(title: Text(strings.account)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: <Widget>[
            ProfileCard(user: auth.user, isArabic: settings.isArabic),
            const SizedBox(height: 18),
            SettingsGroup(
              children: <Widget>[
                SettingsTile(
                  icon: Icons.language,
                  title: strings.language,
                  trailing: Text(
                    settings.isArabic ? strings.arabic : strings.english,
                    style: TextStyle(fontSize: 12, color: colors.textMuted),
                  ),
                  onTap: () {
                    showModalBottomSheet<void>(
                      context: context,
                      builder: (BuildContext sheetContext) {
                        return LanguageSheet(
                          currentCode: settings.locale.languageCode,
                          onSelect: (String code) {
                            context.read<SettingsCubit>().changeLanguage(code);
                            Navigator.of(sheetContext).pop();
                          },
                        );
                      },
                    );
                  },
                ),
                SettingsTile(
                  icon: Icons.dark_mode_outlined,
                  title: strings.darkMode,
                  trailing: Switch(
                    value: settings.isDark,
                    onChanged: (bool value) {
                      context.read<SettingsCubit>().toggleDark(value);
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            SettingsGroup(
              children: <Widget>[
                SettingsTile(
                  icon: Icons.help_outline,
                  title: strings.helpSupport,
                  onTap: () =>
                      _showInfo(context, strings.helpSupport, strings.supportBody),
                ),
                SettingsTile(
                  icon: Icons.info_outline,
                  title: strings.aboutApp,
                  onTap: () =>
                      _showInfo(context, strings.aboutApp, strings.aboutBody),
                ),
                SettingsTile(
                  icon: Icons.logout,
                  title: strings.logout,
                  danger: true,
                  onTap: () => _confirmLogout(context),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
