import 'package:flutter/material.dart';
import '../enums/muet_enum.dart';
import '../utils/appColors.dart';

class DropdownMuet extends StatelessWidget {
  final MuetBand? value;
  final ValueChanged<MuetBand?>? onChanged;

  const DropdownMuet({
    super.key,
    this.value,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'MUET BAND',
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
          child: DropdownButton<MuetBand>(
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
                'CHOOSE BAND',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 13.0,
                ),
              ),
            ),
            selectedItemBuilder: (context) {
              return MuetBand.values.map((band) {
                return Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 11.0),
                    child: Text(
                      band.label,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13.0,
                      ),
                    ),
                  ),
                );
              }).toList();
            },
            items: MuetBand.values.map((band) {
              return DropdownMenuItem<MuetBand>(
                value: band,
                child: Text(
                  band.label,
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
