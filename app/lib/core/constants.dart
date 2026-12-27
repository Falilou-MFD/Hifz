class AppConstants {
  static const int hafsAyahCount = 6236;
  static const int warshAyahCount = 6214;
  static const int hafsSurahCount = 114;
  static const int warshSurahCount = 114;

  static const String riwayaHafs = 'hafs';
  static const String riwayaWarsh = 'warsh';

  static const String wolofMissingTranslationLabel = 'traduction indisponible';
  static const int wolofMissingSurah = 20;
  static const int wolofMissingAyah = 46;

  static const int audioBitrateDefault = 128;
  static const int audioBitrateFallback = 64;

  static const String nonArabicUnavailableForWarsh =
      'Traductions, translittération et wolof indisponibles pour la riwāya '
      'Warsh : les sources actuelles sont alignées sur la numérotation Hafs.';

  static bool supportsNonArabicContent(String riwaya) =>
      riwaya == riwayaHafs;
}
