import 'dart:math' as math;

import 'evaluation_models.dart';

const List<int> reviewIntervalsDays = [1, 3, 7, 14, 30, 60, 120, 240];

enum ReviewOutcome { practice, successNet, successWithReserve, failure }

enum LearningOutcome { stayInLearning, proposeConsolidation, proposeConsolidated }

enum RepetitionBand { b1, b2, b3, b4 }

class ReviewDecision {
  final ReviewOutcome outcome;
  final int nextStep;
  final int intervalDays;
  final bool recommendConsolidation;

  const ReviewDecision({
    required this.outcome,
    required this.nextStep,
    required this.intervalDays,
    required this.recommendConsolidation,
  });
}

class RepetitionRecommendation {
  final RepetitionBand band;
  final bool recommendSegmentation;
  final String label;

  const RepetitionRecommendation({
    required this.band,
    required this.recommendSegmentation,
    required this.label,
  });
}

ReviewOutcome classifyReview(Attempt a) {
  if (!a.isEvaluable) return ReviewOutcome.practice;
  if (a.hasS1 && !a.autoCorrected) return ReviewOutcome.failure;
  if (a.hasF1) return ReviewOutcome.failure;
  if (a.aid.index >= AidLevel.a3.index) return ReviewOutcome.failure;

  final accuracy = a.accuracy ?? 0;
  final fluency = a.fluency ?? 0;
  if (accuracy < 3 || fluency < 3) return ReviewOutcome.failure;

  final net = a.aid == AidLevel.a0 &&
      !a.hasS1 &&
      !a.hasF1 &&
      !a.repeatedS2 &&
      !a.repeatedF2;
  return net ? ReviewOutcome.successNet : ReviewOutcome.successWithReserve;
}

ReviewDecision decideReview({required Attempt attempt, required int currentStep}) {
  final outcome = classifyReview(attempt);
  final step = currentStep.clamp(0, reviewIntervalsDays.length - 1);
  switch (outcome) {
    case ReviewOutcome.practice:
      return ReviewDecision(
        outcome: outcome,
        nextStep: step,
        intervalDays: reviewIntervalsDays[step],
        recommendConsolidation: false,
      );
    case ReviewOutcome.successNet:
      final next = math.min(step + 1, reviewIntervalsDays.length - 1);
      return ReviewDecision(
        outcome: outcome,
        nextStep: next,
        intervalDays: reviewIntervalsDays[next],
        recommendConsolidation: false,
      );
    case ReviewOutcome.successWithReserve:
      return ReviewDecision(
        outcome: outcome,
        nextStep: step,
        intervalDays: reviewIntervalsDays[step],
        recommendConsolidation: false,
      );
    case ReviewOutcome.failure:
      return ReviewDecision(
        outcome: outcome,
        nextStep: step,
        intervalDays: reviewIntervalsDays[step],
        recommendConsolidation: true,
      );
  }
}

bool consolidationSatisfied(List<Attempt> attempts) {
  for (var i = 0; i + 1 < attempts.length; i++) {
    if (attempts[i].isMemorizationPass && attempts[i + 1].isMemorizationPass) {
      return true;
    }
  }
  return false;
}

LearningOutcome learningOutcome(List<Attempt> attempts) {
  final evaluableA0 =
      attempts.where((a) => a.aid == AidLevel.a0).toList(growable: false);
  if (evaluableA0.isEmpty) return LearningOutcome.stayInLearning;
  if (consolidationSatisfied(attempts)) {
    return LearningOutcome.proposeConsolidated;
  }
  return LearningOutcome.proposeConsolidation;
}

int stepAfterConsolidation(int lastStep) =>
    math.max(0, lastStep.clamp(0, reviewIntervalsDays.length - 1) - 2);

RepetitionRecommendation recommendRepetitions({
  required List<Attempt> history,
  required int passageLength,
}) {
  final failures = history.where((a) => classifyReview(a) == ReviewOutcome.failure).length;
  final passes = history.where((a) => a.isMemorizationPass).length;
  final severe = history.any((a) => a.hasS1 && !a.autoCorrected) ||
      history.any((a) => a.hasF1);

  if (history.length >= 2) {
    final lastTwo = history.sublist(history.length - 2);
    if (lastTwo.every((a) => classifyReview(a) == ReviewOutcome.failure)) {
      return const RepetitionRecommendation(
        band: RepetitionBand.b4,
        recommendSegmentation: true,
        label: 'B4 40+ ou segmentation — deux échecs consécutifs',
      );
    }
  }

  if (passes >= 1 && failures == 0 && history.length <= 2) {
    return const RepetitionRecommendation(
      band: RepetitionBand.b1,
      recommendSegmentation: false,
      label: 'B1 5–10 répétitions',
    );
  }

  if (severe || passageLength > 40) {
    return RepetitionRecommendation(
      band: RepetitionBand.b4,
      recommendSegmentation: passageLength > 40,
      label: passageLength > 40
          ? 'B4 40+ ou segmentation — passage long'
          : 'B4 40+ — erreurs graves',
    );
  }

  if (failures >= 2) {
    return const RepetitionRecommendation(
      band: RepetitionBand.b3,
      recommendSegmentation: false,
      label: 'B3 20–40 répétitions',
    );
  }

  return const RepetitionRecommendation(
    band: RepetitionBand.b2,
    recommendSegmentation: false,
    label: 'B2 10–20 répétitions',
  );
}
