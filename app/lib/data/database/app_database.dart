import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import 'tables.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [Passages, Evaluations, ReferenceRecordings])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  static QueryExecutor _openConnection() {
    return driftDatabase(name: 'hifz_db');
  }

  Future<List<Passage>> allPassages() => select(passages).get();

  Future<int> upsertPassage(PassagesCompanion entry) {
    return into(passages).insertOnConflictUpdate(entry);
  }

  Future<int> addEvaluation(EvaluationsCompanion entry) {
    return into(evaluations).insert(entry);
  }

  Future<Passage?> findPassage(
      String riwaya, int surah, int ayahStart, int ayahEnd) {
    return (select(passages)
          ..where((p) =>
              p.riwaya.equals(riwaya) &
              p.surah.equals(surah) &
              p.ayahStart.equals(ayahStart) &
              p.ayahEnd.equals(ayahEnd)))
        .getSingleOrNull();
  }

  Future<List<Evaluation>> evaluationsFor(
      String riwaya, int surah, int ayahStart, int ayahEnd) {
    return (select(evaluations)
          ..where((e) =>
              e.riwaya.equals(riwaya) &
              e.surah.equals(surah) &
              e.ayahStart.equals(ayahStart) &
              e.ayahEnd.equals(ayahEnd))
          ..orderBy([(e) => OrderingTerm.desc(e.createdAt)]))
        .get();
  }
}
