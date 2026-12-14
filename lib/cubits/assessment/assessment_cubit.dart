import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../engines/merit_calculator.dart';
import '../../engines/recommendation_engine.dart';
import '../../engines/rule_evaluator.dart';
import '../../models/student_input_model.dart';
import 'assessment_state.dart';

class AssessmentCubit extends Cubit<AssessmentState> {
  final RecommendationEngine recommendationEngine;

  AssessmentCubit({
    required int currentSpmYear,
    RecommendationEngine? recommendationEngine,
  })  : recommendationEngine = recommendationEngine ??
            RecommendationEngine(
              evaluator: RuleEvaluator(
                currentSpmYear: currentSpmYear,
              ),
            ),
        super(const AssessmentInitial());

  Future<void> assess(StudentInputModel student) async {
    if (isClosed || state is AssessmentLoading) return;

    emit(const AssessmentLoading());

    try {
      final meritResult = MeritCalculator.calculate(student);

      final recommendations = await recommendationEngine.recommend(student);

      if (isClosed) return;

      emit(
        AssessmentSuccess(
          meritResult: meritResult,
          recommendations: recommendations,
        ),
      );
    } on ArgumentError catch (error) {
      if (isClosed) return;

      emit(AssessmentError(
        error.message?.toString() ?? 'Invalid academic results.',
      ));
    } catch (error, stackTrace) {
      if (kDebugMode) {
        debugPrint('Assessment error: $error');
        debugPrintStack(stackTrace: stackTrace);
      }

      if (isClosed) return;

      emit(const AssessmentError(
        'Unable to complete assessment. Please try again.',
      ));
    }
  }

  void reset() {
    if (!isClosed && state is! AssessmentLoading) {
      emit(const AssessmentInitial());
    }
  }
}
