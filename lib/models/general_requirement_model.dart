import 'requirement_rule_model.dart';

class GeneralRequirementModel {
  final String id;
  final String level;
  final String qualification;
  final List<RequirementRuleModel> rules;

  const GeneralRequirementModel({
    required this.id,
    required this.level,
    required this.qualification,
    required this.rules,
  });
  factory GeneralRequirementModel.fromMap(
    String id,
    Map<String, dynamic> map,
  ) {
    return GeneralRequirementModel(
      id: id,
      level: map['level'] as String,
      qualification: map['qualification'] as String,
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
      'level': level,
      'qualification': qualification,
      'rules': rules.map((rule) => rule.toMap()).toList(),
    };
  }
}
