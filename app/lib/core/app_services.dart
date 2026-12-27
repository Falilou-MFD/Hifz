import '../data/corpus/corpus_repository.dart';
import '../data/database/app_database.dart';

class AppServices {
  AppServices._();
  static final AppServices instance = AppServices._();

  final CorpusRepository corpus = CorpusRepository();
  AppDatabase? _db;

  AppDatabase get db => _db ??= AppDatabase();

  Future<void> initCorpus() async {
    await corpus.loadHafs();
    await corpus.loadWarsh();
    await corpus.loadTranslations();
    await corpus.loadWolof();
  }
}
