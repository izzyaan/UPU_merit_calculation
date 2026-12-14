import '../enums/qualification_enum.dart';
import '../enums/stpm_grade_enum.dart';
import '../enums/stam_grade_enum.dart';
import '../enums/university_grade_enum.dart';
import '../enums/muet_enum.dart';
import 'spm_result_model.dart';
import 'student_input_model.dart';

class QualificationInputModel {
  final Qualification qualification;

  final String? programme;
  final String? institution;
  final String? academicStream;
  final double? cgpa;

  final Map<String, StpmGrade> stpmSubjects;

  final StamGrade? stamOverallGrade;
  final Map<String, StamGrade> stamSubjects;

  final Map<String, UniversityGrade> universitySubjects;

  final MuetBand? muet;
  final double? curricularScore;
  final bool? lntStatus;

  QualificationInputModel({
    required this.qualification,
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

  StudentInputModel toStudentInput(
    SpmResultModel spmResult, {
    double? spmCurricularScore,
  }) {
    return StudentInputModel(
      qualification: qualification,
      spmResult: spmResult,
      programme: programme,
      institution: institution,
      academicStream: academicStream,
      cgpa: cgpa,
      stpmSubjects: stpmSubjects,
      stamOverallGrade: stamOverallGrade,
      stamSubjects: stamSubjects,
      universitySubjects: universitySubjects,
      muet: muet,
      curricularScore: qualification == Qualification.preDiploma
          ? spmCurricularScore
          : curricularScore,
      lntStatus: lntStatus,
    );
  }
}
