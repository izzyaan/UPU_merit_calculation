import 'assessment_flow.dart';
import 'package:flutter/material.dart';
import 'package:merit_calculation/utils/appColors.dart';
import 'package:merit_calculation/widgets/button_calculate.dart';
import 'package:merit_calculation/widgets/customAppBar.dart';
import 'package:merit_calculation/widgets/custom_background.dart';
import 'package:merit_calculation/widgets/dropdown_curricular.dart';
import 'package:merit_calculation/widgets/dropdown_grade.dart';
import 'package:merit_calculation/widgets/dropdown_stream.dart';
import 'package:merit_calculation/widgets/dropdown_subjects.dart';
import 'package:merit_calculation/widgets/dropdown_year.dart';
import '../data/subject_data.dart';
import '../enums/qualification_enum.dart';
import '../enums/spm_grade_enum.dart';
import '../enums/spm_stream_enum.dart';
import '../models/spm_result_model.dart';
import '../models/student_input_model.dart';
import '../widgets/button_add_subject.dart';
import '../utils/input_validator.dart';
import '../utils/subject_mapper.dart';
import '../widgets/custom_popup.dart';

class InputSPM extends StatefulWidget {
  const InputSPM({super.key});

  @override
  State<InputSPM> createState() => _InputSpmState();
}

class _InputSpmState extends State<InputSPM> {
  SpmGrade? bahasaMelayuGrade;
  SpmGrade? englishGrade;
  SpmGrade? mathematicsGrade;
  SpmGrade? historyGrade;
  SpmStream? selectedStream;
  int? selectedYear;
  double? selectedCurricular;
  List<String?> streamSubjects = [null, null];
  List<SpmGrade?> streamGrades = [null, null];
  List<String?> otherSubjects = [null, null];
  List<SpmGrade?> otherGrades = [null, null];

  Map<String, String> getAvailableSubjects(
    String? currentSubject, {
    bool isStreamSubject = false,
  }) {
    final selectedSubjects = [
      ...streamSubjects,
      ...otherSubjects,
    ];

    final allowedSubjects = isStreamSubject
        ? SubjectData.spmStreamSubjects[selectedStream] ?? <String>[]
        : SubjectData.spm.keys;

    final availableSubjects = Map.fromEntries(
      SubjectData.spm.entries.where(
        (subject) => allowedSubjects.contains(subject.key),
      ),
    );

    return SubjectMapper.getAvailableSubjects(
      availableSubjects,
      selectedSubjects,
      currentSubject: currentSubject,
      excludedSubjects: SubjectData.spmCoreSubjects,
    );
  }

  bool validateInput() {
    // Examination year
    if (!InputValidator.isSelected(selectedYear)) {
      CustomPopup.showValidationError(
        context,
        'Please select your examination year.',
      );
      return false;
    }

    // Academic stream
    if (!InputValidator.isSelected(selectedStream)) {
      CustomPopup.showValidationError(
        context,
        'Please select your academic stream.',
      );
      return false;
    }

    // Core subjects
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

    // Stream subjects
    if (!InputValidator.hasCompleteSubjectPairs(
      streamSubjects,
      streamGrades,
    )) {
      CustomPopup.showValidationError(
        context,
        'Please complete the selected stream subjects '
        'and their grades.',
      );
      return false;
    }

    // Additional subjects
    if (!InputValidator.hasCompleteSubjectPairs(
      otherSubjects,
      otherGrades,
    )) {
      CustomPopup.showValidationError(
        context,
        'Please complete the selected additional subjects '
        'and their grades.',
      );
      return false;
    }

    // Duplicate subjects
    if (InputValidator.hasDuplicateSubjects([
      ...streamSubjects,
      ...otherSubjects,
    ])) {
      CustomPopup.showValidationError(
        context,
        'Please remove duplicate subjects.',
      );
      return false;
    }

    // Co-curricular score
    if (!InputValidator.isValidCurricular(
      selectedCurricular,
    )) {
      CustomPopup.showValidationError(
        context,
        'Please select a valid co-curricular score.',
      );
      return false;
    }

    return true;
  }

  Map<String, SpmGrade> collectSubjects() {
    return {
      // Core subjects
      ...SubjectMapper.collectFixedSubjects<SpmGrade>({
        'melayu': bahasaMelayuGrade,
        'inggeris': englishGrade,
        'matematik': mathematicsGrade,
        'sejarah': historyGrade,
      }),

      // Stream subjects
      ...SubjectMapper.collectSubjects<SpmGrade>(
        streamSubjects,
        streamGrades,
      ),

      // Additional subjects
      ...SubjectMapper.collectSubjects<SpmGrade>(
        otherSubjects,
        otherGrades,
      ),
    };
  }

  void calculateMerit() {
    // Validate all inputs
    if (!validateInput()) {
      return;
    }

    // Collect SPM results
    final spmResult = SpmResultModel(
      examinationYear: selectedYear!,
      stream: selectedStream!,
      subjects: collectSubjects(),
    );

    // Create student input model
    final student = StudentInputModel(
      qualification: Qualification.spm,
      spmResult: spmResult,
      curricularScore: selectedCurricular!,
    );

    startAssessment(context, student);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: const CustomAppbar(title: 'SPM Graduates'),
      bottomNavigationBar: ColoredBox(
        color: AppColors.primary,
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.only(
              left: 18.0,
              right: 18.0,
              top: 12.0,
              bottom: 18.0,
            ),
            child: ButtonCalculate(
              onPressed: calculateMerit,
            ),
          ),
        ),
      ),
      body: CustomBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding:
                  const EdgeInsets.only(left: 18.0, right: 18.0, bottom: 18.0),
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
                        if (selectedStream == stream) return;

                        selectedStream = stream;

                        final subjectCount = stream == SpmStream.stemC ? 1 : 2;

                        streamSubjects = List<String?>.filled(
                          subjectCount,
                          null,
                          growable: true,
                        );

                        streamGrades = List<SpmGrade?>.filled(
                          subjectCount,
                          null,
                          growable: true,
                        );
                      });
                    },
                  ),
                  const SizedBox(height: 11.0),
                  const Text(
                    'CORE SUBJECTS',
                    style: TextStyle(color: AppColors.backgroundButton),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const DropdownSubjects(
                        items: {
                          'melayu': 'Bahasa Melayu',
                        },
                        value: 'melayu',
                        onChanged: null,
                        showArrow: false,
                      ),
                      DropdownGrade<SpmGrade>(
                        items: SpmGrade.values,
                        value: bahasaMelayuGrade,
                        itemLabel: (grade) => grade.label,
                        onChanged: (grade) {
                          setState(() {
                            bahasaMelayuGrade = grade;
                          });
                        },
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const DropdownSubjects(
                        items: {
                          'inggeris': 'Bahasa Inggeris',
                        },
                        value: 'inggeris',
                        onChanged: null,
                        showArrow: false,
                      ),
                      DropdownGrade<SpmGrade>(
                        items: SpmGrade.values,
                        value: englishGrade,
                        itemLabel: (grade) => grade.label,
                        onChanged: (grade) {
                          setState(() {
                            englishGrade = grade;
                          });
                        },
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const DropdownSubjects(
                        items: {
                          'matematik': 'Matematik',
                        },
                        value: 'matematik',
                        onChanged: null,
                        showArrow: false,
                      ),
                      DropdownGrade<SpmGrade>(
                        items: SpmGrade.values,
                        value: mathematicsGrade,
                        itemLabel: (grade) => grade.label,
                        onChanged: (grade) {
                          setState(() {
                            mathematicsGrade = grade;
                          });
                        },
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const DropdownSubjects(
                        items: {
                          'sejarah': 'Sejarah',
                        },
                        value: 'sejarah',
                        onChanged: null,
                        showArrow: false,
                      ),
                      DropdownGrade<SpmGrade>(
                        items: SpmGrade.values,
                        value: historyGrade,
                        itemLabel: (grade) => grade.label,
                        onChanged: (grade) {
                          setState(() {
                            historyGrade = grade;
                          });
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 11.0),
                  const Text(
                    'TOP STREAM SUBJECTS',
                    style: TextStyle(color: AppColors.backgroundButton),
                  ),
                  ...List.generate(streamSubjects.length, (index) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: DropdownSubjects(
                            hintText: selectedStream == null
                                ? 'SELECT STREAM FIRST'
                                : 'CHOOSE SUBJECT',
                            items: getAvailableSubjects(
                              streamSubjects[index],
                              isStreamSubject: true,
                            ),
                            value: streamSubjects[index],
                            onChanged: selectedStream == null
                                ? null
                                : (subject) {
                                    setState(() {
                                      streamSubjects[index] = subject;
                                      streamGrades[index] = null;
                                    });
                                  },
                          ),
                        ),
                        const SizedBox(width: 8.0),
                        DropdownGrade<SpmGrade>(
                          items: SpmGrade.values,
                          value: streamGrades[index],
                          itemLabel: (grade) => grade.label,
                          onChanged: (grade) {
                            setState(() {
                              streamGrades[index] = grade;
                            });
                          },
                        ),
                      ],
                    );
                  }),
                  const SizedBox(height: 11.0),
                  const Text(
                    'TOP ADDITIONAL SUBJECTS',
                    style: TextStyle(color: AppColors.backgroundButton),
                  ),
                  ...List.generate(otherSubjects.length, (index) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                  }),
                  Align(
                    alignment: Alignment.centerRight,
                    child: ButtonAddSubject(
                      onPressed: getAvailableSubjects(null).isEmpty
                          ? null
                          : () {
                              setState(() {
                                otherSubjects.add(null);
                                otherGrades.add(null);
                              });
                            },
                    ),
                  ),
                  const SizedBox(height: 11.0),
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
        ),
      ),
    );
  }
}
