import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../Model/medicine.dart';
import '../../../View Model/Cubit/medicines_cubit.dart';
import '../../../View Model/Util/app_colors.dart';
import '../../../View Model/Util/app_strings.dart';
import '../../widgets/search_box.dart';
import '../details/details_screen.dart';
import '../search/search_screen.dart';
import 'components/available_medicine_row.dart';
import 'components/category_button.dart';
import 'components/home_banner.dart';
import 'components/home_drawer.dart';
import 'components/home_header.dart';
import 'components/missing_medicine_card.dart';
import 'components/section_header.dart';

/// الشاشة الرئيسية: بحث، بانر، أقسام، الناقص حاليًا، والمتوفر.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.onSelectTab});

  /// بتنده رقم التاب اللي المستخدم عايزه من القائمة الجانبية.
  final ValueChanged<int> onSelectTab;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  void _openSearch({
    MedicineCategory? category,
    bool missingOnly = false,
  }) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (BuildContext context) => SearchScreen(
          category: category,
          missingOnly: missingOnly,
        ),
      ),
    );
  }

  void _openDetails(Medicine medicine) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (BuildContext context) => DetailsScreen(medicine: medicine),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppStrings strings = AppStrings.of(context);
    final AppPalette colors = AppPalette.of(context);

    return Scaffold(
      key: _scaffoldKey,
      drawer: HomeDrawer(
        onOpenTab: (int index) {
          Navigator.of(context).pop();
          widget.onSelectTab(index);
        },
      ),
      body: SafeArea(
        child: BlocBuilder<MedicinesCubit, MedicinesState>(
          builder: (BuildContext context, MedicinesState state) {
            if (state.isLoading) {
              return Center(
                child: CircularProgressIndicator(color: colors.primary),
              );
            }

            final MedicinesCubit cubit = context.read<MedicinesCubit>();
            final List<Medicine> missing = cubit.missing;
            final List<Medicine> available = cubit.available;

            return ListView(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
              children: <Widget>[
                HomeHeader(
                  onMenu: () => _scaffoldKey.currentState?.openDrawer(),
                ),
                const SizedBox(height: 10),
                SearchBox(
                  readOnly: true,
                  onTap: () => _openSearch(),
                ),
                const SizedBox(height: 16),
                const HomeBanner(),
                const SizedBox(height: 18),
                SectionHeader(title: strings.categories),
                const SizedBox(height: 10),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: <Widget>[
                      for (final MedicineCategory category
                          in MedicineCategory.values) ...<Widget>[
                        CategoryButton(
                          category: category,
                          label: strings.category(category.name),
                          onTap: () => _openSearch(category: category),
                        ),
                        const SizedBox(width: 10),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                SectionHeader(
                  title: strings.currentlyMissing,
                  onViewAll: () => _openSearch(missingOnly: true),
                ),
                const SizedBox(height: 8),
                if (missing.isEmpty)
                  Text(
                    strings.noMissingNow,
                    style: TextStyle(fontSize: 13, color: colors.textMuted),
                  )
                else
                  SizedBox(
                    height: 196,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: missing.length,
                      separatorBuilder: (BuildContext context, int index) =>
                          const SizedBox(width: 12),
                      itemBuilder: (BuildContext context, int index) {
                        return MissingMedicineCard(
                          medicine: missing[index],
                          onTap: () => _openDetails(missing[index]),
                        );
                      },
                    ),
                  ),
                const SizedBox(height: 18),
                SectionHeader(title: strings.availableMedicines),
                const SizedBox(height: 8),
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: available.length,
                  separatorBuilder: (BuildContext context, int index) =>
                      const SizedBox(height: 10),
                  itemBuilder: (BuildContext context, int index) {
                    return AvailableMedicineRow(
                      medicine: available[index],
                      onTap: () => _openDetails(available[index]),
                    );
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
