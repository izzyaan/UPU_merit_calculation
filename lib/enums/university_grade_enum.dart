enum UniversityGrade {
  aPlus('A+', 4.00),
  a('A', 4.00),
  aMinus('A-', 3.67),
  bPlus('B+', 3.33),
  b('B', 3.00),
  bMinus('B-', 2.67),
  cPlus('C+', 2.33),
  c('C', 2.00),
  cMinus('C-', 1.67),
  dPlus('D+', 1.33),
  d('D', 1.00),
  e('E', 0.67),
  f('F', 0.00);

  final String label;
  final double gradePoint;

  const UniversityGrade(
    this.label,
    this.gradePoint,
  );

  bool meetsMinimum(UniversityGrade minimum) {
    return index <= minimum.index;
  }
}
