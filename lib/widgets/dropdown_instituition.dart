import 'package:flutter/material.dart';
import 'dropdown_programme.dart';

class DropdownInstitution extends StatelessWidget {
  final Map<String, String> items;
  final String? value;
  final ValueChanged<String?>? onChanged;

  const DropdownInstitution({
    super.key,
    this.items = const {},
    this.value,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownProgramme(
      title: 'INSTITUTION',
      hintText: 'CHOOSE INSTITUTION',
      items: items,
      value: value,
      onChanged: onChanged,
    );
  }
}
