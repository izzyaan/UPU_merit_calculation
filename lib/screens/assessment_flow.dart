import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubits/assessment/assessment_cubit.dart';
import '../cubits/assessment/assessment_state.dart';
import '../enums/qualification_enum.dart';
import '../models/student_input_model.dart';
import '../models/programme_model.dart';
import '../models/recommendation_result_model.dart';
import '../utils/page_transition.dart';
import 'merit_score.dart';
import 'recommended_programmes.dart';

void startAssessment(BuildContext context, StudentInputModel student) {
  if (context.read<AssessmentCubit>().state is AssessmentLoading) return;
  context.read<AssessmentCubit>().reset();
  PageTransition.navigate(context, AssessmentFlow(student: student));
}

class AssessmentFlow extends StatefulWidget {
  final StudentInputModel student;
  const AssessmentFlow({super.key, required this.student});
  @override
  State<AssessmentFlow> createState() => _AssessmentFlowState();
}

class _AssessmentFlowState extends State<AssessmentFlow> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<AssessmentCubit>().assess(widget.student);
    });
  }

  ProgrammeModel toProgramme(RecommendationResult result) {
    final data = result.programmeData ?? const <String, dynamic>{};
    String field(List<String> keys, String fallback) {
      for (final key in keys) {
        final value = data[key];
        if (value is String && value.trim().isNotEmpty) return value;
      }
      return fallback;
    }

    final additional = data['additionalRequirements'];
    return ProgrammeModel(
      programmeCode: result.programmeCode,
      programmeName: field(
          ['programmeName', 'name', 'programme_name'], result.programmeCode),
      faculty: field(['faculty'], 'Faculty unavailable'),
      level: field(['level'], 'Level unavailable'),
      duration: data['duration_years'] != null &&
              data['duration_semesters'] != null
          ? '${data['duration_years']} years / ${(data['duration_semesters'] as num).toInt()} semesters'
          : field(['duration'], 'Duration unavailable'),
      additionalRequirements: additional is List
          ? additional.whereType<String>().toList()
          : const [],
      entryRequirements: result.entryRequirements,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AssessmentCubit, AssessmentState>(
        builder: (context, state) {
      if (state is AssessmentSuccess) {
        final results = state.eligibleProgrammes;
        return MeritScore(
          isSpmBasedMerit:
              widget.student.qualification == Qualification.preDiploma,
          academicScore: state.meritResult.academicScore,
          cocurricularScore: state.meritResult.cocurricularScore,
          unavailableReason: state.meritResult.unavailableReason,
          recommendationCount: state.recommendationCount,
          pendingCount: state.pendingProgrammes.length,
          onViewProgrammes: () => PageTransition.navigate(
              context,
              RecommendedProgrammes(
                programmes: results.map(toProgramme).toList(),
                assessments: {
                  for (final result in results) result.programmeCode: result
                },
              )),
        );
      }
      return Scaffold(
        appBar: AppBar(title: const Text('Assessment')),
        body: Center(
            child: Padding(
                padding: const EdgeInsets.all(24),
                child: state is AssessmentError
                    ? Column(mainAxisSize: MainAxisSize.min, children: [
                        Text(state.message),
                        const SizedBox(height: 16),
                        ElevatedButton(
                            onPressed: () => context
                                .read<AssessmentCubit>()
                                .assess(widget.student),
                            child: const Text('Retry'))
                      ])
                    : const Column(mainAxisSize: MainAxisSize.min, children: [
                        CircularProgressIndicator(),
                        SizedBox(height: 16),
                        Text('Assessing your academic results...')
                      ]))),
      );
    });
  }
}
