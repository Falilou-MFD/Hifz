import 'dart:convert';

import 'package:flutter/services.dart';

class SurahInfo {
  final int number;
  final String nameArabic;
  final String nameTransliteration;
  final String? nameFr;
  final String? nameEn;
  final String? nameWolof;
  final int versesHafs;
  final int versesWarsh;
  final String revelationType;

  const SurahInfo({
    required this.number,
    required this.nameArabic,
    required this.nameTransliteration,
    required this.nameFr,
    required this.nameEn,
    required this.nameWolof,
    required this.versesHafs,
    required this.versesWarsh,
    required this.revelationType,
  });

  factory SurahInfo.fromJson(Map<String, dynamic> json) {
    String? optionalString(Object? value) {
      if (value is String && value.trim().isNotEmpty) return value.trim();
      return null;
    }

    return SurahInfo(
      number: json['number'] as int,
      nameArabic: (json['name_arabic'] as String?) ?? '',
      nameTransliteration: (json['name_transliteration'] as String?) ?? '',
      nameFr: optionalString(json['name_fr']),
      nameEn: optionalString(json['name_en']),
      nameWolof: optionalString(json['name_wolof']),
      versesHafs: (json['verses_hafs'] as num).toInt(),
      versesWarsh: (json['verses_warsh'] as num).toInt(),
      revelationType: (json['revelation_type'] as String?) ?? '',
    );
  }
}

class SurahCatalog {
  final List<SurahInfo> surahs;

  const SurahCatalog(this.surahs);

  SurahInfo? byNumber(int number) {
    for (final surah in surahs) {
      if (surah.number == number) return surah;
    }
    return null;
  }

  static Future<SurahCatalog> load() async {
    final raw = await rootBundle.loadString('assets/catalog/surahs.json');
    final decoded = json.decode(raw) as Map<String, dynamic>;
    final entries = decoded['surahs'] as List<dynamic>;
    final surahs = entries
        .map((entry) => SurahInfo.fromJson(entry as Map<String, dynamic>))
        .toList(growable: false);
    if (surahs.length != 114) {
      throw StateError('Surah catalog count mismatch: ${surahs.length}');
    }
    return SurahCatalog(surahs);
  }
}
