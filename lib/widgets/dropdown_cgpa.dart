import 'package:flutter/material.dart';
import '../utils/appColors.dart';

class DropdownCgpa extends StatelessWidget {
  final double? value;
  final ValueChanged<double?>? onChanged;

  const DropdownCgpa({
    super.key,
    this.value,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final List<double> cgpaList = List.generate(
      401,
      (index) => (400 - index) / 100,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'CGPA',
          style: TextStyle(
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
          child: DropdownButton<double>(
            value: value,
            isExpanded: true,
            underline: const SizedBox(),
            menuMaxHeight: 300.0,
            icon: const Icon(
              Icons.arrow_drop_down,
              color: Colors.white,
            ),
            hint: const Padding(
              padding: EdgeInsets.only(left: 11.0),
              child: Text(
                'CHOOSE SCORE',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 13.0,
                ),
              ),
            ),
            selectedItemBuilder: (context) {
              return cgpaList.map((cgpa) {
                return Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 11.0),
                    child: Text(
                      cgpa.toStringAsFixed(2),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13.0,
                      ),
                    ),
                  ),
                );
              }).toList();
            },
            items: cgpaList.map((cgpa) {
              return DropdownMenuItem<double>(
                value: cgpa,
                child: Text(
                  cgpa.toStringAsFixed(2),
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
