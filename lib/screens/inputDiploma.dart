import 'package:flutter/material.dart';
import 'package:merit_calculation/enums/muet_enum.dart';
import 'package:merit_calculation/screens/previousSPM.dart';
import 'package:merit_calculation/widgets/button_next.dart';
import 'package:merit_calculation/widgets/customAppBar.dart';
import 'package:merit_calculation/widgets/custom_background.dart';
import 'package:merit_calculation/widgets/dropdown_cgpa.dart';
import 'package:merit_calculation/widgets/dropdown_instituition.dart';
import 'package:merit_calculation/widgets/dropdown_muet.dart';
import 'package:merit_calculation/widgets/dropdown_programme.dart';
import '../data/academic_programme_data.dart';
import '../data/institution_data.dart';
import '../enums/qualification_enum.dart';
import '../models/qualification_input_model.dart';
import '../utils/page_transition.dart';
import '../widgets/step_indicator.dart';
import '../utils/input_validator.dart';
import '../widgets/custom_popup.dart';

class InputDiploma extends StatefulWidget {
  const InputDiploma({super.key});

  @override
  State<InputDiploma> createState() => _InputDiplomaState();
}

class _InputDiplomaState extends State<InputDiploma> {
  double? selectedCgpa;
  String? selectedProgramme;
  String? selectedInstitution;
  MuetBand? selectedMuet;

  bool validateInput() {
    // Institution
    if (!InputValidator.isSelected(selectedInstitution)) {
      CustomPopup.showValidationError(
        context,
        'Please select your institution.',
      );
      return false;
    }

    // Diploma programme
    if (!InputValidator.isSelected(selectedProgramme)) {
      CustomPopup.showValidationError(
        context,
        'Please select your Diploma programme.',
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

    // MUET
    if (!InputValidator.isSelected(selectedMuet)) {
      CustomPopup.showValidationError(
        context,
        'Please select your MUET band.',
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
      qualification: Qualification.diploma,
      programme: selectedProgramme,
      institution: selectedInstitution,
      cgpa: selectedCgpa,
      muet: selectedMuet,
    );

    PageTransition.navigate(
      context,
      PreviousSPM(
        qualification: 'Diploma',
        qualificationInput: qualificationInput,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: const CustomAppbar(title: 'Diploma Graduates'),
      bottomNavigationBar: ButtonNext(
        qualification: 'Diploma',
        onPressed: proceedToPreviousSPM,
      ),
      body: CustomBackground(
        child: SafeArea(
          child: Column(
            children: [
              const StepIndicator(
                currentStep: 1,
                firstStepTitle: 'Diploma Details',
              ),
              const SizedBox(height: 16),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.only(
                      left: 18.0, right: 18.0, bottom: 18.0),
                  child: Column(
                    children: [
                      DropdownInstitution(
                        items: InstitutionData.diploma,
                        value: selectedInstitution,
                        onChanged: (institution) {
                          setState(() {
                            selectedInstitution = institution;
                          });
                        },
                      ),
                      const SizedBox(height: 20.0),
                      DropdownProgramme(
                        items: AcademicProgrammeData.diploma,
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
                      DropdownMuet(
                        value: selectedMuet,
                        onChanged: (band) {
                          setState(() {
                            selectedMuet = band;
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
