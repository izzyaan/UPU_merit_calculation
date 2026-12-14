import '../enums/spm_grade_enum.dart';
import '../enums/spm_stream_enum.dart';

class SpmResultModel {
  final int examinationYear;
  final SpmStream? stream;
  final Map<String, SpmGrade> subjects;

  SpmResultModel({
    required this.examinationYear,
    this.stream,
    required Map<String, SpmGrade> subjects,
  }) : subjects = Map.unmodifiable(subjects);

  SpmGrade? getGrade(String subjectId) {
    return subjects[subjectId];
  }

  int get totalCredits {
    return subjects.values.where((grade) => grade.isCredit).length;
  }

  int get totalPasses {
    return subjects.values.where((grade) => grade.isPass).length;
  }
}
