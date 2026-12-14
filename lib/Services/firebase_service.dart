import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

import '../firebase_options.dart';

/// بيشغل فايربيز، ويفتكر إذا اشتغلت ولا لأ.
///
/// كل التطبيق بيسأل [isReady] قبل ما يلمس فايربيز، عشان التطبيق
/// يشتغل عادي جدًا وهو لسه من غير إعدادات (وضع تجريبي).
class FirebaseBootstrap {
  const FirebaseBootstrap._();

  /// نفس النص اللي في firebase_options.dart. طول ما هو موجود في apiKey
  /// يبقى مفيش إعدادات، والتطبيق بيشتغل في الوضع التجريبي.
  static const String placeholder = 'PASTE_YOUR_VALUE_HERE';

  static bool isReady = false;
  static String? errorMessage;

  /// true لو المستخدم حطّ إعداداته في firebase_options.dart.
  ///
  /// بنقارن القيمة هنا مش جوه firebase_options.dart، عشان لو حد شغّل
  /// `flutterfire configure` الملف ده بيتكتب من الأول ويختفي أي helper فيه.
  static bool get isConfigured {
    try {
      return DefaultFirebaseOptions.currentPlatform.apiKey != placeholder;
    } catch (_) {
      return false;
    }
  }

  static Future<void> init() async {
    if (!isConfigured) {
      debugPrint('Dwano: مفيش إعدادات فايربيز، التطبيق شغال في الوضع التجريبي.');
      return;
    }
    try {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
      isReady = true;
    } catch (error) {
      errorMessage = error.toString();
      debugPrint('Dwano: فايربيز ما اشتغلتش -> $error');
    }
  }
}
