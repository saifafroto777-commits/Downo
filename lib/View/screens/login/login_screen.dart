import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../View Model/Cubit/auth_cubit.dart';
import '../../../View Model/Util/app_colors.dart';
import '../../../View Model/Util/app_strings.dart';
import '../../../View Model/Util/validators.dart';
import '../../widgets/app_text_field.dart';
import '../../widgets/primary_button.dart';
import '../main_shell.dart';
import '../register/register_screen.dart';
import 'components/login_header.dart';
import 'components/social_row.dart';

/// تسجيل الدخول.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<AuthCubit>().signIn(
            email: _email.text.trim(),
            password: _password.text,
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppPalette colors = AppPalette.of(context);
    final AppStrings strings = AppStrings.of(context);

    return Scaffold(
      body: SafeArea(
        child: BlocConsumer<AuthCubit, AuthState>(
          listener: (BuildContext context, AuthState state) {
            if (state.isSignedIn) {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute<void>(
                  builder: (BuildContext context) => const MainShell(),
                ),
                (Route<dynamic> route) => false,
              );
            } else if (state.errorCode != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(strings.authMessage(state.errorCode!))),
              );
              context.read<AuthCubit>().clearError();
            }
          },
          builder: (BuildContext context, AuthState state) {
            return SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 36, 24, 24),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    LoginHeader(
                      title: strings.welcomeBack,
                      subtitle: strings.loginSubtitle,
                    ),
                    const SizedBox(height: 28),
                    AppTextField(
                      controller: _email,
                      hint: strings.email,
                      icon: Icons.mail_outline,
                      keyboardType: TextInputType.emailAddress,
                      validator: (String? value) => Validators.email(value, strings),
                    ),
                    const SizedBox(height: 14),
                    AppTextField(
                      controller: _password,
                      hint: strings.password,
                      icon: Icons.lock_outline,
                      obscure: true,
                      textInputAction: TextInputAction.done,
                      onSubmitted: (String _) => _submit(),
                      validator: (String? value) =>
                          Validators.password(value, strings),
                    ),
                    const SizedBox(height: 22),
                    PrimaryButton(
                      label: strings.login,
                      loading: state.loading,
                      onPressed: _submit,
                    ),
                    const SizedBox(height: 22),
                    Row(
                      children: <Widget>[
                        Expanded(child: Divider(color: colors.border)),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Text(
                            strings.or,
                            style: TextStyle(
                              fontSize: 12,
                              color: colors.textMuted,
                            ),
                          ),
                        ),
                        Expanded(child: Divider(color: colors.border)),
                      ],
                    ),
                    const SizedBox(height: 22),
                    SocialRow(
                      onUnavailable: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(strings.socialUnavailable)),
                        );
                      },
                    ),
                    const SizedBox(height: 28),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Text(
                          strings.noAccount,
                          style: TextStyle(
                            fontSize: 13,
                            color: colors.textMuted,
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (BuildContext context) =>
                                    const RegisterScreen(),
                              ),
                            );
                          },
                          child: Text(strings.signUpNow),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
