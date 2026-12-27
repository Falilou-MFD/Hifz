// ignore_for_file: deprecated_member_use
import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';

import '../../core/app_services.dart';
import '../../core/constants.dart';
import '../../core/evaluation_models.dart';
import '../../core/passage_state.dart';
import '../../core/review_schedule.dart';
import '../../data/database/app_database.dart';

class EvaluationScreen extends StatefulWidget {
  const EvaluationScreen({super.key});

  @override
  State<EvaluationScreen> createState() => _EvaluationScreenState();
}

class _EvaluationScreenState extends State<EvaluationScreen> {
  String riwaya = AppConstants.riwayaHafs;
  String evaluator = 'self';
  String aid = 'A0';
  String sLevel = 'S0';
  int accuracy = 4;
  int fluency = 4;
  bool autoCorrige = false;
  final surahCtrl = TextEditingController(text: '1');
  final fromCtrl = TextEditingController(text: '1');
  final toCtrl = TextEditingController(text: '7');
  final notesCtrl = TextEditingController();

  @override
  void dispose() {
    surahCtrl.dispose();
    fromCtrl.dispose();
    toCtrl.dispose();
    notesCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Évaluation')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Riwāya'),
          SegmentedButton<String>(
            segments: const [
              ButtonSegment(value: 'hafs', label: Text('Hafs')),
              ButtonSegment(value: 'warsh', label: Text('Warsh')),
            ],
            selected: {riwaya},
            onSelectionChanged: (s) => setState(() => riwaya = s.first),
          ),
          const SizedBox(height: 12),
          const Text('Évaluateur'),
          SegmentedButton<String>(
            segments: const [
              ButtonSegment(value: 'self', label: Text('Auto')),
              ButtonSegment(value: 'responsable', label: Text('Responsable')),
            ],
            selected: {evaluator},
            onSelectionChanged: (s) => setState(() => evaluator = s.first),
          ),
          const SizedBox(height: 12),
          TextField(controller: surahCtrl, decoration: const InputDecoration(labelText: 'Sourate'), keyboardType: TextInputType.number),
          Row(children: [
            Expanded(child: TextField(controller: fromCtrl, decoration: const InputDecoration(labelText: 'Verset début'), keyboardType: TextInputType.number)),
            const SizedBox(width: 8),
            Expanded(child: TextField(controller: toCtrl, decoration: const InputDecoration(labelText: 'Verset fin'), keyboardType: TextInputType.number)),
          ]),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            value: aid,
            decoration: const InputDecoration(labelText: 'Niveau d’aide'),
            items: const ['A0','A1','A2','A3','A4','A5']
                .map((a) => DropdownMenuItem(value: a, child: Text(a))).toList(),
            onChanged: (v) => setState(() => aid = v ?? aid),
          ),
          const SizedBox(height: 8),
          Row(children: [
            Expanded(child: DropdownButtonFormField<int>(
              value: accuracy,
              decoration: const InputDecoration(labelText: 'Exactitude (1-4)'),
              items: [1,2,3,4].map((n) => DropdownMenuItem(value: n, child: Text('$n'))).toList(),
              onChanged: aid == 'A5' ? null : (v) => setState(() => accuracy = v ?? accuracy),
            )),
            const SizedBox(width: 8),
            Expanded(child: DropdownButtonFormField<int>(
              value: fluency,
              decoration: const InputDecoration(labelText: 'Fluidité (1-4)'),
              items: [1,2,3,4].map((n) => DropdownMenuItem(value: n, child: Text('$n'))).toList(),
              onChanged: aid == 'A5' ? null : (v) => setState(() => fluency = v ?? fluency),
            )),
          ]),
          if (aid == 'A5') const Padding(
            padding: EdgeInsets.only(top: 4),
            child: Text('A5: lecture assistée, non évaluée en mémorisation.', style: TextStyle(fontStyle: FontStyle.italic)),
          ),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            value: sLevel,
            decoration: const InputDecoration(labelText: 'Niveau sémantique (S)'),
            items: const ['S0','S1','S2','S3']
                .map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
            onChanged: (v) => setState(() => sLevel = v ?? sLevel),
          ),
          SwitchListTile(
            title: const Text('Auto-corrigé (flag, compté en S)'),
            value: autoCorrige,
            onChanged: (v) => setState(() => autoCorrige = v),
          ),
          TextField(controller: notesCtrl, maxLines: 3, decoration: const InputDecoration(labelText: 'Notes')),
          const SizedBox(height: 12),
          Card(child: Padding(padding: const EdgeInsets.all(12), child: Text(
            'Référence: Hafs ${AppConstants.hafsAyahCount} / Warsh ${AppConstants.warshAyahCount} versets. '
            'Évaluations auto et responsable séparées, sans moyenne combinée.'))),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: () async {
              final surah = int.tryParse(surahCtrl.text) ?? 1;
              final from = int.tryParse(fromCtrl.text) ?? 1;
              final to = int.tryParse(toCtrl.text) ?? from;
              final db = AppServices.instance.db;
              await db.addEvaluation(EvaluationsCompanion(
                riwaya: Value(riwaya),
                surah: Value(surah),
                ayahStart: Value(from),
                ayahEnd: Value(to),
                evaluatorType: Value(evaluator),
                accuracyScore: aid == 'A5' ? const Value(null) : Value(accuracy),
                fluencyScore: aid == 'A5' ? const Value(null) : Value(fluency),
                aidLevel: Value(aid),
                sLevel: Value(sLevel),
                autoCorrige: Value(autoCorrige),
                notes: Value(notesCtrl.text.isEmpty ? null : notesCtrl.text),
              ));

              final attempt = Attempt(
                aid: AidLevel.values.byName(aid.toLowerCase()),
                accuracy: aid == 'A5' ? null : accuracy,
                fluency: aid == 'A5' ? null : fluency,
                sLevel: SemanticLevel.values.byName(sLevel.toLowerCase()),
                autoCorrected: autoCorrige,
              );
              final existing = await db.findPassage(riwaya, surah, from, to);
              final step = existing?.reviewStep ?? 0;
              final decision = decideReview(attempt: attempt, currentStep: step);
              final now = DateTime.now();
              String nextState = existing?.state ?? PassageStates.enApprentissage;
              switch (decision.outcome) {
                case ReviewOutcome.practice:
                  break;
                case ReviewOutcome.failure:
                  nextState = PassageStates.aConsolider;
                case ReviewOutcome.successNet:
                  if (existing?.state == PassageStates.consolide ||
                      existing?.state == PassageStates.enRevision) {
                    nextState = PassageStates.enRevision;
                  }
                case ReviewOutcome.successWithReserve:
                  break;
              }
              await db.upsertPassage(PassagesCompanion(
                riwaya: Value(riwaya),
                surah: Value(surah),
                ayahStart: Value(from),
                ayahEnd: Value(to),
                state: Value(nextState),
                reviewStep: Value(decision.nextStep),
                dueAt: decision.outcome == ReviewOutcome.practice
                    ? Value(existing?.dueAt)
                    : Value(now.add(Duration(days: decision.intervalDays))),
                updatedAt: Value(now),
              ));

              if (context.mounted) {
                final note = aid == 'A5'
                    ? 'A5 (non notée)'
                    : '$accuracy/$fluency, $aid, $sLevel';
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                  content: Text(
                      'Évaluation $evaluator [$riwaya] $surah:$from-$to enregistrée: $note → ${decision.outcome.name}, état $nextState'),
                ));
              }
            },
            icon: const Icon(Icons.save),
            label: const Text('Enregistrer l’évaluation'),
          ),
        ],
      ),
    );
  }
}
