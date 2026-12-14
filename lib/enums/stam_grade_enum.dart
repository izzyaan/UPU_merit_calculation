enum StamGrade {
  mumtaz('Mumtaz', 5),
  jayyidJiddan('Jayyid Jiddan', 4),
  jayyid('Jayyid', 3),
  maqbul('Maqbul', 2),
  rasib('Rasib', 1);

  final String label;
  final int rank;

  const StamGrade(this.label, this.rank);

  bool get isPass => rank >= 2;

  bool meetsMinimum(StamGrade minimum) {
    return rank >= minimum.rank;
  }
}
