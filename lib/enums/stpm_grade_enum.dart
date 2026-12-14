enum StpmGrade {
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
  f('F', 0.00);

  final String label;
  final double gradePoint;

  const StpmGrade(this.label, this.gradePoint);

  bool get isFullPass => gradePoint >= 2.00;

  bool get isPartialPass => gradePoint >= 1.00 && gradePoint < 2.00;

  bool meetsMinimum(StpmGrade minimum) {
    return gradePoint >= minimum.gradePoint;
  }
}
