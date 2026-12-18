import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../util/countries.dart';

/// 국적 고르기(선택). 고르면 바로 저장하도록 onChanged 로 알린다.
class CountryPicker extends StatelessWidget {
  const CountryPicker({super.key, required this.value, required this.onChanged});
  final String? value;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final en = context.isEn;
    return DropdownButtonFormField<String>(
      initialValue: countries.containsKey(value) ? value : null,
      isExpanded: true,
      decoration: InputDecoration(labelText: context.l10n.countryLabel, isDense: true),
      items: [
        for (final e in countries.entries)
          DropdownMenuItem(value: e.key, child: Text('${flagOf(e.key)}  ${en ? e.value.$2 : e.value.$1}')),
      ],
      onChanged: (v) {
        if (v != null) onChanged(v);
      },
    );
  }
}
