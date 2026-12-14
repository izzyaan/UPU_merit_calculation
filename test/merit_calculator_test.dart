import 'package:flutter_test/flutter_test.dart';
import 'package:merit_calculation/engines/merit_calculator.dart';
import 'package:merit_calculation/enums/qualification_enum.dart';
import 'package:merit_calculation/enums/spm_grade_enum.dart';
import 'package:merit_calculation/enums/spm_stream_enum.dart';
import 'package:merit_calculation/enums/stam_grade_enum.dart';
import 'package:merit_calculation/models/spm_result_model.dart';
import 'package:merit_calculation/models/student_input_model.dart';

void main() {
  final spm = SpmResultModel(
      examinationYear: 2025,
      stream: SpmStream.artsAndHumanities,
      subjects: {
        'malay_language': SpmGrade.a,
        'english': SpmGrade.b,
        'mathematics': SpmGrade.aMinus,
        'history': SpmGrade.aPlus,
        'economics': SpmGrade.aMinus,
        'principles_of_accounting': SpmGrade.aPlus,
        'science': SpmGrade.b,
        'islamic_education': SpmGrade.b,
      });
  for (final q in [
    Qualification.stpm,
    Qualification.matriculation,
    Qualification.foundation
  ]) {
    test('${q.label}: official CGPA example', () {
      final result = MeritCalculator.calculate(StudentInputModel(
          qualification: q, spmResult: spm, cgpa: 3.5, curricularScore: 9));
      expect(result.totalScore, closeTo(87.75, 0.00001));
    });
  }
  test('SPM official KSI example', () {
    final result = MeritCalculator.calculate(StudentInputModel(
        qualification: Qualification.spm,
        spmResult: spm,
        curricularScore: 9.5));
    expect(result.totalScore, closeTo(82.0, 0.02));
  });
  test('STAM Jayyid Jiddan', () {
    final result = MeritCalculator.calculate(StudentInputModel(
        qualification: Qualification.stam,
        spmResult: spm,
        stamOverallGrade: StamGrade.jayyidJiddan,
        curricularScore: 9));
    expect(result.totalScore, closeTo(76.5, 0.00001));
  });
  test('Diploma uses 100% academic', () {
    final result = MeritCalculator.calculate(StudentInputModel(
        qualification: Qualification.diploma, spmResult: spm, cgpa: 3.5));
    expect(result.totalScore, 87.5);
    expect(result.cocurricularScore, isNull);
  });
  test('Pre-Diploma has no verified score', () {
    final result = MeritCalculator.calculate(StudentInputModel(
        qualification: Qualification.preDiploma, spmResult: spm, cgpa: 3.5));
    expect(result.isAvailable, isFalse);
    expect(result.totalScore, isNull);
  });
  test('Reject invalid CGPA', () {
    expect(
        () => MeritCalculator.calculate(StudentInputModel(
            qualification: Qualification.diploma, spmResult: spm, cgpa: 4.1)),
        throwsArgumentError);
  });
}
