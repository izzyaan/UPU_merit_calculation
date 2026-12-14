import 'rule_evaluation_model.dart';

class RecommendationResult {
  final String programmeCode;
  final Map<String, dynamic>? programmeData;
  final RuleEvaluation evaluation;
  final List<String> entryRequirements;
  const RecommendationResult(
      {required this.programmeCode,
      required this.programmeData,
      required this.evaluation,
      this.entryRequirements = const []});
  EligibilityStatus get status => evaluation.status;
}
