import '../data/subject_data.dart';
import '../enums/qualification_enum.dart';
import '../enums/spm_stream_enum.dart';
import '../models/student_input_model.dart';
import '../models/merit_result_model.dart';
import '../utils/grade_converter.dart';

class MeritCalculator {
  static MeritResultModel calculate(StudentInputModel student) {
    switch (student.qualification) {
      case Qualification.preDiploma:
        return _spm(student);
      case Qualification.diploma:
        return MeritResultModel(
            academicScore: _cgpa(student.cgpa) / 4 * 100,
            cocurricularScore: null);
      case Qualification.stpm:
      case Qualification.matriculation:
      case Qualification.foundation:
        return _weighted(_cgpa(student.cgpa), student.curricularScore);
      case Qualification.stam:
        final grade = student.stamOverallGrade;
        if (grade == null) throw ArgumentError('Missing overall STAM grade.');
        return _weighted(
            GradeConverter.stamCgpa(grade), student.curricularScore);
      case Qualification.spm:
        return _spm(student);
    }
  }

  static double _cgpa(double? value) {
    if (value == null || !value.isFinite || value < 0 || value > 4) {
      throw ArgumentError('CGPA must be between 0 and 4.');
    }
    return value;
  }

  static double _curricular(double? value) {
    if (value == null || !value.isFinite || value < 0 || value > 10) {
      throw ArgumentError('Co-curricular score must be between 0 and 10.');
    }
    return value;
  }

  static MeritResultModel _weighted(double cgpa, double? curricular) =>
      MeritResultModel(
          academicScore: cgpa / 4 * 90,
          cocurricularScore: _curricular(curricular));

  static MeritResultModel _spm(StudentInputModel student) {
    final result = student.spmResult;
    final stream = result.stream;
    if (stream == null) throw ArgumentError('Missing SPM stream.');
    final points = result.subjects
        .map((id, grade) => MapEntry(id, GradeConverter.spmPoints(grade)));
    var universal = 0;
    for (final id in SubjectData.spmCoreSubjects) {
      final point = points.remove(id);
      if (point == null) throw ArgumentError('Missing core subject: $id');
      universal += point;
    }
    final allowed = SubjectData.spmStreamSubjects[stream] ?? const <String>[];
    final packageCount = stream == SpmStream.stemC ? 1 : 2;
    final package = points.entries
        .where((e) => allowed.contains(e.key))
        .toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    if (package.length < packageCount) {
      throw ArgumentError('Insufficient subjects for selected SPM stream.');
    }
    var packagePoints = 0;
    for (final entry in package.take(packageCount)) {
      packagePoints += entry.value;
      points.remove(entry.key);
    }
    final remaining = points.values.toList()..sort((a, b) => b.compareTo(a));
    final best = remaining.take(2).fold<int>(0, (sum, point) => sum + point);
    final academic = (universal / 72 * 40 +
            packagePoints / (18 * packageCount) * 30 +
            best / 36 * 10) /
        80 *
        90;
    return MeritResultModel(
        academicScore: academic,
        cocurricularScore: _curricular(student.curricularScore));
  }
}
