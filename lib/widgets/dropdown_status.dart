import 'package:flutter/material.dart';
import '../utils/appColors.dart';

class DropdownStatus extends StatelessWidget {
  final bool? value;
  final ValueChanged<bool?>? onChanged;

  const DropdownStatus({
    super.key,
    this.value,
    this.onChanged,
  });

  static const Map<bool, String> statusList = {
    true: 'Lulus Naik Taraf (LNT)',
    false: 'Tidak Lulus Naik Taraf',
  };

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'LULUS NAIK TARAF (LNT) STATUS',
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
          child: DropdownButton<bool>(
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
                'CHOOSE STATUS',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 13.0,
                ),
              ),
            ),
            selectedItemBuilder: (context) {
              return statusList.entries.map((status) {
                return Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 11.0),
                    child: Text(
                      status.value,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13.0,
                      ),
                    ),
                  ),
                );
              }).toList();
            },
            items: statusList.entries.map((status) {
              return DropdownMenuItem<bool>(
                value: status.key,
                child: Text(
                  status.value,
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
