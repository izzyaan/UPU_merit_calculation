import 'package:flutter/material.dart';
import '../utils/appColors.dart';

class DropdownGrade<T> extends StatelessWidget {
  final List<T> items;
  final T? value;
  final String Function(T) itemLabel;
  final ValueChanged<T?> onChanged;
  final double width;

  const DropdownGrade({
    super.key,
    required this.items,
    required this.value,
    required this.itemLabel,
    required this.onChanged,
    this.width = 105.0,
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
      child: DropdownButton<T>(
        value: value,
        isExpanded: true,
        underline: const SizedBox(),
        icon: const Icon(
          Icons.arrow_drop_down,
          color: Colors.white,
        ),
        hint: const Padding(
          padding: EdgeInsets.only(left: 11.0),
          child: Text(
            'Grade',
            style: TextStyle(
              color: Colors.white,
              fontSize: 13.0,
            ),
          ),
        ),
        selectedItemBuilder: (context) {
          return items.map((item) {
            return Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(left: 11.0),
                child: Text(
                  itemLabel(item),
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
        items: items.map((item) {
          return DropdownMenuItem<T>(
            value: item,
            child: Text(
              itemLabel(item),
              style: const TextStyle(fontSize: 13.0),
            ),
          );
        }).toList(),
        onChanged: onChanged,
      ),
    );
  }
}
