import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Services/local_storage.dart';

/// إعدادات الجهاز: الثيم، اللغة، والمدينة.
class SettingsState {
  const SettingsState({
    required this.themeMode,
    required this.locale,
    required this.cityKey,
  });

  final ThemeMode themeMode;
  final Locale locale;
  final String cityKey;

  bool get isDark => themeMode == ThemeMode.dark;
  bool get isArabic => locale.languageCode == 'ar';

  SettingsState copyWith({
    ThemeMode? themeMode,
    Locale? locale,
    String? cityKey,
  }) {
    return SettingsState(
      themeMode: themeMode ?? this.themeMode,
      locale: locale ?? this.locale,
      cityKey: cityKey ?? this.cityKey,
    );
  }
}

/// الـ ViewModel بتاع الإعدادات: بيقرا الاختيارات من الجهاز،
/// وبينفذ تغييرها ويحفظها.
class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit(LocalStorage storage)
      : _storage = storage,
        super(
          SettingsState(
            themeMode:
                storage.isDarkMode ? ThemeMode.dark : ThemeMode.light,
            locale: Locale(storage.languageCode),
            cityKey: storage.cityKey,
          ),
        );

  final LocalStorage _storage;

  void toggleDark(bool value) {
    final ThemeMode mode = value ? ThemeMode.dark : ThemeMode.light;
    emit(state.copyWith(themeMode: mode));
    _storage.setDarkMode(value);
  }

  void changeLanguage(String code) {
    emit(state.copyWith(locale: Locale(code)));
    _storage.setLanguage(code);
  }

  void changeCity(String key) {
    emit(state.copyWith(cityKey: key));
    _storage.setCity(key);
  }
}
