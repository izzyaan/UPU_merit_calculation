enum SpmGrade {
  aPlus('A+', 10),
  a('A', 9),
  aMinus('A-', 8),
  bPlus('B+', 7),
  b('B', 6),
  cPlus('C+', 5),
  c('C', 4),
  d('D', 3),
  e('E', 2),
  g('G', 1);

  final String label;
  final int rank;

  const SpmGrade(this.label, this.rank);

  bool get isCredit => rank >= 4;

  bool get isPass => rank >= 2;

  bool meetsMinimum(SpmGrade minimum) {
    return rank >= minimum.rank;
  }
}
