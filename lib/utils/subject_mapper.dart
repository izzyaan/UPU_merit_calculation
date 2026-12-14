class SubjectMapper {
  SubjectMapper._();

  // Collect subjects and grades from separate lists
  static Map<String, T> collectSubjects<T extends Object>(
    List<String?> subjects,
    List<T?> grades,
  ) {
    if (subjects.length != grades.length) {
      throw ArgumentError(
        'Subject and grade lists must have the same length.',
      );
    }

    final Map<String, T> result = {};

    for (int i = 0; i < subjects.length; i++) {
      final subject = subjects[i];
      final grade = grades[i];

      if (subject != null && grade != null) {
        result[subject] = grade;
      }
    }

    return result;
  }

  // Collect completed grades from fixed subjects
  static Map<String, T> collectFixedSubjects<T extends Object>(
    Map<String, T?> subjects,
  ) {
    final Map<String, T> result = {};

    for (final entry in subjects.entries) {
      final grade = entry.value;

      if (grade != null) {
        result[entry.key] = grade;
      }
    }

    return result;
  }

  // Get available subjects without duplicate selections
  static Map<String, String> getAvailableSubjects(
    Map<String, String> allSubjects,
    List<String?> selectedSubjects, {
    String? currentSubject,
    List<String> excludedSubjects = const [],
  }) {
    return Map.fromEntries(
      allSubjects.entries.where((subject) {
        return !excludedSubjects.contains(subject.key) &&
            (!selectedSubjects.contains(subject.key) ||
                subject.key == currentSubject);
      }),
    );
  }
}
