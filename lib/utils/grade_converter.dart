import '../enums/spm_grade_enum.dart';
import '../enums/stam_grade_enum.dart';

class GradeConverter {
  GradeConverter._();
  static int spmPoints(SpmGrade grade) => (grade.rank - 1) * 2;
  static double stamCgpa(StamGrade grade) => (grade.rank - 1).toDouble();
}
