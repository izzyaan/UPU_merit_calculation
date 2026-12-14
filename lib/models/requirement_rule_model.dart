class RequirementRuleModel {
  final String type;
  final String? qualification;
  final List<String> subjects;
  final List<String> excSubjects;
  final String? minGrade;
  final double? minValue;
  final int? minCount;
  final List<String> acceptedValues;
  final bool? requiredValue;
  final List<RequirementRuleModel> rules;

  const RequirementRuleModel({
    required this.type,
    this.qualification,
    this.subjects = const [],
    this.excSubjects = const [],
    this.minGrade,
    this.minValue,
    this.minCount,
    this.acceptedValues = const [],
    this.requiredValue,
    this.rules = const [],
  });
  factory RequirementRuleModel.fromMap(
    Map<String, dynamic> map,
  ) {
    return RequirementRuleModel(
      type: map['type'] as String,
      qualification: map['qualification'] as String?,
      subjects: List<String>.from(
        map['subjects'] ?? [],
      ),
      excSubjects: List<String>.from(
        map['excSubjects'] ?? [],
      ),
      minGrade: map['minGrade'] as String?,
      minValue: (map['minValue'] as num?)?.toDouble(),
      minCount: (map['minCount'] as num?)?.toInt(),
      acceptedValues: List<String>.from(
        map['acceptedValues'] ?? [],
      ),
      requiredValue: map['requiredValue'] as bool?,
      rules: (map['rules'] as List? ?? [])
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
      'type': type,
      if (qualification != null) 'qualification': qualification,
      if (subjects.isNotEmpty) 'subjects': subjects,
      if (excSubjects.isNotEmpty) 'excSubjects': excSubjects,
      if (minGrade != null) 'minGrade': minGrade,
      if (minValue != null) 'minValue': minValue,
      if (minCount != null) 'minCount': minCount,
      if (acceptedValues.isNotEmpty) 'acceptedValues': acceptedValues,
      if (requiredValue != null) 'requiredValue': requiredValue,
      if (rules.isNotEmpty) 'rules': rules.map((rule) => rule.toMap()).toList(),
    };
  }
}
