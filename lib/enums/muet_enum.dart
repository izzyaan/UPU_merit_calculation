enum MuetBand {
  band1('Band 1.0', 1.0),
  band2('Band 2.0', 2.0),
  band25('Band 2.5', 2.5),
  band3('Band 3.0', 3.0),
  band35('Band 3.5', 3.5),
  band4('Band 4.0', 4.0),
  band45('Band 4.5', 4.5),
  band5('Band 5.0', 5.0),
  band5Plus('Band 5+', 5.5);

  final String label;
  final double value;

  const MuetBand(this.label, this.value);

  bool meetsMinimum(MuetBand minimum) {
    return value >= minimum.value;
  }
}
