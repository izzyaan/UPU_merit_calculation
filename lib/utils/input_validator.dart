class InputValidator {
  InputValidator._();

  // Validate required selection
  static bool isSelected<T>(T? value) {
    return value != null;
  }

  // Validate CGPA
  static bool isValidCgpa(double? value) {
    return value != null && value.isFinite && value >= 0.00 && value <= 4.00;
  }

  // Validate co-curricular score
  static bool isValidCurricular(double? value) {
    return value != null && value.isFinite && value >= 0.00 && value <= 10.00;
  }

  // Validate subject and grade pairs
  static bool hasCompleteSubjectPairs<T>(
    List<String?> subjects,
    List<T?> grades,
  ) {
    if (subjects.length != grades.length) {
      return false;
    }

    for (int i = 0; i < subjects.length; i++) {
      final subject = subjects[i];
      final grade = grades[i];

      if ((subject == null) != (grade == null)) {
        return false;
      }
    }

    return true;
  }

  // Count completed subjects
  static int countCompletedSubjects<T>(
    List<String?> subjects,
    List<T?> grades,
  ) {
    if (subjects.length != grades.length) {
      return 0;
    }

    int count = 0;

    for (int i = 0; i < subjects.length; i++) {
      if (subjects[i] != null && grades[i] != null) {
        count++;
      }
    }

    return count;
  }

  // Validate minimum number of completed subjects
  static bool hasMinimumSubjects<T>(
    List<String?> subjects,
    List<T?> grades,
    int minimum,
  ) {
    return countCompletedSubjects(
          subjects,
          grades,
        ) >=
        minimum;
  }

  // Check for duplicate subjects
  static bool hasDuplicateSubjects(
    List<String?> subjects,
  ) {
    final selectedSubjects = subjects.whereType<String>().toList();

    return selectedSubjects.length != selectedSubjects.toSet().length;
  }
}
