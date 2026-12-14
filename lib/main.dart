import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'Services/auth_service.dart';
import 'Services/firebase_service.dart';
import 'Services/local_storage.dart';
import 'Services/medicine_repository.dart';
import 'View Model/Cubit/auth_cubit.dart';
import 'View Model/Cubit/cart_cubit.dart';
import 'View Model/Cubit/medicines_cubit.dart';
import 'View Model/Cubit/settings_cubit.dart';
import 'View Model/Util/app_theme.dart';
import 'View/screens/splash/splash_screen.dart';

/// تشغيل التطبيق:
/// 1. بنجرب نشغل فايربيز (عادي جدًا لو مفيش إعدادات)،
/// 2. بنفتح التخزين المحلي،
/// 3. بنجهز الـ ViewModels،
/// 4. وبنبدأ بشاشة البداية.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await FirebaseBootstrap.init();

  final LocalStorage storage = await LocalStorage.open();
  final AuthService authService = AuthService(storage: storage);
  final MedicineRepository medicineRepository = MedicineRepository();

  runApp(
    DwanoApp(
      storage: storage,
      authService: authService,
      medicineRepository: medicineRepository,
    ),
  );
}

class DwanoApp extends StatelessWidget {
  const DwanoApp({
    super.key,
    required this.storage,
    required this.authService,
    required this.medicineRepository,
  });

  final LocalStorage storage;
  final AuthService authService;
  final MedicineRepository medicineRepository;

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<LocalStorage>.value(
      value: storage,
      child: MultiBlocProvider(
        providers: <BlocProvider<dynamic>>[
          BlocProvider<SettingsCubit>(
            create: (BuildContext context) => SettingsCubit(storage),
          ),
          BlocProvider<AuthCubit>(
            create: (BuildContext context) => AuthCubit(authService),
          ),
          BlocProvider<MedicinesCubit>(
            create: (BuildContext context) =>
                MedicinesCubit(medicineRepository)..load(),
          ),
          BlocProvider<CartCubit>(
            create: (BuildContext context) =>
                CartCubit(storage)..loadFromStorage(),
          ),
        ],
        child: const _DwanoView(),
      ),
    );
  }
}

/// الطبقة اللي بتقرا الإعدادات وتبني MaterialApp.
class _DwanoView extends StatelessWidget {
  const _DwanoView();

  @override
  Widget build(BuildContext context) {
    final SettingsState settings = context.watch<SettingsCubit>().state;

    return MaterialApp(
      title: 'Dwano',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: settings.themeMode,
      locale: settings.locale,
      supportedLocales: const <Locale>[Locale('ar'), Locale('en')],
      localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: const SplashScreen(),
    );
  }
}
