import 'package:flutter_test/flutter_test.dart';
import 'package:merit_calculation/engines/rule_evaluator.dart';
import 'package:merit_calculation/models/requirement_rule_model.dart';
import 'package:merit_calculation/models/rule_evaluation_model.dart';
import 'package:merit_calculation/models/student_input_model.dart';
import 'package:merit_calculation/models/spm_result_model.dart';
import 'package:merit_calculation/enums/qualification_enum.dart';
import 'package:merit_calculation/enums/spm_grade_enum.dart';
import 'package:merit_calculation/enums/stam_grade_enum.dart';

void main() {
  const evaluator = RuleEvaluator(currentSpmYear: 2025);
  final student = StudentInputModel(
      qualification: Qualification.stam,
      spmResult: SpmResultModel(
          examinationYear: 2025, subjects: {'malay_language': SpmGrade.c}),
      stamOverallGrade: StamGrade.jayyid);
  const bm = RequirementRuleModel(
      type: 'subjectGrade',
      qualification: 'SPM',
      subjects: ['Bahasa Melayu'],
      minGrade: 'C');
  const fail = RequirementRuleModel(
      type: 'subjectGrade',
      qualification: 'SPM',
      subjects: ['Bahasa Melayu'],
      minGrade: 'A');
  const unknown = RequirementRuleModel(
      type: 'recognisedQualification',
      qualification: 'SPM',
      requiredValue: true);
  test(
      'Malay subject alias and threshold',
      () => expect(
          evaluator.evaluate(bm, student).status, EligibilityStatus.eligible));
  test(
      'Insufficient grade',
      () => expect(evaluator.evaluate(fail, student).status,
          EligibilityStatus.notEligible));
  test(
      'Unverified recognition',
      () => expect(evaluator.evaluate(unknown, student).status,
          EligibilityStatus.needsVerification));
  test(
      'STAM Jayyid minimum',
      () => expect(
          evaluator
              .evaluate(
                  const RequirementRuleModel(
                      type: 'minimumSTAMGrade',
                      qualification: 'STAM',
                      minGrade: 'Jayyid'),
                  student)
              .status,
          EligibilityStatus.eligible));
  test(
      'AND failure dominates unknown',
      () => expect(
          evaluator
              .evaluate(
                  const RequirementRuleModel(
                      type: 'allOf', rules: [fail, unknown]),
                  student)
              .status,
          EligibilityStatus.notEligible));
  test(
      'OR success dominates unknown',
      () => expect(
          evaluator
              .evaluate(
                  const RequirementRuleModel(
                      type: 'anyOf', rules: [bm, unknown]),
                  student)
              .status,
          EligibilityStatus.eligible));
}
