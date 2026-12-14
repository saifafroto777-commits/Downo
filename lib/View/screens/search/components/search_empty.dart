import 'package:flutter/material.dart';

import '../../../../View Model/Util/app_strings.dart';
import '../../../widgets/empty_state.dart';

/// الشكل اللي بيظهر لما البحث ميجيبش نتيجة.
class SearchEmpty extends StatelessWidget {
  const SearchEmpty({super.key});

  @override
  Widget build(BuildContext context) {
    final AppStrings strings = AppStrings.of(context);
    return EmptyState(
      icon: Icons.search_off,
      title: strings.noResults,
      hint: strings.searchHint,
    );
  }
}
