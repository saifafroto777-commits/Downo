// ===========================================================================
//  Dwano - إعدادات فايربيز
// ===========================================================================
//
//  الملف ده هو المكان الوحيد اللي بتعدله عشان توصل مشروعك على فايربيز.
//
//  أسهل طريقة:
//      dart pub global activate flutterfire_cli
//      flutterfire configure
//  الأمر ده بيكتب الملف ده لوحده، وبيضيف google-services.json.
//
//  أو بإيدك: افتح Firebase console، اعمل مشروع، ضيف تطبيق أندرويد
//  بالـ package name `com.dwano.dwano`، وبعدين انسخ القيم من
//  Project settings ← Your apps ← SDK setup and configuration هنا.
//
//  لحد ما تحط القيم، التطبيق شغال عادي ببيانات محلية (وضع تجريبي).
//
//  ملحوظة: `flutterfire configure` بيكتب الملف ده من الأول. عادي خالص،
//  مفيش أي حاجة تانية في المشروع بتعتمد على محتواه غير القيم اللي تحت.
// ===========================================================================

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;

class DefaultFirebaseOptions {
  const DefaultFirebaseOptions._();

  /// سيب النص ده في أي قيمة لسه ما حطتهاش.
  static const String placeholder = 'PASTE_YOUR_VALUE_HERE';

  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return ios;
      default:
        return android;
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCJaSxc21TJXNCPyD4ojtZYI5Hl4Hq_T4Y',
    appId: '1:81236445657:android:7b67e2fdb1330caf2c31c8',
    messagingSenderId: '81236445657',
    projectId: 'dono-nti2026',
    storageBucket: 'dono-nti2026.firebasestorage.app',
  );
  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyBHvEQeO_VcQ8pv6egK5_bLOjOXN2v4u1Y',
    appId: '1:81236445657:ios:a328113faafb98be2c31c8',
    messagingSenderId: '81236445657',
    projectId: 'dono-nti2026',
    storageBucket: 'dono-nti2026.firebasestorage.app',
    iosBundleId: 'com.dwano.dwano',
  );
  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyCok3HGz6M5uXw602Fq_y9_GW37UavCZ6w',
    appId: '1:81236445657:web:2315fde7578598b22c31c8',
    messagingSenderId: '81236445657',
    projectId: 'dono-nti2026',
    authDomain: 'dono-nti2026.firebaseapp.com',
    storageBucket: 'dono-nti2026.firebasestorage.app',
    measurementId: 'G-D7YR2FZ8B1',
  );
}
