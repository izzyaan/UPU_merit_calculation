enum Qualification {
  spm('SPM'),
  stpm('STPM'),
  stam('STAM'),
  matriculation('Matriculation'),
  preDiploma('Pre-Diploma'),
  foundation('Foundation'),
  diploma('Diploma');

  final String label;

  const Qualification(this.label);

  bool get requiresPreviousSPM => this != Qualification.spm;
}
