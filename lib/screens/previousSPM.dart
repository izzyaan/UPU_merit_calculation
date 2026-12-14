import 'package:merit_calculation/widgets/dropdown_curricular.dart';

import '../enums/qualification_enum.dart';
import 'assessment_flow.dart';
import 'package:flutter/material.dart';
import 'package:merit_calculation/utils/appColors.dart';
import 'package:merit_calculation/widgets/button_calculate.dart';
import 'package:merit_calculation/widgets/customAppBar.dart';
import 'package:merit_calculation/widgets/custom_background.dart';
import 'package:merit_calculation/widgets/dropdown_grade.dart';
import 'package:merit_calculation/widgets/dropdown_stream.dart';
import 'package:merit_calculation/widgets/dropdown_subjects.dart';
import 'package:merit_calculation/widgets/dropdown_year.dart';
import '../data/subject_data.dart';
import '../enums/spm_grade_enum.dart';
import '../enums/spm_stream_enum.dart';
import '../models/qualification_input_model.dart';
import '../models/spm_result_model.dart';
import '../widgets/button_add_subject.dart';
import '../widgets/step_indicator.dart';
import '../utils/input_validator.dart';
import '../utils/subject_mapper.dart';
import '../widgets/custom_popup.dart';

class PreviousSPM extends StatefulWidget {
  final String qualification;
  final QualificationInputModel? qualificationInput;
  const PreviousSPM(
      {super.key, required this.qualification, this.qualificationInput});

  @override
  State<PreviousSPM> createState() => _PreviousSPMState();
}

class _PreviousSPMState extends State<PreviousSPM> {
  SpmGrade? bahasaMelayuGrade;
  SpmGrade? englishGrade;
  SpmGrade? mathematicsGrade;
  SpmGrade? historyGrade;
  SpmStream? selectedStream;
  int? selectedYear;
  double? curricularScore;
  bool get isPreDiploma =>
      widget.qualificationInput?.qualification == Qualification.preDiploma;

  List<String?> otherSubjects = [null, null];
  List<SpmGrade?> otherGrades = [null, null];

  void addSubject() {
    setState(() {
      otherSubjects.add(null);
      otherGrades.add(null);
    });
  }

  Map<String, String> getAvailableSubjects(String? currentSubject) {
    return SubjectMapper.getAvailableSubjects(
      SubjectData.spm,
      otherSubjects,
      currentSubject: currentSubject,
      excludedSubjects: SubjectData.spmCoreSubjects,
    );
  }

  bool validateInput() {
    if (!InputValidator.isSelected(selectedYear)) {
      CustomPopup.showValidationError(
        context,
        'Please select your examination year.',
      );
      return false;
    }

    if ([
      bahasaMelayuGrade,
      englishGrade,
      mathematicsGrade,
      historyGrade,
    ].contains(null)) {
      CustomPopup.showValidationError(
        context,
        'Please complete all core subject grades.',
      );
      return false;
    }

    if (!InputValidator.hasCompleteSubjectPairs(
      otherSubjects,
      otherGrades,
    )) {
      CustomPopup.showValidationError(
        context,
        'Please complete the selected subjects and their grades.',
      );
      return false;
    }

    if (InputValidator.hasDuplicateSubjects(otherSubjects)) {
      CustomPopup.showValidationError(
        context,
        'Please remove duplicate subjects.',
      );
      return false;
    }

    if (isPreDiploma) {
      if (selectedStream == null) {
        CustomPopup.showValidationError(
          context,
          'Please select your SPM academic stream.',
        );
        return false;
      }

      final allowedSubjects =
          SubjectData.spmStreamSubjects[selectedStream] ?? const <String>[];

      final requiredCount = selectedStream == SpmStream.stemC ? 1 : 2;

      final packageCount = collectSubjects()
          .keys
          .where((id) =>
              !SubjectData.spmCoreSubjects.contains(id) &&
              allowedSubjects.contains(id))
          .length;

      if (packageCount < requiredCount) {
        CustomPopup.showValidationError(
          context,
          'Please enter sufficient subjects for '
          'your selected SPM academic stream.',
        );
        return false;
      }

      if (curricularScore == null) {
        CustomPopup.showValidationError(
          context,
          'Please select your SPM co-curricular score.',
        );
        return false;
      }
    }

    return true;
  }

  Map<String, SpmGrade> collectSubjects() {
    return {
      ...SubjectMapper.collectFixedSubjects<SpmGrade>({
        'melayu': bahasaMelayuGrade,
        'inggeris': englishGrade,
        'matematik': mathematicsGrade,
        'sejarah': historyGrade,
      }),
      ...SubjectMapper.collectSubjects<SpmGrade>(
        otherSubjects,
        otherGrades,
      ),
    };
  }

  void calculateMerit() {
    final qualificationInput = widget.qualificationInput;

    if (qualificationInput == null) {
      CustomPopup.showValidationError(
        context,
        'Qualification information is missing. '
        'Please return to the previous screen.',
      );
      return;
    }

    if (!validateInput()) {
      return;
    }

    final spmResult = SpmResultModel(
      examinationYear: selectedYear!,
      stream: selectedStream,
      subjects: collectSubjects(),
    );

    final student = qualificationInput.toStudentInput(
      spmResult,
      spmCurricularScore: isPreDiploma ? curricularScore : null,
    );

    startAssessment(context, student);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: CustomAppbar(title: 'Previous SPM'),
      bottomNavigationBar: ColoredBox(
        color: AppColors.primary,
        child: SafeArea(
          top: false,
          child: Padding(
            padding: EdgeInsets.only(
              left: 18.0,
              right: 18.0,
              top: 12.0,
              bottom: 18.0,
            ),
            child: ButtonCalculate(onPressed: calculateMerit),
          ),
        ),
      ),
      body: CustomBackground(
        child: SafeArea(
          child: Column(
            children: [
              StepIndicator(
                currentStep: 2,
                firstStepTitle: '${widget.qualification} Details',
              ),
              const SizedBox(height: 16.0),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.only(
                    left: 18.0,
                    right: 18.0,
                    bottom: 18.0,
                  ),
                  child: Column(
                    spacing: 7.0,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      DropdownYear(
                        value: selectedYear,
                        onChanged: (year) {
                          setState(() {
                            selectedYear = year;
                          });
                        },
                      ),
                      const SizedBox(height: 11.0),
                      DropdownStream(
                        value: selectedStream,
                        onChanged: (stream) {
                          setState(() {
                            selectedStream = stream;
                          });
                        },
                      ),
                      const SizedBox(height: 11.0),
                      const Text(
                        'CORE SUBJECTS',
                        style: TextStyle(
                          color: AppColors.backgroundButton,
                        ),
                      ),
                      buildCoreSubjectRow(
                        'melayu',
                        bahasaMelayuGrade,
                        (grade) {
                          setState(() {
                            bahasaMelayuGrade = grade;
                          });
                        },
                      ),
                      buildCoreSubjectRow(
                        'inggeris',
                        englishGrade,
                        (grade) {
                          setState(() {
                            englishGrade = grade;
                          });
                        },
                      ),
                      buildCoreSubjectRow(
                        'matematik',
                        mathematicsGrade,
                        (grade) {
                          setState(() {
                            mathematicsGrade = grade;
                          });
                        },
                      ),
                      buildCoreSubjectRow(
                        'sejarah',
                        historyGrade,
                        (grade) {
                          setState(() {
                            historyGrade = grade;
                          });
                        },
                      ),
                      const SizedBox(height: 11.0),
                      const Text(
                        'OTHER SUBJECTS',
                        style: TextStyle(
                          color: AppColors.backgroundButton,
                        ),
                      ),
                      ...List.generate(
                        otherSubjects.length,
                        (index) => buildOtherSubjectRow(index),
                      ),
                      const SizedBox(height: 4.0),
                      Align(
                        alignment: Alignment.centerRight,
                        child: ButtonAddSubject(
                          onPressed: otherSubjects.contains(null) ||
                                  getAvailableSubjects(null).isEmpty
                              ? null
                              : addSubject,
                        ),
                      ),
                      if (isPreDiploma) ...[
                        const SizedBox(height: 16.0),
                        DropdownCurricular(
                          value: curricularScore,
                          onChanged: (score) {
                            setState(() {
                              curricularScore = score;
                            });
                          },
                        ),
                      ],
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

  Widget buildCoreSubjectRow(
    String subjectId,
    SpmGrade? selectedGrade,
    ValueChanged<SpmGrade?> onChanged,
  ) {
    return Row(
      children: [
        Expanded(
          child: DropdownSubjects(
            items: {
              subjectId: SubjectData.spm[subjectId]!,
            },
            value: subjectId,
            onChanged: null,
            showArrow: false,
          ),
        ),
        const SizedBox(width: 8.0),
        DropdownGrade<SpmGrade>(
          items: SpmGrade.values,
          value: selectedGrade,
          itemLabel: (grade) => grade.label,
          onChanged: onChanged,
        ),
      ],
    );
  }

  Widget buildOtherSubjectRow(int index) {
    return Row(
      key: ValueKey(index),
      children: [
        Expanded(
          child: DropdownSubjects(
            items: getAvailableSubjects(
              otherSubjects[index],
            ),
            value: otherSubjects[index],
            onChanged: (subject) {
              setState(() {
                otherSubjects[index] = subject;
                otherGrades[index] = null;
              });
            },
          ),
        ),
        const SizedBox(width: 8.0),
        DropdownGrade<SpmGrade>(
          items: SpmGrade.values,
          value: otherGrades[index],
          itemLabel: (grade) => grade.label,
          onChanged: (grade) {
            setState(() {
              otherGrades[index] = grade;
            });
          },
        ),
      ],
    );
  }
}
