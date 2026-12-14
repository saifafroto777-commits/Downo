import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../Model/medicine.dart';
import '../../../View Model/Cubit/cart_cubit.dart';
import '../../../View Model/Util/app_colors.dart';
import '../../../View Model/Util/app_strings.dart';
import '../../widgets/primary_button.dart';
import 'components/availability_note.dart';
import 'components/details_description.dart';
import 'components/details_image_block.dart';
import 'components/details_summary.dart';

/// تفاصيل الدواء: الصورة، الاسم، السعر، الوصف، وحالة التوفر.
class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key, required this.medicine});

  final Medicine medicine;

  void _addToCart(BuildContext context) {
    final AppStrings strings = AppStrings.of(context);
    context.read<CartCubit>().add(medicine);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(strings.addedToCart)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppStrings strings = AppStrings.of(context);
    final AppPalette colors = AppPalette.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(strings.details),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              DetailsImageBlock(medicine: medicine),
              const SizedBox(height: 18),
              DetailsSummary(medicine: medicine),
              const SizedBox(height: 18),
              DetailsDescription(medicine: medicine),
              if (!medicine.isAvailable) ...<Widget>[
                const SizedBox(height: 14),
                const AvailabilityNote(),
              ],
              if (medicine.isAvailable) ...<Widget>[
                const SizedBox(height: 22),
                PrimaryButton(
                  label: strings.addToCart,
                  icon: Icons.shopping_cart_outlined,
                  onPressed: () => _addToCart(context),
                ),
              ],
              const SizedBox(height: 10),
              Center(
                child: Text(
                  medicine.isAvailable
                      ? strings.available
                      : strings.outOfStock,
                  style: TextStyle(fontSize: 11, color: colors.textMuted),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
