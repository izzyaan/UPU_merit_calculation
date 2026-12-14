enum EligibilityStatus { eligible, notEligible, needsVerification }

class RuleEvaluation {
  final EligibilityStatus status;
  final String reason;
  final List<RuleEvaluation> children;
  const RuleEvaluation(this.status, this.reason, [this.children = const []]);
  static RuleEvaluation combine(String reason, List<RuleEvaluation> items,
      {bool any = false}) {
    if (items.isEmpty)
      return RuleEvaluation(
          EligibilityStatus.needsVerification, '$reason: no rules');
    final statuses = items.map((e) => e.status);
    final status = any
        ? (statuses.contains(EligibilityStatus.eligible)
            ? EligibilityStatus.eligible
            : statuses.contains(EligibilityStatus.needsVerification)
                ? EligibilityStatus.needsVerification
                : EligibilityStatus.notEligible)
        : (statuses.contains(EligibilityStatus.notEligible)
            ? EligibilityStatus.notEligible
            : statuses.contains(EligibilityStatus.needsVerification)
                ? EligibilityStatus.needsVerification
                : EligibilityStatus.eligible);
    return RuleEvaluation(status, reason, List.unmodifiable(items));
  }
}
