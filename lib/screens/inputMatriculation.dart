import 'package:flutter/material.dart';
import 'package:merit_calculation/enums/muet_enum.dart';
import 'package:merit_calculation/screens/previousSPM.dart';
import 'package:merit_calculation/widgets/button_next.dart';
import 'package:merit_calculation/widgets/customAppBar.dart';
import 'package:merit_calculation/widgets/custom_background.dart';
import 'package:merit_calculation/widgets/dropdown_cgpa.dart';
import 'package:merit_calculation/widgets/dropdown_curricular.dart';
import 'package:merit_calculation/widgets/dropdown_muet.dart';
import 'package:merit_calculation/widgets/dropdown_programme.dart';
import '../data/academic_programme_data.dart';
import '../data/subject_data.dart';
import '../enums/qualification_enum.dart';
import '../enums/university_grade_enum.dart';
import '../models/qualification_input_model.dart';
import '../utils/appColors.dart';
import '../utils/page_transition.dart';
import '../widgets/button_add_subject.dart';
import '../widgets/dropdown_grade.dart';
import '../widgets/dropdown_subjects.dart';
import '../widgets/step_indicator.dart';
import '../utils/input_validator.dart';
import '../widgets/custom_popup.dart';
import '../utils/subject_mapper.dart';

class InputMatriculation extends StatefulWidget {
  const InputMatriculation({super.key});

  @override
  State<InputMatriculation> createState() => _InputMatriculationState();
}

class _InputMatriculationState extends State<InputMatriculation> {
  double? selectedCgpa;
  double? selectedCurricular;
  String? selectedProgramme;
  MuetBand? selectedMuet;
  List<String?> selectedSubjects = [null, null, null, null];
  List<UniversityGrade?> subjectGrades = [null, null, null, null];

  void addSubject() {
    setState(() {
      selectedSubjects.add(null);
      subjectGrades.add(null);
    });
  }

  Map<String, String> getAvailableSubjects(String? currentSubject) {
    return SubjectMapper.getAvailableSubjects(
      SubjectData.matriculation,
      selectedSubjects,
      currentSubject: currentSubject,
    );
  }

  bool validateInput() {
    // Academic stream
    if (!InputValidator.isSelected(selectedProgramme)) {
      CustomPopup.showValidationError(
        context,
        'Please select your academic stream.',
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

    // Subjects and grades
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
      4,
    )) {
      CustomPopup.showValidationError(
        context,
        'Please enter at least four subjects and their grades.',
      );
      return false;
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

  Map<String, UniversityGrade> collectSubjects() {
    return SubjectMapper.collectSubjects<UniversityGrade>(
      selectedSubjects,
      subjectGrades,
    );
  }

  void proceedToPreviousSPM() {
    if (!validateInput()) {
      return;
    }

    final qualificationInput = QualificationInputModel(
      qualification: Qualification.matriculation,
      academicStream: selectedProgramme,
      institution: 'kpm',
      cgpa: selectedCgpa,
      muet: selectedMuet,
      curricularScore: selectedCurricular,
      universitySubjects: collectSubjects(),
    );

    PageTransition.navigate(
      context,
      PreviousSPM(
        qualification: 'Matriculation',
        qualificationInput: qualificationInput,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: const CustomAppbar(title: 'Matriculation Graduates'),
      bottomNavigationBar: ButtonNext(
        qualification: 'Matriculation',
        onPressed: proceedToPreviousSPM,
      ),
      body: CustomBackground(
        child: SafeArea(
          child: Column(
            children: [
              StepIndicator(
                currentStep: 1,
                firstStepTitle: 'Matriculation Details',
              ),
              const SizedBox(height: 16),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.only(
                      left: 18.0, right: 18.0, bottom: 18.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      DropdownProgramme(
                        title: 'ACADEMIC STREAM',
                        hintText: 'CHOOSE STREAM',
                        items: AcademicProgrammeData.matriculation,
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
                      const SizedBox(height: 20.0),
                      const Text(
                        'SUBJECTS',
                        style: TextStyle(
                          color: AppColors.backgroundButton,
                        ),
                      ),
                      const SizedBox(height: 7.0),
                      ...List.generate(
                        selectedSubjects.length,
                        (index) => buildSubjectRowMatrics(index),
                      ),
                      const SizedBox(height: 13.0),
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

  Widget buildSubjectRowMatrics(int index) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 7.0),
      child: Row(
        key: ValueKey(index),
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
          DropdownGrade<UniversityGrade>(
            items: UniversityGrade.values,
            value: subjectGrades[index],
            itemLabel: (grade) => grade.label,
            onChanged: (grade) {
              setState(() {
                subjectGrades[index] = grade;
              });
            },
          ),
        ],
      ),
    );
  }
}
