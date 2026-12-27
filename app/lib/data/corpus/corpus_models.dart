class AyahRef {
  final String riwaya;
  final int surah;
  final int ayah;

  const AyahRef({required this.riwaya, required this.surah, required this.ayah});

  String get key => '$riwaya:$surah:$ayah';
}

class AyahText {
  final String riwaya;
  final int surah;
  final int ayah;
  final String text;

  const AyahText({
    required this.riwaya,
    required this.surah,
    required this.ayah,
    required this.text,
  });
}

class TranslationText {
  final String lang; // fr, en, transliteration, wolof
  final int surah;
  final int ayah;
  final String text;

  const TranslationText({
    required this.lang,
    required this.surah,
    required this.ayah,
    required this.text,
  });
}
