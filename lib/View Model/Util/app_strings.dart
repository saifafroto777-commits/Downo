import 'package:flutter/widgets.dart';

/// كل نصوص التطبيق بالعربي والإنجليزي في مكان واحد.
///
/// الشاشة بتكتب `AppStrings.of(context).login` ومش بتكتب نص ثابت،
/// فلما المستخدم يغير اللغة كل حاجة بتتغير مع بعض، والاتجاه بيتقلب
/// لوحده لأنه جاي من اللغة.
class AppStrings {
  const AppStrings(this.isArabic);

  final bool isArabic;

  static AppStrings of(BuildContext context) {
    final String code = Localizations.localeOf(context).languageCode;
    return AppStrings(code == 'ar');
  }

  String _t(String arabic, String english) {
    if (isArabic) {
      return arabic;
    }
    return english;
  }

  // الهوية
  String get appName => _t('دوانو', 'Dwano');
  String get tagline => _t('دواك أقرب .. ورحلتك أسهل', 'Your Pharmacy Assistant');
  String get splashTitle => _t('دوائك اللي بتدور عليه.. أقرب لك', 'Find What You Need');

  // الترحيب (Onboarding)
  String get onboardingOneTitle => _t('دوّن اللي ناقص', 'Track what is missing');
  String get onboardingOneBody => _t(
        'تعرف على الأدوية الناقصة في السوق بسهولة',
        'Find the missing medicines easily',
      );
  String get onboardingTwoTitle => _t('شوف المتوفر والناقص', 'See what is in stock');
  String get onboardingTwoBody => _t(
        'كل دواء بحالته وسعره، من غير مكالمات ولا لف على الصيدليات',
        'Every medicine with its status and price, no phone calls',
      );
  String get onboardingThreeTitle => _t('كل صيدلية في جيبك', 'A pharmacy in your pocket');
  String get onboardingThreeBody => _t(
        'أقسام، أسعار، وسلة طلبات في مكان واحد',
        'Categories, prices and a cart, all in one place',
      );
  String get next => _t('التالي', 'Next');
  String get skip => _t('تخطي', 'Skip');
  String get start => _t('يلا نبدأ', 'Get Started');

  // تسجيل الدخول
  String get welcomeBack => _t('مرحبا بك مجددًا', 'Welcome Back');
  String get loginSubtitle => _t('سجل الدخول للمتابعة', 'Sign in to continue');
  String get email => _t('البريد الإلكتروني', 'Email Address');
  String get password => _t('كلمة المرور', 'Password');
  String get login => _t('تسجيل الدخول', 'Log In');
  String get or => _t('أو', 'Or');
  String get noAccount => _t('ليس لديك حساب؟', "Don't have an account?");
  String get signUpNow => _t('سجل الآن', 'Sign Up');
  String get createAccount => _t('إنشاء حساب', 'Create Account');
  String get createAccountSubtitle =>
      _t('سجل بياناتك وابدأ مع دوانو', 'Create your account and start with Dwano');
  String get fullName => _t('الاسم', 'Full Name');
  String get confirmPassword => _t('تأكيد كلمة المرور', 'Confirm Password');
  String get haveAccount => _t('لديك حساب بالفعل؟', 'Already have an account?');
  String get loginNow => _t('سجل الدخول', 'Log In');
  String get continueWithGoogle => _t('جوجل', 'Google');
  String get continueWithFacebook => _t('فيسبوك', 'Facebook');
  String get socialUnavailable => _t(
        'الدخول بجوجل أو فيسبوك محتاج إعداد Firebase الأول (الخطوات في README)',
        'Google and Facebook sign-in need Firebase set up first (steps are in the README)',
      );
  String get demoMode => _t('وضع تجريبي', 'Demo mode');

  // رسائل التحقق والأخطاء
  String get emailRequired => _t('اكتب البريد الإلكتروني', 'Enter your email');
  String get emailInvalid =>
      _t('البريد الإلكتروني مش مظبوط', 'Enter a valid email address');
  String get passwordRequired => _t('اكتب كلمة المرور', 'Enter your password');
  String get passwordShort =>
      _t('كلمة المرور 6 حروف على الأقل', 'Use at least 6 characters');
  String get nameRequired => _t('اكتب اسمك', 'Enter your name');
  String get passwordsDontMatch =>
      _t('كلمتين المرور مش زي بعض', 'Passwords do not match');

  /// بنحوّل كود الخطأ اللي جاي من AuthService لنص باللغة الحالية.
  String authMessage(String code) {
    switch (code) {
      case 'invalid-email':
        return emailInvalid;
      case 'wrong-password':
        return _t('البريد أو كلمة المرور غلط', 'Wrong email or password');
      case 'user-not-found':
        return _t('مفيش حساب بالبريد ده', 'No account with that email');
      case 'email-in-use':
        return _t('البريد ده مسجل قبل كده', 'That email is already used');
      case 'weak-password':
        return passwordShort;
      case 'network':
        return _t('في مشكلة في الاتصال، جرب تاني', 'Connection problem, try again');
      case 'demo-only':
        return socialUnavailable;
      default:
        return _t('حصلت مشكلة، جرب تاني', 'Something went wrong, try again');
    }
  }

  // الرئيسية
  String get searchHint => _t('ابحث عن دواء..', 'Search for medicine..');
  String get location => _t('الموقع', 'Location');
  String get chooseCity => _t('اختار المدينة', 'Choose your city');
  String get cairo => _t('القاهرة', 'Cairo');
  String get giza => _t('الجيزة', 'Giza');
  String get fayoum => _t('الفيوم', 'Fayoum');
  String get bannerTitle => _t('مع دوانو', 'With Dwano');
  String get bannerSubtitle => _t('مفيش دواء ناقص', 'No More Missing Medicines');
  String get bannerNote => _t(
        'المتوفر والناقص في مكان واحد',
        'In stock and missing, in one place',
      );
  String get categories => _t('الأقسام', 'Categories');
  String get viewAll => _t('عرض الكل', 'See All');
  String get currentlyMissing => _t('أدوية ناقصة حاليًا', 'Currently Missing');
  String get availableMedicines => _t('أدوية متوفرة', 'Available Medicines');
  String get available => _t('متوفر', 'Available');
  String get outOfStock => _t('غير متوفر', 'Out of Stock');
  String get limitedStock => _t('كمية محدودة', 'Limited Stock');
  String get egp => _t('ج.م', 'EGP');
  String get categoryMedicines => _t('أدوية', 'Medicines');
  String get categoryVitamins => _t('فيتامينات', 'Vitamins');
  String get categoryChronic => _t('أدوية مزمنة', 'Chronic');
  String get categoryCare => _t('عناية شخصية', 'Personal Care');
  String get noMissingNow =>
      _t('كل الأدوية متوفرة حاليًا', 'Every medicine is available right now');

  /// اسم المدينة من مفتاحها.
  String city(String key) {
    switch (key) {
      case 'giza':
        return giza;
      case 'fayoum':
        return fayoum;
      default:
        return cairo;
    }
  }

  /// اسم القسم من مفتاحه.
  String category(String key) {
    switch (key) {
      case 'vitamins':
        return categoryVitamins;
      case 'chronic':
        return categoryChronic;
      case 'care':
        return categoryCare;
      default:
        return categoryMedicines;
    }
  }

  // البحث
  String get search => _t('بحث', 'Search');
  String get searchTitle => _t('ابحث', 'Search');
  String get noResults => _t('مفيش دواء بالاسم ده', 'No medicine matches that name');
  String get allMedicines => _t('كل الأدوية', 'All medicines');
  String results(int count) => _t('$count نتيجة', '$count results');

  // تفاصيل الدواء
  String get aboutMedicine => _t('عن الدواء', 'About this medicine');
  String get notAvailableInMarket =>
      _t('غير متوفر حاليًا في السوق', 'Currently not available in the market');
  String get addToCart => _t('أضف إلى السلة', 'Add to Cart');
  String get addedToCart => _t('اتضاف للسلة', 'Added to cart');
  String get strength => _t('التركيز', 'Strength');
  String get price => _t('السعر', 'Price');
  String get details => _t('التفاصيل', 'Details');

  // السلة
  String get cart => _t('السلة', 'Cart');
  String get cartEmpty => _t('السلة فاضية', 'Your cart is empty');
  String get cartEmptyHint => _t(
        'ضيف أدوية من الرئيسية وابدأ',
        'Add medicines from the home screen to get started',
      );
  String get total => _t('الإجمالي', 'Total');
  String get checkout => _t('متابعة الشراء', 'Checkout');
  String get remove => _t('حذف', 'Remove');
  String get orderPlaced =>
      _t('تم تسجيل طلبك، هنكلمك لتأكيده', 'Order placed, we will call you to confirm it');
  String get items => _t('منتجات', 'items');
  String itemCount(int count) => _t('$count منتج', '$count items');

  // الحساب والإعدادات
  String get account => _t('حسابي', 'Account');
  String get home => _t('الرئيسية', 'Home');
  String get language => _t('اللغة', 'Language');
  String get arabic => _t('العربية', 'Arabic');
  String get english => _t('English', 'English');
  String get darkMode => _t('الوضع الليلي', 'Dark Mode');
  String get helpSupport => _t('مساعدة ودعم', 'Help & Support');
  String get aboutApp => _t('عن التطبيق', 'About App');
  String get logout => _t('تسجيل الخروج', 'Log Out');
  String get logoutConfirm => _t('تحب تسجل خروج من حسابك؟', 'Do you want to log out?');
  String get cancel => _t('إلغاء', 'Cancel');
  String get guest => _t('زائر', 'Guest');
  String get noEmail => _t('مفيش بريد مسجل', 'No email saved');
  String get aboutBody => _t(
        'دوانو مساعدك الصيدلي: بتعرف منه المتوفر والناقص في الصيدليات القريبة منك، وتضيف اللي محتاجه للسلة.',
        'Dwano is your pharmacy assistant: see what is in stock and what is missing nearby, and add what you need to the cart.',
      );
  String get supportBody => _t(
        'لو محتاج مساعدة كلمنا على support@dwano.app',
        'Need help? Email us at support@dwano.app',
      );
  String get ok => _t('تمام', 'OK');
  String get menu => _t('القائمة', 'Menu');
  String get settings => _t('الإعدادات', 'Settings');
}
