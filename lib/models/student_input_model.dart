import '../enums/muet_enum.dart';
import '../enums/qualification_enum.dart';
import '../enums/stpm_grade_enum.dart';
import '../enums/stam_grade_enum.dart';
import '../enums/university_grade_enum.dart';
import 'spm_result_model.dart';

class StudentInputModel {
  final Qualification qualification;

  // SPM results
  final SpmResultModel spmResult;

  // Academic information
  final String? programme;
  final String? institution;
  final String? academicStream;
  final double? cgpa;

  // STPM results
  final Map<String, StpmGrade> stpmSubjects;

  // STAM results
  final StamGrade? stamOverallGrade;
  final Map<String, StamGrade> stamSubjects;

  // Foundation and Matriculation results
  final Map<String, UniversityGrade> universitySubjects;

  // Additional academic information
  final MuetBand? muet;
  final double? curricularScore;
  final bool? lntStatus;

  StudentInputModel({
    required this.qualification,
    required this.spmResult,
    this.programme,
    this.institution,
    this.academicStream,
    this.cgpa,
    Map<String, StpmGrade> stpmSubjects = const {},
    this.stamOverallGrade,
    Map<String, StamGrade> stamSubjects = const {},
    Map<String, UniversityGrade> universitySubjects = const {},
    this.muet,
    this.curricularScore,
    this.lntStatus,
  })  : stpmSubjects = Map.unmodifiable(stpmSubjects),
        stamSubjects = Map.unmodifiable(stamSubjects),
        universitySubjects = Map.unmodifiable(universitySubjects);
}
