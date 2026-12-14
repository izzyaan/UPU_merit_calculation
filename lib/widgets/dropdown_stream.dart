import 'package:flutter/material.dart';
import '../utils/appColors.dart';
import '../enums/spm_stream_enum.dart';

class DropdownStream extends StatelessWidget {
  final SpmStream? value;
  final ValueChanged<SpmStream?>? onChanged;

  const DropdownStream({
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
          'PLEASE SELECT AN ACADEMIC STREAM',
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
          child: DropdownButton<SpmStream>(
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
                'CHOOSE STREAM',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 13.0,
                ),
              ),
            ),
            selectedItemBuilder: (context) {
              return SpmStream.values.map((stream) {
                return Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 11.0),
                    child: Text(
                      stream.label,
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
            items: SpmStream.values.map((stream) {
              return DropdownMenuItem<SpmStream>(
                value: stream,
                child: Text(
                  stream.label,
                  style: const TextStyle(fontSize: 13.0),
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
