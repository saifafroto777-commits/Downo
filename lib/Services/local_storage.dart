import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../Model/app_user.dart';
import '../Model/cart_line.dart';

/// بيحفظ الحاجات الصغيرة اللي لازم تفضل بعد ما تقفل التطبيق:
/// الوضع الليلي، اللغة، المدينة، السلة، والمستخدم.
class LocalStorage {
  LocalStorage(this._prefs);

  final SharedPreferences _prefs;

  static const String _darkKey = 'dwano_dark_mode';
  static const String _languageKey = 'dwano_language';
  static const String _cartKey = 'dwano_cart';
  static const String _userKey = 'dwano_user';
  static const String _onboardingKey = 'dwano_onboarding_done';
  static const String _cityKey = 'dwano_city';

  static Future<LocalStorage> open() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return LocalStorage(prefs);
  }

  // الوضع الليلي
  bool get isDarkMode => _prefs.getBool(_darkKey) ?? false;

  Future<void> setDarkMode(bool value) => _prefs.setBool(_darkKey, value);

  // اللغة
  String get languageCode => _prefs.getString(_languageKey) ?? 'ar';

  Future<void> setLanguage(String code) => _prefs.setString(_languageKey, code);

  // شاشة الترحيب اتفرجت ولا لأ
  bool get onboardingDone => _prefs.getBool(_onboardingKey) ?? false;

  Future<void> setOnboardingDone() => _prefs.setBool(_onboardingKey, true);

  // المدينة المختارة
  String get cityKey => _prefs.getString(_cityKey) ?? 'cairo';

  Future<void> setCity(String key) => _prefs.setString(_cityKey, key);

  // السلة
  List<CartLine> loadCart() {
    final String? raw = _prefs.getString(_cartKey);
    if (raw == null) {
      return <CartLine>[];
    }
    try {
      final List<dynamic> decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .map((dynamic item) => CartLine.fromJson(item as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return <CartLine>[];
    }
  }

  Future<void> saveCart(List<CartLine> lines) {
    final List<Map<String, dynamic>> data =
        lines.map((CartLine line) => line.toJson()).toList();
    return _prefs.setString(_cartKey, jsonEncode(data));
  }

  // المستخدم
  AppUser? loadUser() {
    final String? raw = _prefs.getString(_userKey);
    if (raw == null) {
      return null;
    }
    try {
      return AppUser.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  Future<void> saveUser(AppUser user) =>
      _prefs.setString(_userKey, jsonEncode(user.toJson()));

  Future<void> clearUser() => _prefs.remove(_userKey);
}
