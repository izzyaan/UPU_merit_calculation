import 'package:flutter/material.dart';
import '../utils/appColors.dart';

class DropdownProgramme extends StatelessWidget {
  final String title;
  final String hintText;
  final Map<String, String> items;
  final String? value;
  final ValueChanged<String?>? onChanged;

  const DropdownProgramme({
    super.key,
    this.title = 'PROGRAMME',
    this.hintText = 'CHOOSE PROGRAMME',
    this.items = const {},
    this.value,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: AppColors.backgroundButton,
          ),
        ),
        const SizedBox(height: 7.0),
        Container(
          width: double.infinity,
          height: 30.0,
          decoration: BoxDecoration(
            gradient: AppColors.gradientButton,
            borderRadius: BorderRadius.circular(10),
          ),
          child: DropdownButton<String>(
            value: value,
            isExpanded: true,
            underline: const SizedBox(),
            menuMaxHeight: 300.0,
            icon: const Icon(
              Icons.arrow_drop_down,
              color: Colors.white,
            ),
            hint: Padding(
              padding: const EdgeInsets.only(left: 11.0),
              child: Text(
                hintText,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13.0,
                ),
              ),
            ),
            selectedItemBuilder: (context) {
              return items.entries.map((programme) {
                return Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 11.0),
                    child: Text(
                      programme.value,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13.0,
                      ),
                    ),
                  ),
                );
              }).toList();
            },
            items: items.entries.map((programme) {
              return DropdownMenuItem<String>(
                value: programme.key,
                child: Text(
                  programme.value,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13.0,
                  ),
                ),
              );
            }).toList(),
            onChanged: items.isEmpty ? null : onChanged,
          ),
        ),
      ],
    );
  }
}
