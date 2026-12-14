import 'package:flutter/material.dart';

import '../../../../Model/app_user.dart';
import '../../../../View Model/Util/app_colors.dart';
import '../../../../View Model/Util/app_strings.dart';

/// كارت المستخدم اللي فوق في شاشة الحساب.
class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key, required this.user, required this.isArabic});

  final AppUser? user;
  final bool isArabic;

  @override
  Widget build(BuildContext context) {
    final AppPalette colors = AppPalette.of(context);
    final AppStrings strings = AppStrings.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: <Color>[colors.primary, colors.secondary],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: <Widget>[
          CircleAvatar(
            radius: 34,
            backgroundColor: colors.onPrimary,
            child: Text(
              user?.initial ?? '?',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w800,
                color: colors.primary,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            user?.name ?? strings.guest,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: colors.onPrimary,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            user?.email ?? strings.noEmail,
            style: TextStyle(
              fontSize: 12,
              color: colors.onPrimary.withValues(alpha: 0.85),
            ),
          ),
          if (user?.isDemo ?? false) ...<Widget>[
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: colors.onPrimary.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                strings.demoMode,
                style: TextStyle(fontSize: 10, color: colors.onPrimary),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
