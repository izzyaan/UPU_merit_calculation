import 'package:flutter/material.dart';
import 'package:merit_calculation/enums/muet_enum.dart';
import 'package:merit_calculation/screens/previousSPM.dart';
import 'package:merit_calculation/widgets/button_next.dart';
import 'package:merit_calculation/widgets/customAppBar.dart';
import 'package:merit_calculation/widgets/custom_background.dart';
import 'package:merit_calculation/widgets/dropdown_curricular.dart';
import 'package:merit_calculation/widgets/dropdown_grade.dart';
import 'package:merit_calculation/widgets/dropdown_muet.dart';
import 'package:merit_calculation/widgets/dropdown_subjects.dart';
import '../data/subject_data.dart';
import '../enums/qualification_enum.dart';
import '../enums/stam_grade_enum.dart';
import '../models/qualification_input_model.dart';
import '../utils/appColors.dart';
import '../utils/page_transition.dart';
import '../widgets/step_indicator.dart';
import '../utils/input_validator.dart';
import '../widgets/custom_popup.dart';
import '../utils/subject_mapper.dart';

class InputSTAM extends StatefulWidget {
  const InputSTAM({super.key});

  @override
  State<InputSTAM> createState() => _InputSTAMState();
}

class _InputSTAMState extends State<InputSTAM> {
  StamGrade? overallGrade;
  MuetBand? selectedMuet;
  double? selectedCurricular;

  final Map<String, StamGrade?> subjectGrades = {
    for (final subject in SubjectData.stam.keys) subject: null,
  };

  bool validateInput() {
    // Overall STAM grade
    if (!InputValidator.isSelected(overallGrade)) {
      CustomPopup.showValidationError(
        context,
        'Please select your overall STAM grade.',
      );
      return false;
    }

    // MUET band
    if (!InputValidator.isSelected(selectedMuet)) {
      CustomPopup.showValidationError(
        context,
        'Please select your MUET band.',
      );
      return false;
    }

    // Individual STAM subject grades
    for (final subject in subjectGrades.entries) {
      if (!InputValidator.isSelected(subject.value)) {
        final subjectName = SubjectData.stam[subject.key] ?? subject.key;

        CustomPopup.showValidationError(
          context,
          'Please select your grade for $subjectName.',
        );
        return false;
      }
    }

    // Co-curricular score
    if (!InputValidator.isValidCurricular(selectedCurricular)) {
      CustomPopup.showValidationError(
        context,
        'Please select a valid co-curricular score.',
      );
      return false;
    }

    return true;
  }

  Map<String, StamGrade> collectSubjects() {
    return SubjectMapper.collectFixedSubjects<StamGrade>(subjectGrades);
  }

  void proceedToPreviousSPM() {
    if (!validateInput()) {
      return;
    }

    final qualificationInput = QualificationInputModel(
      qualification: Qualification.stam,
      stamOverallGrade: overallGrade,
      stamSubjects: collectSubjects(),
      muet: selectedMuet,
      curricularScore: selectedCurricular,
    );

    PageTransition.navigate(
      context,
      PreviousSPM(
        qualification: 'STAM',
        qualificationInput: qualificationInput,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: const CustomAppbar(title: 'STAM Graduates'),
      bottomNavigationBar: ButtonNext(
        qualification: 'STAM',
        onPressed: proceedToPreviousSPM,
      ),
      body: CustomBackground(
        child: SafeArea(
          child: Column(
            children: [
              StepIndicator(
                currentStep: 1,
                firstStepTitle: 'STAM Details',
              ),
              const SizedBox(height: 16),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.only(
                      left: 18.0, right: 18.0, bottom: 18.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'OVERALL STAM GRADE',
                        style: TextStyle(
                          color: AppColors.backgroundButton,
                        ),
                      ),
                      const SizedBox(height: 7.0),
                      DropdownGrade<StamGrade>(
                        width: double.infinity,
                        items: StamGrade.values,
                        value: overallGrade,
                        itemLabel: (grade) => grade.label,
                        onChanged: (grade) {
                          setState(() {
                            overallGrade = grade;
                          });
                        },
                      ),
                      SizedBox(height: 20.0),
                      DropdownMuet(
                        value: selectedMuet,
                        onChanged: (band) {
                          setState(() {
                            selectedMuet = band;
                          });
                        },
                      ),
                      SizedBox(height: 20.0),
                      const Text(
                        'STAM SUBJECTS',
                        style: TextStyle(color: AppColors.backgroundButton),
                      ),
                      SizedBox(height: 7.0),
                      ...SubjectData.stam.entries.map(
                        (subject) => buildSubjectRowStam(
                          subject.key,
                          subject.value,
                        ),
                      ),
                      const SizedBox(height: 20.0),
                      DropdownCurricular(
                        value: selectedCurricular,
                        onChanged: (score) {
                          setState(() {
                            selectedCurricular = score;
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

  // Reusable subject and grade row
  Widget buildSubjectRowStam(
    String subjectId,
    String subjectName,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 7.0),
      child: Row(
        key: ValueKey(subjectId),
        children: [
          Expanded(
            child: DropdownSubjects(
              items: {
                subjectId: subjectName,
              },
              value: subjectId,
              onChanged: null,
            ),
          ),
          const SizedBox(width: 8.0),
          DropdownGrade<StamGrade>(
            width: 140.0,
            items: StamGrade.values,
            value: subjectGrades[subjectId],
            itemLabel: (grade) => grade.label,
            onChanged: (grade) {
              setState(() {
                subjectGrades[subjectId] = grade;
              });
            },
          ),
        ],
      ),
    );
  }
}
