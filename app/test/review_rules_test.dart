import 'package:flutter_test/flutter_test.dart';
import 'package:hifz_app/core/evaluation_models.dart';
import 'package:hifz_app/core/passage_state.dart';
import 'package:hifz_app/core/review_schedule.dart';

Attempt pass({AidLevel aid = AidLevel.a0, int acc = 3, int flu = 3}) =>
    Attempt(aid: aid, accuracy: acc, fluency: flu);

void main() {
  group('classifyReview', () {
    test('A0 >=3/>=3 clean is net success', () {
      expect(classifyReview(pass()), ReviewOutcome.successNet);
    });

    test('A5 is practice only', () {
      expect(classifyReview(const Attempt(aid: AidLevel.a5)), ReviewOutcome.practice);
    });

    test('A3+ caps to failure', () {
      expect(classifyReview(pass(aid: AidLevel.a3)), ReviewOutcome.failure);
    });

    test('uncorrected S1 is failure, corrected S1 is reserve', () {
      expect(
        classifyReview(const Attempt(
            aid: AidLevel.a0, accuracy: 3, fluency: 3, sLevel: SemanticLevel.s1)),
        ReviewOutcome.failure,
      );
      expect(
        classifyReview(const Attempt(
            aid: AidLevel.a0,
            accuracy: 3,
            fluency: 3,
            sLevel: SemanticLevel.s1,
            autoCorrected: true)),
        ReviewOutcome.successWithReserve,
      );
    });

    test('F1 is failure', () {
      expect(
        classifyReview(const Attempt(
            aid: AidLevel.a0, accuracy: 4, fluency: 4, fEvent: FluencyEvent.f1)),
        ReviewOutcome.failure,
      );
    });

    test('A1/A2 with >=3/>=3 is reserve', () {
      expect(classifyReview(pass(aid: AidLevel.a1)), ReviewOutcome.successWithReserve);
    });

    test('low score is failure', () {
      expect(classifyReview(pass(acc: 2)), ReviewOutcome.failure);
    });
  });

  group('decideReview', () {
    test('net success advances step', () {
      final d = decideReview(attempt: pass(), currentStep: 2);
      expect(d.nextStep, 3);
      expect(d.intervalDays, 14);
      expect(d.recommendConsolidation, isFalse);
    });

    test('net success caps at J+240', () {
      final d = decideReview(attempt: pass(), currentStep: 7);
      expect(d.nextStep, 7);
      expect(d.intervalDays, 240);
    });

    test('reserve keeps step', () {
      final d = decideReview(
          attempt: pass(aid: AidLevel.a2), currentStep: 4);
      expect(d.outcome, ReviewOutcome.successWithReserve);
      expect(d.nextStep, 4);
    });

    test('failure recommends consolidation and keeps step', () {
      final d = decideReview(attempt: pass(acc: 1), currentStep: 3);
      expect(d.outcome, ReviewOutcome.failure);
      expect(d.recommendConsolidation, isTrue);
      expect(d.nextStep, 3);
    });

    test('practice does not change step', () {
      final d = decideReview(
          attempt: const Attempt(aid: AidLevel.a5), currentStep: 5);
      expect(d.outcome, ReviewOutcome.practice);
      expect(d.nextStep, 5);
      expect(d.intervalDays, 60);
    });

    test('after consolidation resume two steps back, minimum J+1', () {
      expect(stepAfterConsolidation(6), 4);
      expect(stepAfterConsolidation(1), 0);
      expect(stepAfterConsolidation(0), 0);
    });
  });

  group('consolidation and learning outcomes', () {
    test('two consecutive A0 passes satisfy consolidation', () {
      expect(consolidationSatisfied([pass(), pass()]), isTrue);
      expect(consolidationSatisfied([pass(), pass(aid: AidLevel.a1), pass()]), isFalse);
    });

    test('repeated S2 does not block consolidation', () {
      const a = Attempt(
          aid: AidLevel.a0,
          accuracy: 3,
          fluency: 3,
          sLevel: SemanticLevel.s2,
          repeatedS2: true);
      expect(consolidationSatisfied([a, a]), isTrue);
    });

    test('learning without A0 stays in learning', () {
      expect(learningOutcome([pass(aid: AidLevel.a5)]),
          LearningOutcome.stayInLearning);
    });

    test('learning with one A0 proposes consolidation', () {
      expect(learningOutcome([pass()]), LearningOutcome.proposeConsolidation);
    });

    test('learning with two consecutive A0 passes proposes consolidated', () {
      expect(learningOutcome([pass(), pass()]),
          LearningOutcome.proposeConsolidated);
    });
  });

  group('repetition recommendation', () {
    test('rapid success falls to B1', () {
      final r = recommendRepetitions(history: [pass()], passageLength: 5);
      expect(r.band, RepetitionBand.b1);
      expect(r.recommendSegmentation, isFalse);
    });

    test('two consecutive failures recommend B4 + segmentation', () {
      final r = recommendRepetitions(
          history: [pass(acc: 1), pass(acc: 1)], passageLength: 10);
      expect(r.band, RepetitionBand.b4);
      expect(r.recommendSegmentation, isTrue);
    });

    test('long passage recommends B4 and segmentation', () {
      final r = recommendRepetitions(history: const [], passageLength: 80);
      expect(r.band, RepetitionBand.b4);
      expect(r.recommendSegmentation, isTrue);
    });

    test('no history defaults to B2', () {
      final r = recommendRepetitions(history: const [], passageLength: 10);
      expect(r.band, RepetitionBand.b2);
    });
  });

  group('passage state transitions', () {
    test('validated transitions only', () {
      expect(PassageTransitions.canTransition(
          PassageStates.nouveau, PassageStates.enApprentissage), isTrue);
      expect(PassageTransitions.canTransition(
          PassageStates.nouveau, PassageStates.consolide), isFalse);
      expect(PassageTransitions.canTransition(
          PassageStates.aConsolider, PassageStates.consolide), isTrue);
      expect(PassageTransitions.canTransition(
          PassageStates.enRevision, PassageStates.aConsolider), isTrue);
      expect(PassageTransitions.canTransition(
          PassageStates.consolide, PassageStates.enApprentissage), isFalse);
    });
  });
}
