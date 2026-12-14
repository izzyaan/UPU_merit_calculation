import 'package:flutter/material.dart';

import '../utils/appColors.dart';

class DropdownSTAM extends StatefulWidget {
  const DropdownSTAM({super.key});

  @override
  State<DropdownSTAM> createState() => _DropdownSTAMState();
}

class _DropdownSTAMState extends State<DropdownSTAM> {
  String? selectedSTAM;
  final List<String> _stam = [
    'A+',
    'A',
    'A-',
    'B+',
    'B',
    'C+',
    'C',
    'D',
    'E',
    'F'
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'OVERALL GRADE',
          style: TextStyle(color: AppColors.backgroundButton),
        ),
        Container(
          width: double.infinity,
          height: 30.0,
          decoration: BoxDecoration(
            gradient: AppColors.gradientButton,
            borderRadius: BorderRadius.circular(10),
          ),
          child: DropdownButton<String>(
            isExpanded: true,
            underline: SizedBox(),
            hint: Padding(
              padding: const EdgeInsets.only(left: 11.0, top: 5.0, bottom: 5.0),
              child: const Text(
                'MUMTAZ',
                style: TextStyle(color: Colors.white, fontSize: 13.0),
              ),
            ),
            items: _stam.map((String stam) {
              return DropdownMenuItem<String>(
                value: stam,
                child: Text(stam),
              );
            }).toList(),
            onChanged: (value) {
              setState(() {
                selectedSTAM = value;
              });
            },
          ),
        ),
      ],
    );
  }
}
