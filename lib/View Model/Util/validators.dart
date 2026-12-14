import 'app_strings.dart';

/// التحقق من بيانات الفورم، بيرجع null لو البيانات تمام،
/// أو نص الخطأ اللي بيتعرض تحت الخانة.
class Validators {
  const Validators._();

  static String? email(String? value, AppStrings strings) {
    final String text = (value ?? '').trim();
    if (text.isEmpty) {
      return strings.emailRequired;
    }
    final bool looksLikeEmail =
        text.contains('@') && text.split('@').last.contains('.');
    if (!looksLikeEmail) {
      return strings.emailInvalid;
    }
    return null;
  }

  static String? password(String? value, AppStrings strings) {
    final String text = value ?? '';
    if (text.isEmpty) {
      return strings.passwordRequired;
    }
    if (text.length < 6) {
      return strings.passwordShort;
    }
    return null;
  }

  static String? confirmPassword(
    String? value,
    String password,
    AppStrings strings,
  ) {
    if ((value ?? '') != password) {
      return strings.passwordsDontMatch;
    }
    return null;
  }

  static String? name(String? value, AppStrings strings) {
    if ((value ?? '').trim().isEmpty) {
      return strings.nameRequired;
    }
    return null;
  }
}
