import '../enums/qualification_enum.dart';
import '../models/student_input_model.dart';
import '../models/general_requirement_model.dart';
import '../models/programme_requirement_model.dart';
import '../models/recommendation_result_model.dart';
import '../models/rule_evaluation_model.dart';
import '../repositories/programme_repository.dart';
import '../repositories/programme_requirement_repository.dart';
import 'rule_evaluator.dart';
import '../utils/requirement_formatter.dart';

class RecommendationEngine {
  final RuleEvaluator evaluator;
  const RecommendationEngine({required this.evaluator});
  Future<List<RecommendationResult>> recommend(StudentInputModel student,
      {ProgrammeRepository? programmes,
      ProgrammeRequirementRepository? requirements}) async {
    final repo = requirements ?? ProgrammeRequirementRepository();
    return evaluate(
        student,
        await repo.getGeneralRequirements(),
        await repo.getProgrammeRequirements(),
        await (programmes ?? ProgrammeRepository()).getProgrammes());
  }

  List<RecommendationResult> evaluate(
    StudentInputModel student,
    Map<String, GeneralRequirementModel> general,
    List<ProgrammeRequirement> requirements,
    Map<String, Map<String, dynamic>> programmes,
  ) {
    // Other qualifications and failed LNT applicants
    // continue using the existing logic.
    if (student.qualification != Qualification.preDiploma ||
        student.lntStatus != true) {
      return _evaluateSinglePath(
        student,
        general,
        requirements,
        programmes,
      );
    }

    // Evaluate the Pre-Diploma pathway.
    final preDiplomaResults = _evaluateSinglePath(
      student,
      general,
      requirements,
      programmes,
    );

    // Evaluate the SPM pathway for Diploma programmes only.
    final spmStudent = StudentInputModel(
      qualification: Qualification.spm,
      spmResult: student.spmResult,
      curricularScore: student.curricularScore,
    );

    final diplomaRequirements = requirements.where((p) {
      final level = programmes[p.programmeCode]?['level']
          ?.toString()
          .trim()
          .toLowerCase();

      return level == 'diploma';
    }).toList();

    final spmResults = _evaluateSinglePath(
      spmStudent,
      general,
      diplomaRequirements,
      programmes,
    );

    // Combine both pathways without duplicate programmes.
    final combined = <String, RecommendationResult>{};

    for (final result in preDiplomaResults) {
      combined[result.programmeCode] = result;
    }

    for (final result in spmResults) {
      final existing = combined[result.programmeCode];

      if (existing == null ||
          (existing.status != EligibilityStatus.eligible &&
              result.status == EligibilityStatus.eligible)) {
        combined[result.programmeCode] = result;
      }
    }

    final results = combined.values.toList();

    results.sort((a, b) {
      final order = a.status.index.compareTo(b.status.index);

      return order == 0 ? a.programmeCode.compareTo(b.programmeCode) : order;
    });

    return results;
  }

  List<RecommendationResult> _evaluateSinglePath(
      StudentInputModel student,
      Map<String, GeneralRequirementModel> general,
      List<ProgrammeRequirement> requirements,
      Map<String, Map<String, dynamic>> programmes) {
    final useSpmFallback = student.qualification == Qualification.preDiploma &&
        student.lntStatus == false;

    final assessmentStudent = useSpmFallback
        ? StudentInputModel(
            qualification: Qualification.spm,
            spmResult: student.spmResult,
            curricularScore: student.curricularScore,
          )
        : student;

    final key = RuleEvaluator.qualificationKey(assessmentStudent);
    final results = <RecommendationResult>[];
    for (final p in requirements) {
      if (useSpmFallback) {
        final level = programmes[p.programmeCode]?['level']
            ?.toString()
            .trim()
            .toLowerCase();

        if (level != 'diploma') continue;
      }

      final path = p.qualifications[key];
      if (path == null) continue;
      final id = path.generalRequirementId;
      final g = general[id];
      final checks = <RuleEvaluation>[
        if (id != null)
          (g == null
              ? RuleEvaluation(EligibilityStatus.needsVerification,
                  'Missing general requirement $id')
              : RuleEvaluation.combine(
                  'General requirements',
                  g.rules
                      .where((r) => r.type != 'recognisedQualification')
                      .map((r) => evaluator.evaluate(r, assessmentStudent))
                      .toList())),
        RuleEvaluation.combine(
            'Programme requirements',
            path.rules
                .map((r) => evaluator.evaluate(r, assessmentStudent))
                .toList()),
      ];
      results.add(RecommendationResult(
          programmeCode: p.programmeCode,
          programmeData: programmes[p.programmeCode],
          entryRequirements: List.unmodifiable(<String>{
            if (g != null)
              ...g.rules
                  .where((r) => r.type != 'recognisedQualification')
                  .expand((r) => RequirementFormatter.matched(
                        r,
                        assessmentStudent,
                        evaluator,
                      )),
            ...path.rules.expand((r) => RequirementFormatter.matched(
                  r,
                  assessmentStudent,
                  evaluator,
                )),
          }),
          evaluation: RuleEvaluation.combine('Eligibility', checks)));
    }
    void printEvaluation(
      RuleEvaluation evaluation, [
      int depth = 0,
    ]) {
      final indent = List.filled(depth, '  ').join();

      print(
        '$indent${evaluation.status.name}: '
        '${evaluation.reason}',
      );

      for (final child in evaluation.children) {
        printEvaluation(child, depth + 1);
      }
    }

    for (final result in results) {
      print('==============================');
      print('Programme: ${result.programmeCode}');
      print('Status: ${result.status.name}');

      printEvaluation(result.evaluation);
    }
    results.sort((a, b) {
      final order = a.status.index.compareTo(b.status.index);
      return order == 0 ? a.programmeCode.compareTo(b.programmeCode) : order;
    });
    return results;
  }
}
