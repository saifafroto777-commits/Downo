import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../View Model/Cubit/cart_cubit.dart';
import '../../../View Model/Util/app_colors.dart';
import '../../../View Model/Util/app_strings.dart';
import '../../widgets/empty_state.dart';
import 'components/cart_line_tile.dart';
import 'components/cart_summary.dart';

/// سلة المشتريات.
class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  void _checkout(BuildContext context) {
    final AppStrings strings = AppStrings.of(context);
    context.read<CartCubit>().clear();
    showDialog<void>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: Text(strings.orderPlaced),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(strings.ok),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppStrings strings = AppStrings.of(context);
    final AppPalette colors = AppPalette.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(strings.cart)),
      body: SafeArea(
        child: BlocBuilder<CartCubit, CartState>(
          builder: (BuildContext context, CartState cart) {
            if (cart.isEmpty) {
              return EmptyState(
                icon: Icons.shopping_cart_outlined,
                title: strings.cartEmpty,
                hint: strings.cartEmptyHint,
              );
            }

            return Column(
              children: <Widget>[
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                    itemCount: cart.lines.length,
                    separatorBuilder: (BuildContext context, int index) =>
                        const SizedBox(height: 12),
                    itemBuilder: (BuildContext context, int index) {
                      final String id = cart.lines[index].medicine.id;
                      return CartLineTile(
                        line: cart.lines[index],
                        onIncrease: () =>
                            context.read<CartCubit>().increase(id),
                        onDecrease: () =>
                            context.read<CartCubit>().decrease(id),
                        onRemove: () => context.read<CartCubit>().remove(id),
                      );
                    },
                  ),
                ),
                CartSummary(
                  total: cart.total,
                  count: cart.count,
                  onCheckout: () => _checkout(context),
                ),
                Container(height: 1, color: colors.border),
              ],
            );
          },
        ),
      ),
    );
  }
}
