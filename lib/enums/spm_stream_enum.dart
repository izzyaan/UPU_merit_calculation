enum SpmStream {
  stemA('STEM A'),
  stemB('STEM B'),
  stemC('STEM C'),
  artsAndHumanities('Arts and Humanities');

  final String label;

  const SpmStream(this.label);

  bool get isStem =>
      this == SpmStream.stemA ||
      this == SpmStream.stemB ||
      this == SpmStream.stemC;
}
