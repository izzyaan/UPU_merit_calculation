import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:merit_calculation/screens/inputDiploma.dart';
import 'package:merit_calculation/screens/inputFoundation.dart';
import 'package:merit_calculation/screens/inputMatriculation.dart';
import 'package:merit_calculation/screens/inputPreDiploma.dart';
import 'package:merit_calculation/screens/inputSTAM.dart';
import 'package:merit_calculation/screens/inputSTPM.dart';
import 'package:merit_calculation/utils/appColors.dart';
import 'package:merit_calculation/widgets/customAppBar.dart';
import 'package:merit_calculation/widgets/customButton.dart';
import 'package:merit_calculation/widgets/custom_background.dart';
import 'inputSPM.dart';

class ChooseQualification extends StatelessWidget {
  const ChooseQualification({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(80),
        child: Padding(
          padding: const EdgeInsets.only(
            top: 15,
            left: 18,
            right: 18,
          ),
          child: CustomAppbar(
            title: 'Merit Calculation',
            backButton: false,
          ),
        ),
      ),
      body: CustomBackground(
        isInputScreen: false,
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(18.0),
              child: Column(
                children: [
                  Image.asset(
                    'assets/images/chooseQualification.png',
                    width: 128.0,
                    height: 128.0,
                  ),
                  SizedBox(height: 5.0),
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.cardColor,
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 34.0, horizontal: 24.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            'Choose Qualification',
                            style: GoogleFonts.poppins(
                              color: AppColors.textPrimary,
                              fontSize: 20.0,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'Select your highest completed qualification.',
                            style: GoogleFonts.poppins(
                              color: AppColors.textPrimary,
                              fontSize: 10.0,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 27),
                          CustomButton(
                            text: 'SPM',
                            navigation: InputSPM(),
                          ),
                          const SizedBox(height: 6),
                          CustomButton(
                            text: 'STPM',
                            navigation: InputSTPM(),
                          ),
                          const SizedBox(height: 6),
                          CustomButton(
                            text: 'STAM',
                            navigation: InputSTAM(),
                          ),
                          const SizedBox(height: 6),
                          CustomButton(
                            text: 'Matriculation',
                            navigation: InputMatriculation(),
                          ),
                          const SizedBox(height: 6),
                          CustomButton(
                            text: 'Pre-Diploma',
                            navigation: InputPreDiploma(),
                          ),
                          const SizedBox(height: 6),
                          CustomButton(
                            text: 'Foundation',
                            navigation: InputFoundation(),
                          ),
                          const SizedBox(height: 6),
                          CustomButton(
                            text: 'Diploma',
                            navigation: InputDiploma(),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
