import '../models/requirement_rule_model.dart';
import '../models/student_input_model.dart';
import '../models/rule_evaluation_model.dart';
import '../utils/subject_alias_mapper.dart';
import '../utils/academic_alias_mapper.dart';

class RuleEvaluator {
  final int currentSpmYear;
  const RuleEvaluator({required this.currentSpmYear});
  static String qualificationKey(StudentInputModel s) =>
      s.qualification.name == 'preDiploma'
          ? 'PRE_DIPLOMA'
          : s.qualification.name.toUpperCase();
  RuleEvaluation evaluate(RequirementRuleModel r, StudentInputModel s) {
    RuleEvaluation unknown(String why) =>
        RuleEvaluation(EligibilityStatus.needsVerification, '${r.type}: $why');
    RuleEvaluation result(bool ok, String why) => RuleEvaluation(
        ok ? EligibilityStatus.eligible : EligibilityStatus.notEligible,
        '${r.type}: $why');
    final q = r.qualification ?? qualificationKey(s);
    if (r.type == 'allOf' || r.type == 'anyOf')
      return RuleEvaluation.combine(
          r.type, r.rules.map((x) => evaluate(x, s)).toList(),
          any: r.type == 'anyOf');
    if (q != 'SPM' && q != qualificationKey(s))
      return unknown('Qualification mismatch: $q');
    switch (r.type) {
      case 'minimumCGPA':
        final v = s.cgpa;
        final m = r.minValue;
        return v == null || m == null || !v.isFinite || v < 0 || v > 4
            ? unknown('Missing or invalid CGPA')
            : result(v >= m, '$v; minimum $m');
      case 'minimumMUET':
        final v = s.muet?.value;
        final m = r.minValue;
        return v == null || m == null
            ? unknown('Missing MUET band')
            : result(v >= m, 'Band $v; minimum $m (validity not checked)');
      case 'minimumSTAMGrade':
        final grades = ['rasib', 'maqbul', 'jayyid', 'jayyidjiddan', 'mumtaz'];
        final a = grades.indexOf(
            SubjectAliasMapper.normalize(s.stamOverallGrade?.label ?? ''));
        final b =
            grades.indexOf(SubjectAliasMapper.normalize(r.minGrade ?? ''));
        return a < 0 || b < 0
            ? unknown('Missing STAM grade')
            : result(
                a >= b, '${s.stamOverallGrade?.label}; minimum ${r.minGrade}');
      case 'requiresLNT':
        return s.lntStatus == null || r.requiredValue == null
            ? unknown('LNT not provided')
            : result(s.lntStatus == r.requiredValue, 'LNT: ${s.lntStatus}');
      case 'graduationYear':
        if (q != 'SPM' || !r.acceptedValues.contains('currentYear'))
          return unknown('Unsupported year condition');
        return result(s.spmResult.examinationYear == currentSpmYear,
            'SPM ${s.spmResult.examinationYear}; required $currentSpmYear');
      case 'passedQualification':
        if (q == 'SPM') {
          final spmPassRules = [
            RequirementRuleModel(
              type: 'subjectGrade',
              qualification: 'SPM',
              subjects: ['Bahasa Melayu'],
              minGrade: 'E',
            ),
            RequirementRuleModel(
              type: 'conditionalSubjectGrade',
              qualification: 'SPM',
              subjects: ['Sejarah'],
              minGrade: 'E',
              minValue: 2013,
            ),
          ];

          return RuleEvaluation.combine(
            'SPM passing requirements',
            spmPassRules.map((rule) => evaluate(rule, s)).toList(),
          );
        }

        if (q == 'STAM') {
          final grade = SubjectAliasMapper.normalize(
            s.stamOverallGrade?.label ?? '',
          );

          const passingGrades = [
            'maqbul',
            'jayyid',
            'jayyidjiddan',
            'mumtaz',
          ];

          if (grade.isEmpty) {
            return unknown('Missing STAM overall grade');
          }

          if (grade == 'rasib') {
            return result(false, 'STAM qualification not passed');
          }

          if (!passingGrades.contains(grade)) {
            return unknown('Unrecognised STAM grade');
          }

          return result(true, 'STAM passing grade satisfied');
        }

        if ([
          'STPM',
          'DIPLOMA',
          'FOUNDATION',
          'MATRICULATION',
          'PRE_DIPLOMA',
        ].contains(q)) {
          final cgpa = s.cgpa;

          if (cgpa == null || !cgpa.isFinite || cgpa < 0 || cgpa > 4) {
            return unknown('Missing or invalid CGPA');
          }

          return result(
            cgpa >= 2.00,
            '$q academic passing threshold: CGPA $cgpa',
          );
        }

        return unknown('Unsupported qualification');

      case 'recognisedQualification':
      case 'religiousEducationBackground':
        return unknown('Requires evidence not collected by the app');
      case 'acceptedInstitution':
      case 'acceptedProgramme':
      case 'acceptedField':
      case 'acceptedStream':
        String? v;
        if (r.type == 'acceptedInstitution') {
          v = s.institution;
        } else if (r.type == 'acceptedStream') {
          if (q == 'SPM') {
            final stream = s.spmResult.stream?.name;

            if (stream == null) {
              return unknown('Missing SPM stream');
            }

            final acceptsAllStreams = [
              'Sains',
              'Teknikal',
              'Sastera',
            ].every(
              (value) => AcademicAliasMapper.matches(
                value,
                r.acceptedValues,
              ),
            );

            if (acceptsAllStreams) {
              return result(true, 'All SPM streams accepted');
            }

            if (stream == 'stemA') {
              v = 'Sains';
            } else if (stream == 'artsAndHumanities') {
              v = 'Sastera';
            } else {
              return unknown('SPM stream equivalence not established');
            }
          } else {
            v = s.academicStream;
          }
        } else {
          v = s.programme;
        }
        if (v == null ||
            v == 'other' ||
            v == 'others' ||
            r.acceptedValues.isEmpty) {
          return unknown(
            'Missing or unspecified academic information',
          );
        }
        final matched = q == 'PRE_DIPLOMA' && r.type == 'acceptedProgramme'
            ? AcademicAliasMapper.matchesPreDiploma(
                v,
                r.acceptedValues,
              )
            : AcademicAliasMapper.matches(
                v,
                r.acceptedValues,
              );

        if (matched) {
          return result(
            true,
            '$v matches ${r.acceptedValues.join(", ")}',
          );
        }
        if (r.type == 'acceptedField' || r.type == 'acceptedProgramme')
          return unknown(
              '$v: verify mapping to ${r.acceptedValues.join(", ")}');
        return result(false, '$v; accepted: ${r.acceptedValues.join(", ")}');
      case 'conditionalSubjectGrade':
        if (q != 'SPM' || r.minValue == null)
          return unknown('Unsupported conditional grade');
        if (s.spmResult.examinationYear < r.minValue!)
          return result(true, 'Year condition not applicable');
        return _subjects(r, s, q, unknown, result);
      case 'subjectGrade':
      case 'subjectGroup':
      case 'minimumCredits':
        return _subjects(r, s, q, unknown, result);
      default:
        return unknown('Unsupported rule');
    }
  }

  RuleEvaluation _subjects(
      RequirementRuleModel r,
      StudentInputModel s,
      String q,
      RuleEvaluation Function(String) unknown,
      RuleEvaluation Function(bool, String) result) {
    final grades = switch (q) {
      'SPM' => s.spmResult.subjects.map((k, v) => MapEntry(k, v.label)),
      'STPM' => s.stpmSubjects.map((k, v) => MapEntry(k, v.label)),
      'STAM' => s.stamSubjects.map((k, v) => MapEntry(k, v.label)),
      'FOUNDATION' ||
      'MATRICULATION' =>
        s.universitySubjects.map((k, v) => MapEntry(k, v.label)),
      _ => <String, String>{},
    };
    final scale = switch (q) {
      'SPM' => ['G', 'E', 'D', 'C', 'C+', 'B', 'B+', 'A-', 'A', 'A+'],
      'STPM' => ['F', 'D', 'D+', 'C-', 'C', 'C+', 'B-', 'B', 'B+', 'A-', 'A'],
      'STAM' => ['Rasib', 'Maqbul', 'Jayyid', 'Jayyid Jiddan', 'Mumtaz'],
      _ => [
          'F',
          'E',
          'D',
          'D+',
          'C-',
          'C',
          'C+',
          'B-',
          'B',
          'B+',
          'A-',
          'A',
          'A+'
        ],
    };
    final threshold = scale.indexOf(r.minGrade ?? '');
    if (threshold < 0) return unknown('Unknown minimum grade ${r.minGrade}');
    final excluded =
        r.excSubjects.map((x) => SubjectAliasMapper.resolve(x, q)).toSet();
    if (excluded.contains(null)) return unknown('Unmapped excluded subject');
    final ids = r.subjects.map((x) => SubjectAliasMapper.resolve(x, q)).toSet();
    final candidates = r.subjects.isEmpty
        ? grades.keys.toSet()
        : ids.whereType<String>().toSet();
    candidates.removeAll(excluded);
    final single =
        r.type == 'subjectGrade' || r.type == 'conditionalSubjectGrade';
    final count = single ? r.subjects.length : r.minCount;
    if (count == null || count <= 0) return unknown('Invalid subject count');
    var passed = 0;
    var missing = ids.contains(null);
    for (final id in candidates) {
      final grade = grades[id];
      if (grade == null || !scale.contains(grade)) {
        missing = true;
        continue;
      }
      if (scale.indexOf(grade) >= threshold) {
        passed++;
      } else if (single) {
        return result(false, '$id: $grade; minimum ${r.minGrade}');
      }
    }
    if (passed >= count)
      return result(
          true, '$passed subjects meet ${r.minGrade}; required $count');
    if (missing)
      return unknown(
          '$passed of $count confirmed; missing or incomplete subject evidence');
    return result(
        false, '$passed subjects meet ${r.minGrade}; required $count');
  }
}
