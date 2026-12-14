import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../View Model/Cubit/auth_cubit.dart';
import '../../../View Model/Util/app_colors.dart';
import '../../../View Model/Util/app_strings.dart';
import '../../../View Model/Util/validators.dart';
import '../../widgets/app_text_field.dart';
import '../../widgets/primary_button.dart';
import '../login/components/login_header.dart';
import '../main_shell.dart';

/// إنشاء حساب جديد.
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _name = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();
  final TextEditingController _confirm = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<AuthCubit>().signUp(
            name: _name.text.trim(),
            email: _email.text.trim(),
            password: _password.text,
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppStrings strings = AppStrings.of(context);
    final AppPalette colors = AppPalette.of(context);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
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
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    LoginHeader(
                      title: strings.createAccount,
                      subtitle: strings.createAccountSubtitle,
                    ),
                    const SizedBox(height: 26),
                    AppTextField(
                      controller: _name,
                      hint: strings.fullName,
                      icon: Icons.person_outline,
                      validator: (String? value) => Validators.name(value, strings),
                    ),
                    const SizedBox(height: 14),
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
                      validator: (String? value) =>
                          Validators.password(value, strings),
                    ),
                    const SizedBox(height: 14),
                    AppTextField(
                      controller: _confirm,
                      hint: strings.confirmPassword,
                      icon: Icons.lock_outline,
                      obscure: true,
                      textInputAction: TextInputAction.done,
                      onSubmitted: (String _) => _submit(),
                      validator: (String? value) => Validators.confirmPassword(
                        value,
                        _password.text,
                        strings,
                      ),
                    ),
                    const SizedBox(height: 22),
                    PrimaryButton(
                      label: strings.createAccount,
                      loading: state.loading,
                      onPressed: _submit,
                    ),
                    const SizedBox(height: 14),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Text(
                          strings.haveAccount,
                          style: TextStyle(fontSize: 13, color: colors.textMuted),
                        ),
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: Text(strings.loginNow),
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
