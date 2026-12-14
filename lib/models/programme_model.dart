class ProgrammeModel {
  final String programmeCode;
  final String programmeName;
  final String faculty;
  final String level;
  final String duration;
  final List<String> entryRequirements;
  final List<String> additionalRequirements;

  const ProgrammeModel({
    required this.programmeCode,
    required this.programmeName,
    required this.faculty,
    required this.level,
    required this.duration,
    required this.entryRequirements,
    this.additionalRequirements = const [],
  });
}
