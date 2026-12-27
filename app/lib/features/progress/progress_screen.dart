// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';

import '../../core/app_services.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final db = AppServices.instance.db;
    return Scaffold(
      appBar: AppBar(title: const Text('Suivi & états')),
      body: FutureBuilder(
        future: Future.wait([db.allPassages(), db.select(db.evaluations).get()]),
        builder: (context, snap) {
          if (snap.hasError) return Center(child: Text('Erreur: ${snap.error}'));
          if (!snap.hasData) return const Center(child: CircularProgressIndicator());
          final passages = (snap.data![0] as List);
          final evals = (snap.data![1] as List);
          return ListView(
            padding: const EdgeInsets.all(12),
            children: [
              Text('Passages (${passages.length})', style: Theme.of(context).textTheme.titleMedium),
              if (passages.isEmpty) const Text('Aucun passage enregistré.'),
              for (final p in passages)
                ListTile(
                  dense: true,
                  title: Text('${p.riwaya} — sourate ${p.surah} : ${p.ayahStart}-${p.ayahEnd}'),
                  subtitle: Text('État: ${p.state}${p.dueAt != null ? " · dû: ${p.dueAt}" : ""}'),
                ),
              const Divider(),
              Text('Évaluations (${evals.length})', style: Theme.of(context).textTheme.titleMedium),
              if (evals.isEmpty) const Text('Aucune évaluation enregistrée.'),
              for (final e in evals)
                ListTile(
                  dense: true,
                  title: Text('${e.evaluatorType} ${e.riwaya} ${e.surah}:${e.ayahStart}-${e.ayahEnd}'),
                  subtitle: Text('Aide ${e.aidLevel ?? "-"} · Exact. ${e.accuracyScore ?? "-"} · Fluid. ${e.fluencyScore ?? "-"} · ${e.sLevel ?? "-"}'),
                ),
            ],
          );
        },
      ),
    );
  }
}
