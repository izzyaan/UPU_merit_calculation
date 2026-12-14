import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class StepIndicator extends StatelessWidget {
  final int currentStep;
  final String firstStepTitle;
  final String secondStepTitle;

  const StepIndicator({
    super.key,
    required this.currentStep,
    required this.firstStepTitle,
    this.secondStepTitle = 'SPM Results',
  });

  static const activeColor = Color(0xFF9225C4);
  static const inactiveColor = Color(0xFFCDA5E9);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        children: [
          Text(
            'Step $currentStep of 2',
            style: GoogleFonts.poppins(
              fontSize: 16,
              color: const Color(0xFF914BC6),
            ),
          ),
          const SizedBox(height: 7),
          TweenAnimationBuilder<double>(
            tween: Tween<double>(
              begin: currentStep == 2 ? 0.5 : 0.0,
              end: currentStep / 2,
            ),
            duration: const Duration(milliseconds: 800),
            curve: Curves.easeInOutCubic,
            builder: (context, value, child) {
              return ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: LinearProgressIndicator(
                  value: value,
                  minHeight: 9,
                  backgroundColor: inactiveColor,
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    Color(0xFF8808BA),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              const Spacer(),
              buildStepCircle(1),
              Expanded(
                flex: 2,
                child: Container(
                  height: 3,
                  color: currentStep == 2 ? activeColor : inactiveColor,
                ),
              ),
              buildStepCircle(2),
              const Spacer(),
            ],
          ),
          const SizedBox(height: 3),
          Row(
            children: [
              Expanded(
                child: buildStepLabel(firstStepTitle, 1),
              ),
              Expanded(
                child: buildStepLabel(secondStepTitle, 2),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildStepCircle(int step) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: currentStep >= step ? activeColor : inactiveColor,
      ),
      alignment: Alignment.center,
      child: Text(
        '$step',
        style: GoogleFonts.poppins(
          color: Colors.white,
          fontSize: 13,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget buildStepLabel(String title, int step) {
    return Text(
      title,
      textAlign: TextAlign.center,
      style: GoogleFonts.poppins(
        fontSize: 12,
        color: currentStep == step
            ? const Color(0xFF310764)
            : const Color(0xFF77628F),
        fontWeight: currentStep == step ? FontWeight.w600 : FontWeight.normal,
      ),
    );
  }
}
