import 'package:flutter/material.dart';
import '../utils/appColors.dart';

class DropdownCurricular extends StatelessWidget {
  final double? value;
  final ValueChanged<double?>? onChanged;

  const DropdownCurricular({
    super.key,
    this.value,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final List<double> curricularList = List.generate(
      1001,
      (index) => (1000 - index) / 100,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'CO-CURRICULAR SCORE (OUT OF 10)',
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
              return curricularList.map((score) {
                return Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 11.0),
                    child: Text(
                      score.toStringAsFixed(2),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13.0,
                      ),
                    ),
                  ),
                );
              }).toList();
            },
            items: curricularList.map((score) {
              return DropdownMenuItem<double>(
                value: score,
                child: Text(
                  score.toStringAsFixed(2),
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
