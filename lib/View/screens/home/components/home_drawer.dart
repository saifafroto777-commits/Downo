import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../View Model/Cubit/auth_cubit.dart';
import '../../../../View Model/Util/app_colors.dart';
import '../../../../View Model/Util/app_strings.dart';
import '../../../widgets/app_logo.dart';
import '../../login/login_screen.dart';

/// قائمة جانبية سريعة من الرئيسية.
class HomeDrawer extends StatelessWidget {
  const HomeDrawer({super.key, required this.onOpenTab});

  /// بيتنده مع رقم التاب اللي المستخدم اختاره.
  final ValueChanged<int> onOpenTab;

  @override
  Widget build(BuildContext context) {
    final AppPalette colors = AppPalette.of(context);
    final AppStrings strings = AppStrings.of(context);
    final AuthState auth = context.read<AuthCubit>().state;

    return Drawer(
      child: SafeArea(
        child: Column(
          children: <Widget>[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              color: colors.primarySoft,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const AppLogo(size: 64),
                  const SizedBox(height: 12),
                  Text(
                    auth.user?.name ?? strings.guest,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: colors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    auth.user?.email ?? strings.noEmail,
                    style: TextStyle(fontSize: 12, color: colors.textMuted),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home_outlined),
              title: Text(strings.home),
              onTap: () => onOpenTab(0),
            ),
            ListTile(
              leading: const Icon(Icons.shopping_cart_outlined),
              title: Text(strings.cart),
              onTap: () => onOpenTab(1),
            ),
            ListTile(
              leading: const Icon(Icons.person_outline),
              title: Text(strings.account),
              onTap: () => onOpenTab(2),
            ),
            const Spacer(),
            const Divider(height: 1),
            ListTile(
              leading: Icon(Icons.logout, color: colors.danger),
              title: Text(
                strings.logout,
                style: TextStyle(color: colors.danger),
              ),
              onTap: () async {
                await context.read<AuthCubit>().signOut();
                if (!context.mounted) {
                  return;
                }
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute<void>(
                    builder: (BuildContext context) => const LoginScreen(),
                  ),
                  (Route<dynamic> route) => false,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
