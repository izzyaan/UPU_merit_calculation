import 'package:flutter/material.dart';
import 'package:merit_calculation/widgets/dropdown_curricular.dart';
import 'package:merit_calculation/widgets/dropdown_muet.dart';
import 'package:merit_calculation/widgets/dropdown_programme.dart';
import '../enums/stpm_grade_enum.dart';
import '../enums/muet_enum.dart';
import '../utils/appColors.dart';
import '../widgets/customAppBar.dart';
import '../widgets/custom_background.dart';
import '../widgets/dropdown_cgpa.dart';
import '../widgets/dropdown_subjects.dart';
import '../widgets/dropdown_grade.dart';
import '../widgets/step_indicator.dart';
import '../widgets/button_next.dart';
import '../widgets/button_add_subject.dart';
import '../data/subject_data.dart';
import '../data/academic_programme_data.dart';
import '../enums/qualification_enum.dart';
import '../models/qualification_input_model.dart';
import '../utils/page_transition.dart';
import 'previousSPM.dart';
import '../utils/input_validator.dart';
import '../widgets/custom_popup.dart';
import '../utils/subject_mapper.dart';

class InputSTPM extends StatefulWidget {
  const InputSTPM({super.key});

  @override
  State<InputSTPM> createState() => _InputSTPMState();
}

class _InputSTPMState extends State<InputSTPM> {
  String? selectedStream;
  double? selectedCgpa;
  MuetBand? selectedMuet;
  double? selectedCurricular;
  StpmGrade? generalStudiesGrade;
  List<String?> selectedSubjects = [null, null, null];
  List<StpmGrade?> subjectGrades = [null, null, null];

  void addSubject() {
    if (selectedSubjects.length >= 4) return;

    setState(() {
      selectedSubjects.add(null);
      subjectGrades.add(null);
    });
  }

  Map<String, String> getAvailableSubjects(String? currentSubject) {
    return SubjectMapper.getAvailableSubjects(
      SubjectData.stpm,
      selectedSubjects,
      currentSubject: currentSubject,
      excludedSubjects: const ['general_studies'],
    );
  }

  bool validateInput() {
    if (!InputValidator.isSelected(selectedStream)) {
      CustomPopup.showValidationError(
        context,
        'Please select your academic stream.',
      );
      return false;
    }

    if (!InputValidator.isValidCgpa(selectedCgpa)) {
      CustomPopup.showValidationError(
        context,
        'Please select a valid CGPA.',
      );
      return false;
    }

    if (!InputValidator.isSelected(selectedMuet)) {
      CustomPopup.showValidationError(
        context,
        'Please select your MUET band.',
      );
      return false;
    }

    if (!InputValidator.isSelected(generalStudiesGrade)) {
      CustomPopup.showValidationError(
        context,
        'Please select your General Studies grade.',
      );
      return false;
    }

    if (!InputValidator.hasCompleteSubjectPairs(
      selectedSubjects,
      subjectGrades,
    )) {
      CustomPopup.showValidationError(
        context,
        'Please complete each selected subject and its grade.',
      );
      return false;
    }

    if (InputValidator.hasDuplicateSubjects(selectedSubjects)) {
      CustomPopup.showValidationError(
        context,
        'Please remove duplicate subjects.',
      );
      return false;
    }

    if (!InputValidator.hasMinimumSubjects(
      selectedSubjects,
      subjectGrades,
      3,
    )) {
      CustomPopup.showValidationError(
        context,
        'Please enter at least three subjects '
        'besides General Studies.',
      );
      return false;
    }

    if (!InputValidator.isValidCurricular(selectedCurricular)) {
      CustomPopup.showValidationError(
        context,
        'Please select a valid co-curricular score.',
      );
      return false;
    }

    return true;
  }

  Map<String, StpmGrade> collectSubjects() {
    return {
      'general_studies': generalStudiesGrade!,
      ...SubjectMapper.collectSubjects<StpmGrade>(
        selectedSubjects,
        subjectGrades,
      ),
    };
  }

  void proceedToPreviousSPM() {
    if (!validateInput()) {
      return;
    }

    final qualificationInput = QualificationInputModel(
      qualification: Qualification.stpm,
      academicStream: selectedStream,
      cgpa: selectedCgpa,
      muet: selectedMuet,
      curricularScore: selectedCurricular,
      stpmSubjects: collectSubjects(),
    );

    PageTransition.navigate(
      context,
      PreviousSPM(
        qualification: 'STPM',
        qualificationInput: qualificationInput,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: const CustomAppbar(title: 'STPM Graduates'),
      bottomNavigationBar: ButtonNext(
        qualification: 'STPM',
        onPressed: proceedToPreviousSPM,
      ),
      body: CustomBackground(
        child: SafeArea(
          child: Column(
            children: [
              const StepIndicator(
                currentStep: 1,
                firstStepTitle: 'STPM Details',
              ),
              const SizedBox(height: 16),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.only(
                    left: 18,
                    right: 18,
                    bottom: 18,
                  ),
                  child: Column(
                    spacing: 7,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      DropdownProgramme(
                        title: 'ACADEMIC STREAM',
                        hintText: 'CHOOSE STREAM',
                        items: AcademicProgrammeData.stpm,
                        value: selectedStream,
                        onChanged: (stream) {
                          setState(() {
                            selectedStream = stream;
                          });
                        },
                      ),
                      DropdownCgpa(
                        value: selectedCgpa,
                        onChanged: (cgpa) {
                          setState(() {
                            selectedCgpa = cgpa;
                          });
                        },
                      ),
                      DropdownMuet(
                        value: selectedMuet,
                        onChanged: (band) {
                          setState(() {
                            selectedMuet = band;
                          });
                        },
                      ),
                      const Text(
                        'STPM SUBJECTS',
                        style: TextStyle(
                          color: AppColors.backgroundButton,
                        ),
                      ),
                      buildGeneralStudiesRow(),
                      ...List.generate(
                        selectedSubjects.length,
                        (index) => buildSubjectRow(index),
                      ),
                      const SizedBox(height: 4.0),
                      if (selectedSubjects.length < 4)
                        Align(
                          alignment: Alignment.centerRight,
                          child: ButtonAddSubject(
                            onPressed: selectedSubjects.contains(null) ||
                                    subjectGrades.contains(null) ||
                                    getAvailableSubjects(null).isEmpty
                                ? null
                                : addSubject,
                          ),
                        ),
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
  Widget buildSubjectRow(int index) {
    return Row(
      key: ValueKey(index),
      children: [
        Expanded(
          child: DropdownSubjects(
            hintText: 'CHOOSE SUBJECT',
            items: getAvailableSubjects(
              selectedSubjects[index],
            ),
            value: selectedSubjects[index],
            onChanged: (subject) {
              setState(() {
                selectedSubjects[index] = subject;
                subjectGrades[index] = null;
              });
            },
          ),
        ),
        const SizedBox(width: 8.0),
        DropdownGrade<StpmGrade>(
          items: StpmGrade.values,
          value: subjectGrades[index],
          itemLabel: (grade) => grade.label,
          onChanged: (grade) {
            setState(() {
              subjectGrades[index] = grade;
            });
          },
        ),
      ],
    );
  }

  Widget buildGeneralStudiesRow() {
    return Row(
      children: [
        const Expanded(
          child: DropdownSubjects(
            items: {
              'general_studies': 'General Studies',
            },
            value: 'general_studies',
            onChanged: null,
          ),
        ),
        const SizedBox(width: 8.0),
        DropdownGrade<StpmGrade>(
          items: StpmGrade.values,
          value: generalStudiesGrade,
          itemLabel: (grade) => grade.label,
          onChanged: (grade) {
            setState(() {
              generalStudiesGrade = grade;
            });
          },
        ),
      ],
    );
  }
}
