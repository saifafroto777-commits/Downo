import 'app_strings.dart';

/// تنسيق السعر: 25 -> "25 ج.م" و 12.5 -> "12.50 ج.م".
String formatPrice(double value, AppStrings strings) {
  if (value == value.roundToDouble()) {
    return '${value.toStringAsFixed(0)} ${strings.egp}';
  }
  return '${value.toStringAsFixed(2)} ${strings.egp}';
}
