import '../../models/merit_result_model.dart';
import '../../models/recommendation_result_model.dart';
import '../../models/rule_evaluation_model.dart';

abstract class AssessmentState {
  const AssessmentState();
}

class AssessmentInitial extends AssessmentState {
  const AssessmentInitial();
}

class AssessmentLoading extends AssessmentState {
  const AssessmentLoading();
}

class AssessmentSuccess extends AssessmentState {
  final MeritResultModel meritResult;
  final List<RecommendationResult> recommendations;

  AssessmentSuccess({
    required this.meritResult,
    required List<RecommendationResult> recommendations,
  }) : recommendations = List.unmodifiable(recommendations);

  List<RecommendationResult> get eligibleProgrammes => recommendations
      .where((programme) => programme.status == EligibilityStatus.eligible)
      .toList();

  List<RecommendationResult> get pendingProgrammes => recommendations
      .where((programme) =>
          programme.status == EligibilityStatus.needsVerification)
      .toList();

  List<RecommendationResult> get ineligibleProgrammes => recommendations
      .where((programme) => programme.status == EligibilityStatus.notEligible)
      .toList();

  int get recommendationCount => eligibleProgrammes.length;
}

class AssessmentError extends AssessmentState {
  final String message;

  const AssessmentError(this.message);
}
