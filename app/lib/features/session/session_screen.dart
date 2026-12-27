// ignore_for_file: deprecated_member_use
import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';

import '../../core/app_services.dart';
import '../../core/constants.dart';
import '../../core/passage_state.dart';
import '../../data/database/app_database.dart';

class SessionScreen extends StatefulWidget {
  const SessionScreen({super.key});

  @override
  State<SessionScreen> createState() => _SessionScreenState();
}

class _SessionScreenState extends State<SessionScreen> {
  String riwaya = AppConstants.riwayaHafs;
  String sessionType = 'apprentissage';
  final surahCtrl = TextEditingController(text: '1');
  final fromCtrl = TextEditingController(text: '1');
  final toCtrl = TextEditingController(text: '7');

  @override
  void dispose() {
    surahCtrl.dispose();
    fromCtrl.dispose();
    toCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Séance')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Type de séance'),
          SegmentedButton<String>(
            segments: const [
              ButtonSegment(value: 'apprentissage', label: Text('Apprentissage')),
              ButtonSegment(value: 'consolidation', label: Text('Consolidation')),
              ButtonSegment(value: 'revision', label: Text('Révision')),
            ],
            selected: {sessionType},
            onSelectionChanged: (s) => setState(() => sessionType = s.first),
          ),
          const SizedBox(height: 12),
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
          TextField(controller: surahCtrl, decoration: const InputDecoration(labelText: 'Sourate'), keyboardType: TextInputType.number),
          Row(children: [
            Expanded(child: TextField(controller: fromCtrl, decoration: const InputDecoration(labelText: 'Verset début'), keyboardType: TextInputType.number)),
            const SizedBox(width: 8),
            Expanded(child: TextField(controller: toCtrl, decoration: const InputDecoration(labelText: 'Verset fin'), keyboardType: TextInputType.number)),
          ]),
          const SizedBox(height: 12),
          const Text(
            'État initial : nouveau. L’état évolue ensuite uniquement via les '
            'séances (apprentissage, consolidation, révision) ; aucun passage '
            'n’est créé directement en « consolidé » ou « en révision ».',
          ),
          const SizedBox(height: 16),
          const Card(child: Padding(padding: EdgeInsets.all(12), child: Text(
            'Rappel: A0-A4 évaluables en mémorisation, A5 lecture assistée (non notée). '
            'Consolidation: 2 tentatives A0 consécutives ≥3/≥3 sans S1 ni F1. '
            'Hafs/Warsh séparés, clé (riwaya,sourate,verset).'))),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: () async {
              final db = AppServices.instance.db;
              final surah =
                  (int.tryParse(surahCtrl.text) ?? 1).clamp(1, 114).toInt();
              final from =
                  (int.tryParse(fromCtrl.text) ?? 1).clamp(1, 286).toInt();
              final parsedTo = int.tryParse(toCtrl.text) ?? from;
              final to =
                  (parsedTo < from ? from : parsedTo).clamp(1, 286).toInt();
              final existing = await db.findPassage(riwaya, surah, from, to);
              final initialState = existing?.state ?? PassageStates.nouveau;
              await db.upsertPassage(PassagesCompanion(
                riwaya: Value(riwaya),
                surah: Value(surah),
                ayahStart: Value(from),
                ayahEnd: Value(to),
                state: Value(initialState),
                updatedAt: Value(DateTime.now()),
              ));
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                  content: Text(
                    'Passage enregistré : $sessionType [$riwaya] $surah:$from-$to — état $initialState',
                  ),
                ));
              }
            },
            icon: const Icon(Icons.save),
            label: const Text('Enregistrer le passage'),
          ),
        ],
      ),
    );
  }
}
