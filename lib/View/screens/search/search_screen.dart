import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../Model/medicine.dart';
import '../../../View Model/Cubit/medicines_cubit.dart';
import '../../../View Model/Util/app_colors.dart';
import '../../../View Model/Util/app_strings.dart';
import '../../widgets/medicine_tile.dart';
import '../details/details_screen.dart';
import 'components/search_empty.dart';
import 'components/search_field_bar.dart';

/// البحث بالاسم وعرض النتايج وحالة التوفر.
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key, this.category, this.missingOnly = false});

  /// لو جاي من قسم، بنعرض أدوية القسم بس.
  final MedicineCategory? category;

  /// لو جاي من "الأدوية الناقصة"، بنعرض الناقص بس.
  final bool missingOnly;

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<Medicine> _results(MedicinesCubit cubit) {
    List<Medicine> base;
    if (widget.category != null) {
      base = cubit.byCategory(widget.category!);
    } else if (widget.missingOnly) {
      base = cubit.missing;
    } else {
      base = cubit.state.medicines;
    }

    if (_query.trim().isEmpty) {
      return base;
    }

    // بنفلتر القايمة اللي عندنا بنفس منطق البحث
    final String text = _query.trim().toLowerCase();
    final List<Medicine> filtered = <Medicine>[];
    for (final Medicine medicine in base) {
      if (medicine.nameAr.toLowerCase().contains(text) ||
          medicine.nameEn.toLowerCase().contains(text)) {
        filtered.add(medicine);
      }
    }
    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    final AppStrings strings = AppStrings.of(context);
    final AppPalette colors = AppPalette.of(context);

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          widget.category != null
              ? strings.category(widget.category!.name)
              : strings.searchTitle,
        ),
      ),
      body: SafeArea(
        child: Column(
          children: <Widget>[
            SearchFieldBar(
              controller: _controller,
              onChanged: (String value) {
                setState(() {
                  _query = value;
                });
              },
              onBack: () => Navigator.of(context).pop(),
            ),
            BlocBuilder<MedicinesCubit, MedicinesState>(
              builder: (BuildContext context, MedicinesState state) {
                final List<Medicine> results =
                    _results(context.read<MedicinesCubit>());

                if (results.isEmpty) {
                  return const Expanded(child: SearchEmpty());
                }

                return Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 4, 20, 8),
                        child: Text(
                          strings.results(results.length),
                          style: TextStyle(
                            fontSize: 12,
                            color: colors.textMuted,
                          ),
                        ),
                      ),
                      Expanded(
                        child: ListView.separated(
                          padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                          itemCount: results.length,
                          separatorBuilder: (BuildContext context, int index) =>
                              const SizedBox(height: 10),
                          itemBuilder: (BuildContext context, int index) {
                            final Medicine medicine = results[index];
                            return MedicineTile(
                              medicine: medicine,
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (BuildContext context) =>
                                        DetailsScreen(medicine: medicine),
                                  ),
                                );
                              },
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
