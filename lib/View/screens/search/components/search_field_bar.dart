import 'package:flutter/material.dart';

import '../../../widgets/search_box.dart';

/// خانة البحث مع زرار الرجوع.
class SearchFieldBar extends StatelessWidget {
  const SearchFieldBar({
    super.key,
    required this.controller,
    required this.onChanged,
    required this.onBack,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        IconButton(
          onPressed: onBack,
          icon: const Icon(Icons.arrow_back),
        ),
        Expanded(
          child: SearchBox(
            controller: controller,
            onChanged: onChanged,
            autofocus: true,
          ),
        ),
      ],
    );
  }
}
