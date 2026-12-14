class MeritResultModel {
  final double? academicScore;
  final double? cocurricularScore;
  final String? unavailableReason;

  const MeritResultModel(
      {required double academicScore, required this.cocurricularScore})
      : academicScore = academicScore,
        unavailableReason = null;

  const MeritResultModel.unavailable(String reason)
      : academicScore = null,
        cocurricularScore = null,
        unavailableReason = reason;

  bool get isAvailable => academicScore != null;
  double? get totalScore =>
      isAvailable ? academicScore! + (cocurricularScore ?? 0.0) : null;
}
