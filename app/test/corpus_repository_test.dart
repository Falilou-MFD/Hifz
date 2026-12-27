import 'package:flutter_test/flutter_test.dart';
import 'package:hifz_app/core/constants.dart';
import 'package:hifz_app/data/corpus/corpus_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('loads Hafs corpus with correct count and bounds', () async {
    final repo = CorpusRepository();
    final hafs = await repo.loadHafs();
    expect(hafs.length, AppConstants.hafsAyahCount);
    expect(hafs.first.surah, 1);
    expect(hafs.first.ayah, 1);
    expect(hafs.last.surah, 114);
    expect(hafs.last.ayah, 6);
  });

  test('loads Warsh corpus with correct count and bounds', () async {
    final repo = CorpusRepository();
    final warsh = await repo.loadWarsh();
    expect(warsh.length, AppConstants.warshAyahCount);
    expect(warsh.first.surah, 1);
    expect(warsh.first.ayah, 1);
    expect(warsh.last.surah, 114);
    expect(warsh.last.ayah, 6);
  });

  test('loads translations/transliteration and wolof missing 20:46', () async {
    final repo = CorpusRepository();
    await repo.loadTranslations();
    await repo.loadWolof();
    expect(repo.translationFr(1, 1), isNotNull);
    expect(repo.translationEn(1, 1), isNotNull);
    expect(repo.transliteration(1, 1), isNotNull);
    expect(repo.wolofVerseCount, AppConstants.hafsAyahCount - 1);
    expect(repo.wolofTranslation(20, 46), AppConstants.wolofMissingTranslationLabel);
    expect(repo.wolofTranslation(20, 45), isNot(contains('indisponible')));
  });
}
