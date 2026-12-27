// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';

import '../../core/app_services.dart';
import '../../core/passage_state.dart';
import '../../data/database/app_database.dart';
import '../evaluation/evaluation_screen.dart';
import '../library/library_screen.dart';
import '../progress/progress_screen.dart';
import '../reference/reference_recording_screen.dart';
import '../session/session_flow_screen.dart';
import '../session/session_screen.dart';

class HomeScreen extends StatefulWidget {
  final Future<List<Passage>> Function()? passageLoader;

  const HomeScreen({super.key, this.passageLoader});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Future<List<Passage>>? _passages;

  @override
  void initState() {
    super.initState();
    _passages = _loadPassages();
  }

  Future<List<Passage>> _loadPassages() => (widget.passageLoader ?? _load)();

  Future<List<Passage>> _load() async {
    try {
      return await AppServices.instance.db.allPassages();
    } catch (_) {
      return const [];
    }
  }

  void _reload() {
    setState(() {
      _passages = _loadPassages();
    });
  }

  void _go(Widget page) {
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (_) => page))
        .then((_) {
      if (mounted) _reload();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hifz — Accueil')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Tableau de bord (MVP)',
              style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          const Text('Hafs 6236 / Warsh 6214 — corpus versionné, hors ligne.'),
          const SizedBox(height: 12),
          FutureBuilder<List<Passage>>(
            future: _passages,
            builder: (context, snap) {
              if (snap.connectionState == ConnectionState.waiting) {
                return const LinearProgressIndicator();
              }
              if (snap.hasError) {
                return Text('Suivi indisponible: ${snap.error}');
              }
              final passages = snap.data ?? const <Passage>[];
              final now = DateTime.now();
              final due = passages
                  .where((p) =>
                      p.dueAt != null &&
                      !p.dueAt!.isAfter(now) &&
                      p.state != PassageStates.nouveau)
                  .toList();
              final counts = <String, int>{};
              for (final p in passages) {
                counts[p.state] = (counts[p.state] ?? 0) + 1;
              }
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Aujourd’hui : ${due.length} révision(s) due(s)',
                          style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 4),
                      Text('Passages suivis : ${passages.length}'),
                      const SizedBox(height: 4),
                      for (final entry in counts.entries)
                        Text('• ${entry.key} : ${entry.value}'),
                      if (due.isNotEmpty) ...[
                        const Divider(),
                        for (final p in due.take(5))
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            dense: true,
                            title: Text(
                                '${p.riwaya} — ${p.surah}:${p.ayahStart}-${p.ayahEnd}'),
                            subtitle: Text('État: ${p.state}'),
                            trailing: const Icon(Icons.play_arrow),
                            onTap: () => _go(SessionFlowScreen(
                              initialRiwaya: p.riwaya,
                              initialSurah: p.surah,
                              initialFrom: p.ayahStart,
                              initialTo: p.ayahEnd,
                            )),
                          ),
                      ],
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 12),
          Card(child: ListTile(
            leading: const Icon(Icons.menu_book),
            title: const Text('Bibliothèque & lecture'),
            subtitle: const Text('Parcourir Hafs/Warsh, lire, trad./translit.'),
            onTap: () => _go(const LibraryScreen()),
          )),
          Card(child: ListTile(
            leading: const Icon(Icons.play_circle_outline),
            title: const Text('Séance guidée'),
            subtitle: const Text('Tentatives A0–A5, S/F, résultat et clôture'),
            onTap: () => _go(const SessionFlowScreen()),
          )),
          Card(child: ListTile(
            leading: const Icon(Icons.edit_note),
            title: const Text('Créer un passage'),
            subtitle: const Text('Type, riwāya, plage, état initial'),
            onTap: () => _go(const SessionScreen()),
          )),
          Card(child: ListTile(
            leading: const Icon(Icons.fact_check_outlined),
            title: const Text('Évaluation'),
            subtitle: const Text('Exactitude/fluidité, aides A0–A5, S/F (auto/responsable)'),
            onTap: () => _go(const EvaluationScreen()),
          )),
          Card(child: ListTile(
            leading: const Icon(Icons.track_changes),
            title: const Text('Suivi & états'),
            subtitle: const Text('Passages, états, échéances, évaluations enregistrées'),
            onTap: () => _go(const ProgressScreen()),
          )),
          Card(child: ListTile(
            leading: const Icon(Icons.mic),
            title: const Text('Banque de références (Hafs)'),
            subtitle: const Text('Enregistrement guidé 5–8 cas + guide calibration'),
            onTap: () => _go(const ReferenceRecordingScreen()),
          )),
          const SizedBox(height: 12),
          const Text(
              'États: nouveau · en apprentissage · à consolider · consolidé · en révision',
              style: TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}
