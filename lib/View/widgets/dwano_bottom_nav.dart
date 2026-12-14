import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../View Model/Cubit/cart_cubit.dart';
import '../../View Model/Util/app_colors.dart';
import '../../View Model/Util/app_strings.dart';

/// شريط التنقل اللي تحت في الشاشات التلاتة.
class DwanoBottomNav extends StatelessWidget {
  const DwanoBottomNav({
    super.key,
    required this.index,
    required this.onSelect,
  });

  final int index;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final AppStrings strings = AppStrings.of(context);
    final AppPalette colors = AppPalette.of(context);

    return BlocBuilder<CartCubit, CartState>(
      builder: (BuildContext context, CartState cart) {
        return NavigationBar(
          selectedIndex: index,
          onDestinationSelected: onSelect,
          destinations: <Widget>[
            NavigationDestination(
              icon: const Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home, color: colors.primary),
              label: strings.home,
            ),
            NavigationDestination(
              icon: Badge(
                isLabelVisible: cart.count > 0,
                label: Text('${cart.count}'),
                child: const Icon(Icons.shopping_cart_outlined),
              ),
              selectedIcon: Icon(Icons.shopping_cart, color: colors.primary),
              label: strings.cart,
            ),
            NavigationDestination(
              icon: const Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person, color: colors.primary),
              label: strings.account,
            ),
          ],
        );
      },
    );
  }
}
