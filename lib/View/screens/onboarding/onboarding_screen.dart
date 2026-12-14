import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../Services/local_storage.dart';
import '../../../View Model/Util/app_colors.dart';
import '../../../View Model/Util/app_strings.dart';
import '../../widgets/primary_button.dart';
import '../login/login_screen.dart';
import 'components/onboarding_slide.dart';
import 'components/page_dots.dart';

/// ثلاث صفحات ترحيب قبل تسجيل الدخول.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _page = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    await context.read<LocalStorage>().setOnboardingDone();
    if (!mounted) {
      return;
    }
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (BuildContext context) => const LoginScreen(),
      ),
    );
  }

  void _next() {
    if (_page == 2) {
      _finish();
      return;
    }
    _controller.nextPage(
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppPalette colors = AppPalette.of(context);
    final AppStrings strings = AppStrings.of(context);

    final List<OnboardingSlide> slides = <OnboardingSlide>[
      OnboardingSlide(
        title: strings.onboardingOneTitle,
        body: strings.onboardingOneBody,
      ),
      OnboardingSlide(
        title: strings.onboardingTwoTitle,
        body: strings.onboardingTwoBody,
      ),
      OnboardingSlide(
        title: strings.onboardingThreeTitle,
        body: strings.onboardingThreeBody,
      ),
    ];

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: <Widget>[
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: Padding(
                padding: const EdgeInsets.only(top: 8, right: 12, left: 12),
                child: TextButton(
                  onPressed: _finish,
                  child: Text(strings.skip),
                ),
              ),
            ),
            Expanded(
              child: PageView(
                controller: _controller,
                onPageChanged: (int index) {
                  setState(() {
                    _page = index;
                  });
                },
                children: slides,
              ),
            ),
            PageDots(count: 3, current: _page),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
              child: PrimaryButton(
                label: _page == 2 ? strings.start : strings.next,
                onPressed: _next,
              ),
            ),
            Container(height: 1, color: colors.border),
          ],
        ),
      ),
    );
  }
}
