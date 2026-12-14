import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../Services/local_storage.dart';
import '../../../View Model/Cubit/auth_cubit.dart';
import '../../../View Model/Util/app_colors.dart';
import '../../../View Model/Util/app_strings.dart';
import '../login/login_screen.dart';
import '../main_shell.dart';
import '../onboarding/onboarding_screen.dart';
import 'components/splash_brand.dart';

/// أول شاشة في التطبيق: بتوري اللوجو، وبتقرر توديك فين.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _decideNextScreen();
  }

  Future<void> _decideNextScreen() async {
    // بنستنى شوية عشان اللوجو يبان
    await Future<void>.delayed(const Duration(milliseconds: 1500));
    if (!mounted) {
      return;
    }

    await context.read<AuthCubit>().checkSession();
    if (!mounted) {
      return;
    }

    final bool signedIn = context.read<AuthCubit>().state.isSignedIn;
    final bool onboardingDone = context.read<LocalStorage>().onboardingDone;

    Widget nextScreen;
    if (signedIn) {
      nextScreen = const MainShell();
    } else if (onboardingDone) {
      nextScreen = const LoginScreen();
    } else {
      nextScreen = const OnboardingScreen();
    }

    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(builder: (BuildContext context) => nextScreen),
      (Route<dynamic> route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppPalette colors = AppPalette.of(context);
    final AppStrings strings = AppStrings.of(context);
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: isDark
                ? <Color>[colors.primaryDark, colors.background]
                : <Color>[Colors.white, colors.primarySoft],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: <Widget>[
              const Spacer(),
              SplashBrand(onDark: isDark),
              const Spacer(),
              Text(
                strings.splashTitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  color: isDark ? Colors.white70 : colors.textMuted,
                ),
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: 26,
                height: 26,
                child: CircularProgressIndicator(
                  strokeWidth: 2.6,
                  color: isDark ? Colors.white : colors.primary,
                ),
              ),
              const SizedBox(height: 36),
            ],
          ),
        ),
      ),
    );
  }
}
