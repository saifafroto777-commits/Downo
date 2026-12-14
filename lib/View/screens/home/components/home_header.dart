import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../View Model/Cubit/settings_cubit.dart';
import '../../../../View Model/Util/app_colors.dart';
import '../../../../View Model/Util/app_strings.dart';

/// هيدر الرئيسية: زرار القائمة، اسم التطبيق، والمدينة.
class HomeHeader extends StatelessWidget {
  const HomeHeader({
    super.key,
    required this.onMenu,
  });

  final VoidCallback onMenu;

  @override
  Widget build(BuildContext context) {
    final AppPalette colors = AppPalette.of(context);
    final AppStrings strings = AppStrings.of(context);

    return BlocBuilder<SettingsCubit, SettingsState>(
      builder: (BuildContext context, SettingsState settings) {
        return Row(
          children: <Widget>[
            IconButton(
              onPressed: onMenu,
              icon: const Icon(Icons.menu),
              tooltip: strings.menu,
            ),
            const SizedBox(width: 4),
            Text(
              strings.appName,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.3,
                color: colors.textPrimary,
              ),
            ),
            const Spacer(),
            InkWell(
              onTap: () => _chooseCity(context, settings),
              borderRadius: BorderRadius.circular(20),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: colors.surface,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: colors.border),
                ),
                child: Row(
                  children: <Widget>[
                    Icon(Icons.location_on_outlined, size: 16, color: colors.primary),
                    const SizedBox(width: 4),
                    Text(
                      strings.city(settings.cityKey),
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: colors.textPrimary,
                      ),
                    ),
                    Icon(Icons.keyboard_arrow_down, size: 16, color: colors.textMuted),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  void _chooseCity(BuildContext context, SettingsState settings) {
    final AppStrings strings = AppStrings.of(context);
    final List<String> cities = <String>['cairo', 'giza', 'fayoum'];

    showModalBottomSheet<void>(
      context: context,
      builder: (BuildContext sheetContext) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  strings.chooseCity,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
              ),
              for (final String city in cities)
                ListTile(
                  leading: Icon(
                    Icons.location_on_outlined,
                    color: city == settings.cityKey
                        ? AppPalette.of(context).primary
                        : null,
                  ),
                  title: Text(strings.city(city)),
                  trailing: city == settings.cityKey
                      ? const Icon(Icons.check, size: 18)
                      : null,
                  onTap: () {
                    context.read<SettingsCubit>().changeCity(city);
                    Navigator.of(sheetContext).pop();
                  },
                ),
              const SizedBox(height: 8),
            ],
          ),
        );
      },
    );
  }
}
