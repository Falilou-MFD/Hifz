// ignore_for_file: deprecated_member_use
import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';

import '../../core/app_services.dart';
import '../../core/constants.dart';
import '../../core/evaluation_models.dart';
import '../../core/passage_state.dart';
import '../../core/review_schedule.dart';
import '../../data/database/app_database.dart';

class SessionFlowScreen extends StatefulWidget {
  final String initialRiwaya;
  final int initialSurah;
  final int initialFrom;
  final int initialTo;

  const SessionFlowScreen({
    super.key,
    this.initialRiwaya = AppConstants.riwayaHafs,
    this.initialSurah = 1,
    this.initialFrom = 1,
    this.initialTo = 7,
  });

  @override
  State<SessionFlowScreen> createState() => _SessionFlowScreenState();
}

class _SessionFlowScreenState extends State<SessionFlowScreen> {
  late String riwaya = widget.initialRiwaya;
  String mode = 'apprentissage';
  late final surahCtrl = TextEditingController(text: '${widget.initialSurah}');
  late final fromCtrl = TextEditingController(text: '${widget.initialFrom}');
  late final toCtrl = TextEditingController(text: '${widget.initialTo}');
  final attempts = <Attempt>[];
  bool showText = true;

  AidLevel aid = AidLevel.a0;
  int accuracy = 3;
  int fluency = 3;
  SemanticLevel sLevel = SemanticLevel.s0;
  FluencyEvent fEvent = FluencyEvent.f0;
  bool autoCorrected = false;
  bool repeatedS2 = false;
  bool repeatedF2 = false;

  int get surah => int.tryParse(surahCtrl.text) ?? 1;
  int get from => int.tryParse(fromCtrl.text) ?? 1;
  int get to => int.tryParse(toCtrl.text) ?? from;

  @override
  void dispose() {
    surahCtrl.dispose();
    fromCtrl.dispose();
    toCtrl.dispose();
    super.dispose();
  }

  Attempt _currentAttempt() => Attempt(
        aid: aid,
        accuracy: aid == AidLevel.a5 ? null : accuracy,
        fluency: aid == AidLevel.a5 ? null : fluency,
        sLevel: sLevel,
        fEvent: fEvent,
        autoCorrected: autoCorrected,
        repeatedS2: repeatedS2,
        repeatedF2: repeatedF2,
      );

  void _addAttempt() {
    setState(() {
      attempts.add(_currentAttempt());
      autoCorrected = false;
      repeatedS2 = false;
      repeatedF2 = false;
    });
  }

  String get _outcomeLabel {
    switch (mode) {
      case 'apprentissage':
        final out = learningOutcome(attempts);
        return switch (out) {
          LearningOutcome.stayInLearning => 'Reste en apprentissage',
          LearningOutcome.proposeConsolidation => 'Proposer « à consolider »',
          LearningOutcome.proposeConsolidated => 'Proposer « consolidé »',
        };
      case 'consolidation':
        return consolidationSatisfied(attempts)
            ? 'Critère atteint → consolidé'
            : 'Critère non atteint → à consolider';
      default:
        final evaluable =
            attempts.where((a) => a.isEvaluable).toList(growable: false);
        if (evaluable.isEmpty) return 'Pratique (A5) — calendrier inchangé';
        final d = decideReview(attempt: evaluable.last, currentStep: 0);
        return switch (d.outcome) {
          ReviewOutcome.practice => 'Pratique (A5) — calendrier inchangé',
          ReviewOutcome.successNet => 'Succès net → J+${d.intervalDays}',
          ReviewOutcome.successWithReserve => 'Succès avec réserve → J+${d.intervalDays}',
          ReviewOutcome.failure => 'Échec → à consolider',
        };
    }
  }

  Future<void> _finish() async {
    final db = AppServices.instance.db;
    final existing = await db.findPassage(riwaya, surah, from, to);
    final existingState = existing?.state ?? PassageStates.nouveau;
    final step = existing?.reviewStep ?? 0;
    final now = DateTime.now();
    final evaluable =
        attempts.where((a) => a.isEvaluable).toList(growable: false);
    final hasEvaluable = evaluable.isNotEmpty;
    String state = existingState;
    int nextStep = step;
    DateTime? dueAt;

    if (mode == 'apprentissage') {
      final out = learningOutcome(attempts);
      if (out == LearningOutcome.proposeConsolidated) {
        state = PassageStates.consolide;
        nextStep = 0;
        dueAt = now.add(Duration(days: reviewIntervalsDays[0]));
      } else if (out == LearningOutcome.proposeConsolidation) {
        state = PassageStates.aConsolider;
      } else {
        state = PassageStates.enApprentissage;
      }
    } else if (mode == 'consolidation') {
      if (consolidationSatisfied(attempts)) {
        state = PassageStates.consolide;
        nextStep = stepAfterConsolidation(step);
        dueAt = now.add(Duration(days: reviewIntervalsDays[nextStep]));
      } else {
        state = PassageStates.aConsolider;
      }
    } else if (evaluable.isNotEmpty) {
      final d = decideReview(attempt: evaluable.last, currentStep: step);
      nextStep = d.nextStep;
      if (d.outcome == ReviewOutcome.failure) {
        state = PassageStates.aConsolider;
      } else if (d.outcome == ReviewOutcome.practice) {
        state = existingState;
        dueAt = existing?.dueAt;
      } else {
        state = PassageStates.enRevision;
        dueAt = now.add(Duration(days: d.intervalDays));
      }
    }

    if (hasEvaluable &&
        state != existingState &&
        !PassageTransitions.canTransition(existingState, state)) {
      final viaLearning = existingState == PassageStates.nouveau &&
          PassageTransitions.canTransition(
              PassageStates.enApprentissage, state);
      if (!viaLearning) {
        state = existingState == PassageStates.nouveau
            ? PassageStates.enApprentissage
            : existingState;
        nextStep = existing?.reviewStep ?? 0;
        dueAt = existing?.dueAt;
      }
    }

    for (final a in attempts) {
      await db.addEvaluation(EvaluationsCompanion(
        riwaya: Value(riwaya),
        surah: Value(surah),
        ayahStart: Value(from),
        ayahEnd: Value(to),
        evaluatorType: const Value('self'),
        accuracyScore: Value(a.accuracy),
        fluencyScore: Value(a.fluency),
        aidLevel: Value(a.aid.name.toUpperCase()),
        sLevel: Value(a.sLevel.name.toUpperCase()),
        fEvents: Value(a.fEvent.name.toUpperCase()),
        autoCorrige: Value(a.autoCorrected),
      ));
    }

    if (hasEvaluable) {
      await db.upsertPassage(PassagesCompanion(
        riwaya: Value(riwaya),
        surah: Value(surah),
        ayahStart: Value(from),
        ayahEnd: Value(to),
        state: Value(state),
        reviewStep: Value(nextStep),
        dueAt: Value(dueAt),
        updatedAt: Value(now),
      ));
    }

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(hasEvaluable
          ? 'Séance $mode enregistrée : ${attempts.length} tentative(s) dont '
              '${evaluable.length} évaluable(s), état $state'
          : 'Pratique A5 enregistrée : aucun effet sur l’état ni le calendrier'),
    ));
    setState(() {
      attempts.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Séance guidée')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Mode'),
          SegmentedButton<String>(
            segments: const [
              ButtonSegment(value: 'apprentissage', label: Text('Apprentissage')),
              ButtonSegment(value: 'consolidation', label: Text('Consolidation')),
              ButtonSegment(value: 'revision', label: Text('Révision')),
            ],
            selected: {mode},
            onSelectionChanged: (s) => setState(() => mode = s.first),
          ),
          const SizedBox(height: 8),
          const Text('Riwāya'),
          SegmentedButton<String>(
            segments: const [
              ButtonSegment(value: 'hafs', label: Text('Hafs')),
              ButtonSegment(value: 'warsh', label: Text('Warsh')),
            ],
            selected: {riwaya},
            onSelectionChanged: (s) => setState(() => riwaya = s.first),
          ),
          Row(children: [
            Expanded(
                child: TextField(
                    controller: surahCtrl,
                    decoration: const InputDecoration(labelText: 'Sourate'),
                    keyboardType: TextInputType.number)),
            const SizedBox(width: 8),
            Expanded(
                child: TextField(
                    controller: fromCtrl,
                    decoration: const InputDecoration(labelText: 'Début'),
                    keyboardType: TextInputType.number)),
            const SizedBox(width: 8),
            Expanded(
                child: TextField(
                    controller: toCtrl,
                    decoration: const InputDecoration(labelText: 'Fin'),
                    keyboardType: TextInputType.number)),
          ]),
          const SizedBox(height: 8),
          TextButton.icon(
            onPressed: () => setState(() => showText = !showText),
            icon: Icon(showText ? Icons.visibility_off : Icons.visibility),
            label: Text(showText ? 'Masquer le texte (A5)' : 'Afficher le texte (A5)'),
          ),
          if (showText) _PassageText(riwaya: riwaya, surah: surah, from: from, to: to),
          const Divider(),
          const Text('Nouvelle tentative'),
          Row(children: [
            Expanded(
              child: DropdownButtonFormField<AidLevel>(
                value: aid,
                decoration: const InputDecoration(labelText: 'Aide'),
                items: AidLevel.values
                    .map((a) => DropdownMenuItem(
                        value: a, child: Text(a.name.toUpperCase())))
                    .toList(),
                onChanged: (v) => setState(() => aid = v ?? aid),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: DropdownButtonFormField<SemanticLevel>(
                value: sLevel,
                decoration: const InputDecoration(labelText: 'S'),
                items: SemanticLevel.values
                    .map((s) => DropdownMenuItem(
                        value: s, child: Text(s.name.toUpperCase())))
                    .toList(),
                onChanged: (v) => setState(() => sLevel = v ?? sLevel),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: DropdownButtonFormField<FluencyEvent>(
                value: fEvent,
                decoration: const InputDecoration(labelText: 'F'),
                items: FluencyEvent.values
                    .map((f) => DropdownMenuItem(
                        value: f, child: Text(f.name.toUpperCase())))
                    .toList(),
                onChanged: (v) => setState(() => fEvent = v ?? fEvent),
              ),
            ),
          ]),
          Row(children: [
            Expanded(
              child: DropdownButtonFormField<int>(
                value: accuracy,
                decoration: const InputDecoration(labelText: 'Exactitude'),
                items: [1, 2, 3, 4]
                    .map((n) => DropdownMenuItem(value: n, child: Text('$n')))
                    .toList(),
                onChanged: aid == AidLevel.a5
                    ? null
                    : (v) => setState(() => accuracy = v ?? accuracy),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: DropdownButtonFormField<int>(
                value: fluency,
                decoration: const InputDecoration(labelText: 'Fluidité'),
                items: [1, 2, 3, 4]
                    .map((n) => DropdownMenuItem(value: n, child: Text('$n')))
                    .toList(),
                onChanged: aid == AidLevel.a5
                    ? null
                    : (v) => setState(() => fluency = v ?? fluency),
              ),
            ),
          ]),
          Wrap(spacing: 8, children: [
            FilterChip(
                label: const Text('S1 corrigée'),
                selected: autoCorrected,
                onSelected: (v) => setState(() => autoCorrected = v)),
            FilterChip(
                label: const Text('S2 répétée'),
                selected: repeatedS2,
                onSelected: (v) => setState(() => repeatedS2 = v)),
            FilterChip(
                label: const Text('F2 répétée'),
                selected: repeatedF2,
                onSelected: (v) => setState(() => repeatedF2 = v)),
          ]),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: _addAttempt,
            icon: const Icon(Icons.add),
            label: const Text('Ajouter la tentative'),
          ),
          if (attempts.isNotEmpty) ...[
            const Divider(),
            Text('Tentatives (${attempts.length})',
                style: Theme.of(context).textTheme.titleMedium),
            for (var i = 0; i < attempts.length; i++)
              ListTile(
                dense: true,
                title: Text(
                    '${i + 1}. ${attempts[i].aid.name.toUpperCase()} · E${attempts[i].accuracy ?? "-"} / F${attempts[i].fluency ?? "-"} · ${attempts[i].sLevel.name.toUpperCase()} / ${attempts[i].fEvent.name.toUpperCase()}'),
              ),
            const SizedBox(height: 8),
            Text('Résultat : $_outcomeLabel',
                style: Theme.of(context).textTheme.titleSmall),
            if (mode != 'revision') ...[
              const SizedBox(height: 4),
              Text('Répétitions : ${recommendRepetitions(history: attempts, passageLength: to - from + 1).label}'),
            ],
          ],
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: attempts.isEmpty ? null : _finish,
            icon: const Icon(Icons.check),
            label: const Text('Clôturer la séance'),
          ),
        ],
      ),
    );
  }
}

class _PassageText extends StatelessWidget {
  final String riwaya;
  final int surah;
  final int from;
  final int to;
  const _PassageText({
    required this.riwaya,
    required this.surah,
    required this.from,
    required this.to,
  });

  @override
  Widget build(BuildContext context) {
    final corpus = AppServices.instance.corpus;
    return FutureBuilder(
      future:
          riwaya == AppConstants.riwayaHafs ? corpus.loadHafs() : corpus.loadWarsh(),
      builder: (context, snap) {
        if (snap.hasError) return Text('Erreur: ${snap.error}');
        if (!snap.hasData) return const LinearProgressIndicator();
        final ayahs = snap.data!
            .where((a) => a.surah == surah && a.ayah >= from && a.ayah <= to)
            .toList();
        if (ayahs.isEmpty) return const Text('Aucun verset dans cette plage.');
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final a in ayahs)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Text('${a.surah}:${a.ayah}  ${a.text}',
                    textAlign: TextAlign.right,
                    style: const TextStyle(fontSize: 20, height: 1.7)),
              ),
          ],
        );
      },
    );
  }
}
