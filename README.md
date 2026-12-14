# Dwano | دوانو — تطبيق صيدلية بـ Flutter

تطبيق دوانو كامل: شاشات، لايت ودارك، عربي وإنجليزي مع RTL، تقسيم MVVM مع Cubit،
وفايربيز متوصلة جاهزة (والتطبيق شغال من غيرها كمان).

---

## ١) اللي جوه التطبيق

| الشاشة | فيها إيه |
| --- | --- |
| Splash | لوجو دوانو واسم التطبيق، وبتقرر توديك فين |
| Onboarding | ٣ صفحات ترحيب + Skip + Next |
| Login / Register | تسجيل دخول وإنشاء حساب مع تحقق من البيانات |
| Home | بحث، بانر، الأقسام والتصنيفات، الأدوية الناقصة حاليًا، الأدوية المتوفرة، وقائمة جانبية (Drawer) |
| Search | البحث بالاسم وعرض النتيجة وحالة التوفر |
| Medicine Details | الصورة، الاسم، التركيز، السعر، الوصف، وحالة التوفر |
| Cart | الأدوية اللي المستخدم طلبها، الكمية، والإجمالي |
| Notifications | إشعارات "بلغني عند التوفر" |
| Profile & Settings | بيانات المستخدم، اللغة عربي/English، Light/Dark، الإشعارات، وتسجيل الخروج |

---

## ٢) التشغيل

1. نزّل Flutter (المشروع اتجرب على **Flutter 3.50.3 / Dart 3.14.3**):
   https://docs.flutter.dev/get-started/install
2. افتح فولدر المشروع في VS Code أو Android Studio.
3. في الترمنال:

```bash
flutter pub get
flutter run
```

لو `flutter run` قال إن نسخة الـ SDK قديمة، شغّل `flutter upgrade`.

للتأكد إن كل حاجة سليمة:

```bash
flutter analyze
flutter test
```

---

## ٣) الوضع التجريبي (من غير فايربيز)

التطبيق شغال من أول لحظة من غير أي إعدادات فايربيز:

- تسجيل الدخول بيقبل أي بريد صح وأي كلمة مرور ٦ حروف أو أكتر، والمستخدم بيتحفظ على الجهاز.
- الأدوية بتيجي من `lib/Services/mock_medicines.dart`.
- السلة والتنبيهات بيتحفظوا على الجهاز بـ `shared_preferences`.

أول ما تحط إعدادات فايربيز، التطبيق بيستخدمها لوحده من غير ما تلمس أي كود تاني.

---

## ٤) ربط فايربيز (الخطوات اللي عليك)

### أ) اعمل المشروع

1. افتح https://console.firebase.google.com واختار **Add project**.
2. جوه المشروع: **Add app** ← Android، والـ package name بالظبط:
   `com.dwano.dwano`

### ب) حط الإعدادات

**أسهل طريقة** (بتعمل كل حاجة لوحدها):

```bash
dart pub global activate flutterfire_cli
flutterfire configure
```

الأمر ده بيكتب `lib/firebase_options.dart` وبيضيف `google-services.json`.

**أو بإيدك:**

1. نزّل `google-services.json` وحطها في `android/app/google-services.json`.
2. افتح `lib/firebase_options.dart` واستبدل كل `PASTE_YOUR_VALUE_HERE` بالقيم من
   **Project settings** ← **Your apps** ← **SDK setup and configuration**.

> ملحوظة: التطبيق بيقرا إعداداته من `lib/firebase_options.dart`، فمش محتاج
> plugin الـ google-services في Gradle عشان يشتغل. الـ `google-services.json`
> محتاجها بس لو هتستخدم الإشعارات (FCM).

### ج) فعّل تسجيل الدخول

**Authentication** ← **Sign-in method** ← فعّل **Email/Password**.

### د) اعمل الداتا في Firestore

اعمل collection اسمها `medicines`، وكل document بالشكل ده:

```json
{
  "nameAr": "باراسيتامول",
  "nameEn": "Paracetamol",
  "strength": "500 mg",
  "price": 25,
  "isAvailable": false,
  "category": "medicines",
  "descriptionAr": "مسكن للألم وخافض للحرارة.",
  "descriptionEn": "Pain reliever and fever reducer."
}
```

`category` واحدة من: `medicines` أو `vitamins` أو `chronic` أو `care`.
لو الـ collection فاضية، التطبيق بيعرض الداتا المحلية.

وفيه collection اسمها `alerts` التطبيق بيكتب فيها لوحده لما المستخدم يدوس "بلغني":
`medicineId`, `medicineName`, `userEmail`, `status`, `createdAt`.

### هـ) الإشعارات (اختياري)

- فعّل **Cloud Messaging**.
- التطبيق بيسجل نفسه في topic اسمه `missing_medicines`.
- ابعت الإشعار من **Messaging** ← **New campaign** ← **Topic: missing_medicines**.

### و) آيفون

حط `GoogleService-Info.plist` في `ios/Runner/`، ومن Xcode فعّل
**Push Notifications** و **Background Modes ← remote notifications**.

---

## ٥) هيكل المشروع

```text
assets/
  images/logo.png              لوجو دوانو (نفس الصورة اللي بعتها)، ومستخدم في
                               شاشة البداية والدخول والقائمة والبانر وأيقونة التطبيق

lib/
  main.dart                    تشغيل التطبيق وربط الـ ViewModels
  firebase_options.dart        إعدادات فايربيز (الملف الوحيد اللي بتعدله)

  Model/                       الموديلز بس، من غير أي واجهة
    medicine.dart              الدوا + أقسام الصيدلية
    cart_line.dart             سطر في السلة
    app_user.dart              المستخدم
    alert_item.dart            تنبيه "بلغني"

  View Model/                  المنطق والحالة (MVVM)
    Cubit/
      settings_cubit.dart      الثيم + اللغة + المدينة + الإشعارات
      auth_cubit.dart          تسجيل الدخول والخروج
      medicines_cubit.dart     الأدوية: الناقص، المتوفر، الأقسام، البحث
      cart_cubit.dart          السلة والإجمالي
      alerts_cubit.dart        التنبيهات
    Util/
      app_colors.dart          ألوان دوانو (لايت ودارك)
      app_theme.dart           الثيم النهاري والليلي
      app_strings.dart         كل النصوص عربي وإنجليزي
      validators.dart          التحقق من الفورم
      formatters.dart          تنسيق السعر والتاريخ

  Services/                    التواصل مع فايربيز والجهاز
    firebase_service.dart      تشغيل فايربيز (وبيسكت لو مفيش إعدادات)
    auth_service.dart          FirebaseAuth أو الوضع التجريبي
    medicine_repository.dart   قراءة الأدوية من Firestore أو من الملف المحلي
    alert_repository.dart      حفظ التنبيهات
    notification_service.dart  FCM
    local_storage.dart         shared_preferences
    mock_medicines.dart        داتا تجريبية

  View/
    widgets/                   المكونات المشتركة بين أكتر من شاشة
      pill_logo.dart, primary_button.dart, search_box.dart, status_chip.dart,
      medicine_tile.dart, medicine_image.dart, quantity_stepper.dart,
      app_text_field.dart, empty_state.dart, dwano_bottom_nav.dart,
      bottle_illustration.dart
    screens/
      main_shell.dart          بيجمع الشاشات الأربعة + شريط التنقل
      splash/
        splash_screen.dart     الشاشة اللي بتجمع
        components/            أجزاء الشاشة
      onboarding/  login/  register/  home/  search/
      details/  cart/  notifications/  profile/
test/
  dwano_test.dart               اختبارات للموديلز والسلة
```

**القاعدة:** كل شاشة ليها فولدر فيه `components/` (أجزاؤها) + ملف الشاشة اللي بيجمعهم.
المنطق كله في الـ Cubit، والشاشة بتعرض بس.

---

## ٦) اللي أخدناه في الكورس ومستخدم فين

| الحاجة | فين في المشروع |
| --- | --- |
| variables / if / switch / for / while | `app_strings.dart` (switch)، `medicines_cubit.dart` (for)، `cart_cubit.dart` |
| functions / collections (List, Map) | `cart_cubit.dart`, `alert_repository.dart` |
| Row / Column / Expanded / Padding | كل الشاشات |
| Stack | `bottle_illustration.dart` |
| ListView / ListView.builder / ListView.separated | `home_screen.dart`, `search_screen.dart`, `cart_screen.dart` |
| scrollDirection (أفقي) | صف الأقسام وقايمة "الناقص حاليًا" في `home_screen.dart` |
| CircleAvatar | `profile_card.dart` |
| leading | `home_drawer.dart`, `settings_tile.dart` |
| drawer | `home_drawer.dart` |
| centerTitle | كل الـ AppBar |
| TextField / TextFormField / controller | `search_box.dart`, `app_text_field.dart` |
| GlobalKey | `login_screen.dart`, `register_screen.dart` (الفورم)، `home_screen.dart` (الـ Drawer) |
| setState | `home_screen.dart`, `search_screen.dart`, `onboarding_screen.dart` |
| onTap / onPressed | كل الزراير والكروت |
| bottom sheet | `language_sheet.dart`، اختيار المدينة في `home_header.dart` |
| NavigationBar | `dwano_bottom_nav.dart` |
| ElevatedButton / style / shape | `primary_button.dart` |
| border radius | كل الكروت والأزرار |

---

## ٧) ملاحظات

- زرار "متابعة الشراء" لسه مش بيعمل أوردر حقيقي: بيفضي السلة ويوري رسالة. ده المكان
  اللي يتضاف فيه الدفع والأوردرات بعدين.
- الدخول بجوجل أو فيسبوك محتاج إعداد OAuth في فايربيز (والـ SHA-1 من `./gradlew signingReport`)،
  فدلوقتي بيوري رسالة إنه محتاج إعداد.
- أيقونة التطبيق اتغيرت للوجو في أندرويد وآيفون والويب (كل المقاسات).
