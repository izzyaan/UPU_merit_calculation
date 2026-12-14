import 'requirement_rule_model.dart';

class QualificationRequirement {
  final String? generalRequirementId;
  final List<RequirementRuleModel> rules;

  const QualificationRequirement({
    this.generalRequirementId,
    required this.rules,
  });

  factory QualificationRequirement.fromMap(
    Map<String, dynamic> map,
  ) {
    return QualificationRequirement(
      generalRequirementId: map['generalRequirementId'] as String?,
      rules: (map['rules'] as List)
          .map(
            (rule) => RequirementRuleModel.fromMap(
              Map<String, dynamic>.from(rule as Map),
            ),
          )
          .toList(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      if (generalRequirementId != null)
        'generalRequirementId': generalRequirementId,
      'rules': rules.map((rule) => rule.toMap()).toList(),
    };
  }
}

class ProgrammeRequirement {
  final String programmeCode;
  final Map<String, QualificationRequirement> qualifications;

  const ProgrammeRequirement({
    required this.programmeCode,
    required this.qualifications,
  });

  factory ProgrammeRequirement.fromMap(
    String id,
    Map<String, dynamic> map,
  ) {
    final qualificationMap = Map<String, dynamic>.from(
      map['qualifications'] as Map,
    );

    return ProgrammeRequirement(
      programmeCode: id,
      qualifications: qualificationMap.map(
        (key, value) => MapEntry(
          key,
          QualificationRequirement.fromMap(
            Map<String, dynamic>.from(value as Map),
          ),
        ),
      ),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'qualifications': qualifications.map(
        (key, value) => MapEntry(
          key,
          value.toMap(),
        ),
      ),
    };
  }
}
