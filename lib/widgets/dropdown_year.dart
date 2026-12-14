import 'package:flutter/material.dart';
import '../utils/appColors.dart';

class DropdownYear extends StatelessWidget {
  final int? value;
  final ValueChanged<int?>? onChanged;

  const DropdownYear({
    super.key,
    this.value,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final int currentYear = DateTime.now().year;

    final List<int> years = List.generate(
      currentYear - 2000 + 1,
      (index) => currentYear - index,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'EXAMINATION YEAR',
          style: TextStyle(
            color: AppColors.backgroundButton,
          ),
        ),
        Container(
          width: double.infinity,
          height: 30.0,
          decoration: BoxDecoration(
            gradient: AppColors.gradientButton,
            borderRadius: BorderRadius.circular(10),
          ),
          child: DropdownButton<int>(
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
                'CHOOSE YEAR',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 13.0,
                ),
              ),
            ),
            selectedItemBuilder: (context) {
              return years.map((year) {
                return Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 11.0),
                    child: Text(
                      year.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13.0,
                      ),
                    ),
                  ),
                );
              }).toList();
            },
            items: years.map((year) {
              return DropdownMenuItem<int>(
                value: year,
                child: Text(
                  year.toString(),
                  style: const TextStyle(
                    fontSize: 13.0,
                  ),
                ),
              );
            }).toList(),
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}
