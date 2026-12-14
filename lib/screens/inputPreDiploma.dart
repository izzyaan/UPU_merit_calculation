import 'package:flutter/material.dart';
import 'package:merit_calculation/screens/previousSPM.dart';
import 'package:merit_calculation/widgets/button_next.dart';
import 'package:merit_calculation/widgets/customAppBar.dart';
import 'package:merit_calculation/widgets/custom_background.dart';
import 'package:merit_calculation/widgets/dropdown_cgpa.dart';
import 'package:merit_calculation/widgets/dropdown_programme.dart';
import '../data/academic_programme_data.dart';
import '../enums/qualification_enum.dart';
import '../models/qualification_input_model.dart';
import '../utils/page_transition.dart';
import '../widgets/dropdown_status.dart';
import '../widgets/step_indicator.dart';
import '../utils/input_validator.dart';
import '../widgets/custom_popup.dart';

class InputPreDiploma extends StatefulWidget {
  const InputPreDiploma({super.key});

  @override
  State<InputPreDiploma> createState() => _InputPreDiplomaState();
}

class _InputPreDiplomaState extends State<InputPreDiploma> {
  double? selectedCgpa;
  String? selectedProgramme;
  bool? selectedStatus;

  bool validateInput() {
    // Pre-Diploma programme
    if (!InputValidator.isSelected(selectedProgramme)) {
      CustomPopup.showValidationError(
        context,
        'Please select your Pre-Diploma programme.',
      );
      return false;
    }

    // CGPA
    if (!InputValidator.isValidCgpa(selectedCgpa)) {
      CustomPopup.showValidationError(
        context,
        'Please select a valid CGPA.',
      );
      return false;
    }

    // LNT status
    if (!InputValidator.isSelected(selectedStatus)) {
      CustomPopup.showValidationError(
        context,
        'Please select your LNT status.',
      );
      return false;
    }

    return true;
  }

  void proceedToPreviousSPM() {
    if (!validateInput()) {
      return;
    }

    final qualificationInput = QualificationInputModel(
      qualification: Qualification.preDiploma,
      programme: selectedProgramme,
      institution: 'uitm',
      cgpa: selectedCgpa,
      lntStatus: selectedStatus,
    );

    PageTransition.navigate(
      context,
      PreviousSPM(
        qualification: 'Pre-Diploma',
        qualificationInput: qualificationInput,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: const CustomAppbar(title: 'Pre-Diploma Graduates'),
      bottomNavigationBar: ButtonNext(
        qualification: 'Pre-Diploma',
        onPressed: proceedToPreviousSPM,
      ),
      body: CustomBackground(
        child: SafeArea(
          child: Column(
            children: [
              const StepIndicator(
                currentStep: 1,
                firstStepTitle: 'Pre-Diploma Details',
              ),
              const SizedBox(height: 16),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.only(
                      left: 18.0, right: 18.0, bottom: 18.0),
                  child: Column(
                    children: [
                      DropdownProgramme(
                        items: AcademicProgrammeData.preDiploma,
                        value: selectedProgramme,
                        onChanged: (programme) {
                          setState(() {
                            selectedProgramme = programme;
                          });
                        },
                      ),
                      const SizedBox(height: 20.0),
                      DropdownCgpa(
                        value: selectedCgpa,
                        onChanged: (cgpa) {
                          setState(() {
                            selectedCgpa = cgpa;
                          });
                        },
                      ),
                      const SizedBox(height: 20.0),
                      DropdownStatus(
                        value: selectedStatus,
                        onChanged: (status) {
                          setState(() {
                            selectedStatus = status;
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
