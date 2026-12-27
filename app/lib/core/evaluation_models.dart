enum AidLevel { a0, a1, a2, a3, a4, a5 }

enum SemanticLevel { s0, s1, s2, s3 }

enum FluencyEvent { f0, f1, f2, f3 }

class Attempt {
  final AidLevel aid;
  final int? accuracy;
  final int? fluency;
  final SemanticLevel sLevel;
  final FluencyEvent fEvent;
  final bool autoCorrected;
  final bool repeatedS2;
  final bool repeatedF2;

  const Attempt({
    required this.aid,
    this.accuracy,
    this.fluency,
    this.sLevel = SemanticLevel.s0,
    this.fEvent = FluencyEvent.f0,
    this.autoCorrected = false,
    this.repeatedS2 = false,
    this.repeatedF2 = false,
  });

  bool get isEvaluable => aid != AidLevel.a5;
  bool get hasS1 => sLevel == SemanticLevel.s1;
  bool get hasF1 => fEvent == FluencyEvent.f1;

  bool get isMemorizationPass =>
      aid == AidLevel.a0 &&
      (accuracy ?? 0) >= 3 &&
      (fluency ?? 0) >= 3 &&
      !hasS1 &&
      !hasF1;
}
