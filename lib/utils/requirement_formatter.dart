import '../models/requirement_rule_model.dart';
import '../data/subject_data.dart';
import 'subject_alias_mapper.dart';

import '../models/student_input_model.dart';
import '../models/rule_evaluation_model.dart';
import '../engines/rule_evaluator.dart';

class RequirementFormatter {
  static List<String> simplify(List<String> requirements) {
    final result = <String>[];
    final muetPattern = RegExp(
      r'^Minimum MUET Band (\d+(?:\.\d+)?)$',
    );

    double? highestMuet;
    int? muetIndex;

    for (final requirement in requirements) {
      final match = muetPattern.firstMatch(requirement);

      if (match != null) {
        final band = double.parse(match.group(1)!);

        if (highestMuet == null || band > highestMuet) {
          highestMuet = band;
        }

        muetIndex ??= result.length;
        continue;
      }

      if (!result.contains(requirement)) {
        result.add(requirement);
      }
    }

    if (highestMuet != null && muetIndex != null) {
      result.insert(
        muetIndex,
        'Minimum MUET Band ${highestMuet.toStringAsFixed(1)}',
      );
    }

    return result;
  }

  static List<String> matched(RequirementRuleModel rule,
      StudentInputModel student, RuleEvaluator evaluator) {
    if (evaluator.evaluate(rule, student).status != EligibilityStatus.eligible)
      return [];
    final q = rule.qualification ?? RuleEvaluator.qualificationKey(student);
    if (rule.type == 'acceptedStream') return [];
    if (rule.type == 'allOf') {
      return rule.rules.expand((r) => matched(r, student, evaluator)).toList();
    }
    if (rule.type == 'anyOf') {
      for (final r in rule.rules) {
        if (evaluator.evaluate(r, student).status ==
            EligibilityStatus.eligible) {
          return matched(r, student, evaluator);
        }
      }
      return [];
    }
    if (rule.type == 'conditionalSubjectGrade' &&
        rule.minValue != null &&
        student.spmResult.examinationYear < rule.minValue!) return [];
    if (rule.type == 'minimumCredits' || rule.type == 'subjectGroup') {
      final ids = switch (q) {
        'SPM' => student.spmResult.subjects.keys,
        'STPM' => student.stpmSubjects.keys,
        'STAM' => student.stamSubjects.keys,
        'FOUNDATION' || 'MATRICULATION' => student.universitySubjects.keys,
        _ => <String>[],
      };
      final allowed =
          rule.subjects.map((x) => SubjectAliasMapper.resolve(x, q)).toSet();
      final excluded =
          rule.excSubjects.map((x) => SubjectAliasMapper.resolve(x, q)).toSet();
      final names = <String>[];
      final catalogue = switch (q) {
        'SPM' => SubjectData.spm,
        'STPM' => SubjectData.stpm,
        'STAM' => SubjectData.stam,
        'FOUNDATION' => SubjectData.foundation,
        'MATRICULATION' => SubjectData.matriculation,
        _ => <String, String>{},
      };
      for (final id in ids) {
        if (excluded.contains(id) ||
            (rule.subjects.isNotEmpty && !allowed.contains(id))) continue;
        final probe = RequirementRuleModel(
            type: 'subjectGrade',
            qualification: q,
            subjects: [id],
            minGrade: rule.minGrade);
        if (evaluator.evaluate(probe, student).status ==
            EligibilityStatus.eligible) names.add(catalogue[id] ?? id);
      }
      final count = rule.minCount ?? 0;
      if (count <= 0 || names.length < count) return [];
      final selected = names.take(count).join(', ');
      final wording = q == 'SPM' && rule.minGrade == 'E'
          ? 'Pass'
          : 'At least Grade ${rule.minGrade} in';
      final suffix =
          q != RuleEvaluator.qualificationKey(student) ? ' ($q)' : '';

      if (count == 1) {
        return ['$wording $selected$suffix'];
      }

      return ['$wording $count subjects ($selected)$suffix'];
    }
    if (rule.type == 'acceptedInstitution') {
      final institution = student.institution ?? '';
      final institutionName = switch (institution.toUpperCase()) {
        'UITM' => 'UiTM',
        'OTHER_IPT' => 'Recognised Higher Education Institution',
        'KPM' || 'MATRIKULASI_KPM' => 'KPM',
        'ASASI_UITM' => 'UiTM',
        'ASASI_SAINS_UM' => 'UM Science Foundation',
        'ASASI_SAINS_SOSIAL_UM' => 'UM Social Science Foundation',
        'ASASIPINTAR_UKM' => 'UKM ASASIpintar',
        _ => institution,
      };

      return [
        if (q == 'DIPLOMA')
          'Diploma from $institutionName'
        else
          'Institution: $institutionName',
      ];
    }
    if (rule.type == 'acceptedField' || rule.type == 'acceptedProgramme')
      return ['Programme: ${student.programme}'];
    return [describe(rule, RuleEvaluator.qualificationKey(student))];
  }

  static String describe(RequirementRuleModel rule, String qualification) {
    final q = rule.qualification ?? qualification;
    final catalogue = switch (q) {
      'SPM' => SubjectData.spm,
      'STPM' => SubjectData.stpm,
      'STAM' => SubjectData.stam,
      'FOUNDATION' => SubjectData.foundation,
      'MATRICULATION' => SubjectData.matriculation,
      _ => <String, String>{},
    };
    String name(String value) =>
        catalogue[SubjectAliasMapper.resolve(value, q)] ?? value;
    final subjects = rule.subjects.map(name).join(', ');
    final excluded = rule.excSubjects.map(name).join(', ');
    final grade = rule.minGrade ?? 'unspecified';
    final pass = q == 'SPM' && grade == 'E';
    final values = rule.acceptedValues.join(' or ');
    final prefix = q == qualification ? '' : '$q: ';
    switch (rule.type) {
      case 'allOf':
      case 'anyOf':
        final separator = rule.type == 'allOf' ? ' AND ' : ' OR ';
        return rule.rules.map((r) => '(${describe(r, q)})').join(separator);
      case 'subjectGrade':
      case 'conditionalSubjectGrade':
        final text =
            pass ? 'Pass $subjects' : 'At least Grade $grade in $subjects';

        final suffix = rule.type == 'conditionalSubjectGrade'
            ? ' ($q ${rule.minValue?.toInt()} onwards)'
            : q != qualification
                ? ' ($q)'
                : '';

        return '$text$suffix';
      case 'minimumCredits':
      case 'subjectGroup':
        final group =
            subjects.isEmpty ? 'subjects' : 'of these subjects: $subjects';
        return '$prefix${pass ? 'Pass' : 'At least Grade $grade in'} ${rule.minCount} $group${excluded.isEmpty ? '' : ' (excluding $excluded)'}';
      case 'minimumCGPA':
        return '${prefix}Minimum CGPA of ${rule.minValue?.toStringAsFixed(2)}';
      case 'minimumMUET':
        return 'Minimum MUET Band ${rule.minValue?.toStringAsFixed(1)}';
      case 'minimumSTAMGrade':
        return 'Minimum overall STAM grade of $grade';
      case 'acceptedInstitution':
        return 'Accepted institution: $values';
      case 'acceptedProgramme':
        return 'Accepted programme: $values';
      case 'acceptedField':
        return 'Accepted field: $values';
      case 'acceptedStream':
        return '$prefix Accepted stream: $values'.trim();
      case 'graduationYear':
        return 'SPM examination year must match the specified intake requirement.';
      case 'requiresLNT':
        return rule.requiredValue == true
            ? 'Pass Lulus Naik Taraf (LNT)'
            : 'LNT status: not passed';
      case 'passedQualification':
        final qualificationName = switch (q) {
          'DIPLOMA' => 'Diploma',
          'FOUNDATION' => 'Foundation',
          'MATRICULATION' => 'Matriculation',
          'PRE_DIPLOMA' => 'Pre-Diploma',
          _ => q,
        };

        return 'Pass $qualificationName';
      case 'recognisedQualification':
        return 'Recognised $q qualification';
      case 'religiousEducationBackground':
        return 'Required religious education background';
      default:
        return 'Requirement: ${rule.type}';
    }
  }
}
