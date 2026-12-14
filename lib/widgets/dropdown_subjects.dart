import 'package:flutter/material.dart';
import '../utils/appColors.dart';

class DropdownSubjects extends StatelessWidget {
  final String hintText;
  final Map<String, String> items;
  final String? value;
  final ValueChanged<String?>? onChanged;
  final double width;
  final bool showArrow;

  const DropdownSubjects({
    super.key,
    this.hintText = 'CHOOSE SUBJECT',
    this.items = const {},
    this.value,
    this.onChanged,
    this.width = 260.0,
    this.showArrow = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: 30.0,
      decoration: BoxDecoration(
        gradient: AppColors.gradientButton,
        borderRadius: BorderRadius.circular(10),
      ),
      child: DropdownButton<String>(
        value: value,
        isExpanded: true,
        underline: const SizedBox(),
        icon: showArrow
            ? const Icon(
                Icons.arrow_drop_down,
                color: Colors.white,
              )
            : const SizedBox.shrink(),
        hint: Padding(
          padding: const EdgeInsets.only(left: 11.0),
          child: Text(
            hintText,
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
            style: const TextStyle(
              fontSize: 13,
              color: Colors.white,
            ),
          ),
        ),
        selectedItemBuilder: (context) {
          return items.entries.map((subject) {
            return Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(left: 11.0),
                child: Text(
                  subject.value,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.white,
                  ),
                ),
              ),
            );
          }).toList();
        },
        items: items.entries.map((subject) {
          return DropdownMenuItem<String>(
            value: subject.key,
            child: Text(
              subject.value,
              style: const TextStyle(fontSize: 13),
            ),
          );
        }).toList(),
        onChanged: onChanged,
      ),
    );
  }
}
