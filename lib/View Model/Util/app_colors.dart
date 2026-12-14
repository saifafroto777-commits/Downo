import 'package:flutter/material.dart';

/// كل ألوان التطبيق في مكان واحد، بنسختين: نهار وليل.
///
/// القيم من هوية دوانو البصرية:
///   Primary #087A50, Secondary #16A36A, Dark #25352D,
///   Light Green #DDF4E8, White #FFFFFF
/// والقيم الليلية من جدول الوضع الليلي:
///   Background #101C18, Surface #1C2B25, Primary #18B978,
///   Light Green #43D99A, Text #F2F8F4, Text Secondary #A4B8AD,
///   Border #30443A
///
/// الشاشات بتقراها بـ `AppPalette.of(context)`، فلما يتغير الثيم
/// كل الألوان بتتغير مع بعض.
class AppPalette {
  const AppPalette({
    required this.primary,
    required this.primaryDark,
    required this.secondary,
    required this.primarySoft,
    required this.onPrimary,
    required this.background,
    required this.surface,
    required this.textPrimary,
    required this.textMuted,
    required this.border,
    required this.danger,
    required this.dangerSoft,
    required this.success,
    required this.successSoft,
  });

  final Color primary;
  final Color primaryDark;
  final Color secondary;
  final Color primarySoft;
  final Color onPrimary;
  final Color background;
  final Color surface;
  final Color textPrimary;
  final Color textMuted;
  final Color border;
  final Color danger;
  final Color dangerSoft;
  final Color success;
  final Color successSoft;

  static const AppPalette light = AppPalette(
    primary: Color(0xFF087A50),
    primaryDark: Color(0xFF05603E),
    secondary: Color(0xFF16A36A),
    primarySoft: Color(0xFFDDF4E8),
    onPrimary: Colors.white,
    background: Color(0xFFF4FAF7),
    surface: Colors.white,
    textPrimary: Color(0xFF25352D),
    textMuted: Color(0xFF6B7F75),
    border: Color(0xFFE1EDE6),
    danger: Color(0xFFD64545),
    dangerSoft: Color(0xFFFDECEC),
    success: Color(0xFF16A36A),
    successSoft: Color(0xFFDDF4E8),
  );

  static const AppPalette dark = AppPalette(
    primary: Color(0xFF18B978),
    primaryDark: Color(0xFF0E7F52),
    secondary: Color(0xFF43D99A),
    primarySoft: Color(0xFF16291F),
    onPrimary: Color(0xFF08140F),
    background: Color(0xFF101C18),
    surface: Color(0xFF1C2B25),
    textPrimary: Color(0xFFF2F8F4),
    textMuted: Color(0xFFA4B8AD),
    border: Color(0xFF30443A),
    danger: Color(0xFFFF8A8A),
    dangerSoft: Color(0xFF2A1414),
    success: Color(0xFF43D99A),
    successSoft: Color(0xFF16291F),
  );

  /// ألوان النسخة اللي التطبيق شغال بيها دلوقتي.
  static AppPalette of(BuildContext context) {
    if (Theme.of(context).brightness == Brightness.dark) {
      return dark;
    }
    return light;
  }
}
