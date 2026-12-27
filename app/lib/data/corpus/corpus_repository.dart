import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:xml/xml.dart';

import '../../core/constants.dart';
import '../catalog/surah_catalog.dart';
import 'corpus_models.dart';

class CorpusRepository {
  List<AyahText>? _hafs;
  List<AyahText>? _warsh;
  Map<String, String>? _fr;
  Map<String, String>? _en;
  Map<String, String>? _translit;
  Map<String, String>? _wolof;
  SurahCatalog? _catalog;

  String _tKey(int surah, int ayah) => '$surah:$ayah';

  Future<SurahCatalog> loadCatalog() async {
    return _catalog ??= await SurahCatalog.load();
  }

  Future<List<AyahText>> loadHafs() async {
    if (_hafs != null) return _hafs!;
    final xmlStr = await rootBundle.loadString('assets/corpus/hafs/tanzil-uthmani.xml');
    final doc = XmlDocument.parse(xmlStr);
    final list = <AyahText>[];
    for (final sura in doc.findAllElements('sura')) {
      final s = int.parse(sura.getAttribute('index')!);
      for (final aya in sura.findElements('aya')) {
        final a = int.parse(aya.getAttribute('index')!);
        final text = aya.getAttribute('text') ?? '';
        list.add(AyahText(riwaya: AppConstants.riwayaHafs, surah: s, ayah: a, text: text));
      }
    }
    if (list.length != AppConstants.hafsAyahCount) {
      throw StateError('Hafs count mismatch: ${list.length}');
    }
    _hafs = list;
    return list;
  }

  Future<List<AyahText>> loadWarsh() async {
    if (_warsh != null) return _warsh!;
    final raw = await rootBundle.loadString('assets/corpus/warsh/kfgqpc_warsh_v30.json');
    final data = json.decode(raw) as List<dynamic>;
    final list = <AyahText>[];
    for (final e in data) {
      final m = e as Map<String, dynamic>;
      list.add(AyahText(
        riwaya: AppConstants.riwayaWarsh,
        surah: m['sura_no'] as int,
        ayah: m['aya_no'] as int,
        text: (m['aya_text_unicode'] ?? '') as String,
      ));
    }
    if (list.length != AppConstants.warshAyahCount) {
      throw StateError('Warsh count mismatch: ${list.length}');
    }
    _warsh = list;
    return list;
  }

  Future<Map<String, String>> _loadPipeTranslation(String assetPath, String lang) async {
    final raw = await rootBundle.loadString(assetPath);
    final map = <String, String>{};
    for (final line in const LineSplitter().convert(raw)) {
      if (line.isEmpty || line.startsWith('#')) continue;
      final idx1 = line.indexOf('|');
      final idx2 = line.indexOf('|', idx1 + 1);
      if (idx1 <= 0 || idx2 <= idx1) continue;
      final surah = int.parse(line.substring(0, idx1));
      final ayah = int.parse(line.substring(idx1 + 1, idx2));
      final text = line.substring(idx2 + 1);
      map[_tKey(surah, ayah)] = text;
    }
    if (map.length != AppConstants.hafsAyahCount) {
      throw StateError('$lang count mismatch: ${map.length}');
    }
    return map;
  }

  Future<void> loadTranslations() async {
    _fr ??= await _loadPipeTranslation('assets/corpus/translations/fr.hamidullah.txt', 'fr');
    _en ??= await _loadPipeTranslation('assets/corpus/translations/en.pickthall.txt', 'en');
    _translit ??= await _loadPipeTranslation('assets/corpus/translations/en.transliteration.txt', 'transliteration');
  }

  Future<void> loadWolof() async {
    if (_wolof != null) return;
    final raw = await rootBundle.loadString('assets/corpus/wolof/quran_wolof.json');
    final data = json.decode(raw) as Map<String, dynamic>;
    final surahs = data['surahs'] as List<dynamic>;
    final map = <String, String>{};
    for (final s in surahs) {
      final sm = s as Map<String, dynamic>;
      final surah = sm['number'] as int;
      for (final v in (sm['verses'] as List<dynamic>)) {
        final vm = v as Map<String, dynamic>;
        final ayah = vm['number'] as int;
        final text = (vm['text'] ?? '') as String;
        map[_tKey(surah, ayah)] = text;
      }
    }
    _wolof = map;
  }

  String? translationFr(int surah, int ayah) => _fr?[_tKey(surah, ayah)];
  String? translationEn(int surah, int ayah) => _en?[_tKey(surah, ayah)];
  String? transliteration(int surah, int ayah) => _translit?[_tKey(surah, ayah)];

  String wolofTranslation(int surah, int ayah) {
    if (surah == AppConstants.wolofMissingSurah && ayah == AppConstants.wolofMissingAyah) {
      return AppConstants.wolofMissingTranslationLabel;
    }
    return _wolof?[_tKey(surah, ayah)] ?? AppConstants.wolofMissingTranslationLabel;
  }

  int get wolofVerseCount => _wolof?.length ?? 0;
}
