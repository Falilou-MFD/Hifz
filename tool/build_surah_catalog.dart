import 'dart:convert';
import 'dart:io';

String readUtf8(String path) => File(path).readAsStringSync();

String unescapeXml(String value) => value
    .replaceAll('&amp;', '&')
    .replaceAll('&lt;', '<')
    .replaceAll('&gt;', '>')
    .replaceAll('&quot;', '"')
    .replaceAll('&apos;', "'");

void main() {
  final xml = readUtf8('data/hafs/tanzil-uthmani.xml');
  final suraMatches = RegExp(
    r'<sura index="(\d+)" name="([^"]*)">([\s\S]*?)</sura>',
  ).allMatches(xml).toList(growable: false);

  final hafsNames = <int, String>{};
  final hafsCounts = <int, int>{};
  for (final match in suraMatches) {
    final number = int.parse(match.group(1)!);
    hafsNames[number] = unescapeXml(match.group(2)!);
    hafsCounts[number] = RegExp(r'<aya\s').allMatches(match.group(3)!).length;
  }

  final warshRaw = jsonDecode(readUtf8('data/warsh/kfgqpc_warsh_v30.json'));
  final warshCounts = <int, int>{};
  if (warshRaw is List) {
    for (final entry in warshRaw) {
      if (entry is! Map) continue;
      final sura = entry['sura_no'];
      if (sura is! num) continue;
      final key = sura.toInt();
      warshCounts[key] = (warshCounts[key] ?? 0) + 1;
    }
  }

  final alquranRaw = jsonDecode(readUtf8('data/catalog/alquran_surah.json'));
  final alquran = <int, Map>{};
  final data = alquranRaw is Map ? alquranRaw['data'] : null;
  if (data is List) {
    for (final entry in data) {
      if (entry is Map && entry['number'] is num) {
        alquran[(entry['number'] as num).toInt()] = entry;
      }
    }
  }

  final quranComRaw =
      jsonDecode(readUtf8('data/catalog/quran_com_chapters_fr.json'));
  final french = <int, String>{};
  final frenchPlace = <int, String>{};
  final chapters = quranComRaw is Map ? quranComRaw['chapters'] : null;
  if (chapters is List) {
    for (final entry in chapters) {
      if (entry is! Map || entry['id'] is! num) continue;
      final number = (entry['id'] as num).toInt();
      final translated = entry['translated_name'];
      if (translated is Map &&
          translated['language_name'] == 'french' &&
          translated['name'] is String) {
        french[number] = translated['name'] as String;
      }
      final place = entry['revelation_place'];
      if (place is String && place.isNotEmpty) frenchPlace[number] = place;
    }
  }

  final wolofRaw = jsonDecode(readUtf8('wolof/quran_wolof.json'));
  final wolof = <int, String>{};
  final surahs = wolofRaw is Map ? wolofRaw['surahs'] : null;
  if (surahs is List) {
    for (final entry in surahs) {
      if (entry is! Map || entry['number'] is! num) continue;
      final name = entry['name_wolof'];
      if (name is String && name.trim().isNotEmpty) {
        wolof[(entry['number'] as num).toInt()] = name.trim();
      }
    }
  }

  String revelationType(Object? source) {
    final value = source?.toString().toLowerCase() ?? '';
    if (value.contains('medin')) return 'médinoise';
    if (value.contains('mec') || value.contains('makk')) return 'mecquoise';
    return 'à vérifier';
  }

  final catalog = <Map<String, Object?>>[];
  final warnings = <String>[];
  var totalHafs = 0;
  var totalWarsh = 0;

  for (var number = 1; number <= 114; number++) {
    final api = alquran[number];
    final hafsCount = hafsCounts[number] ?? 0;
    final warshCount = warshCounts[number] ?? 0;
    totalHafs += hafsCount;
    totalWarsh += warshCount;

    final apiCount = api?['numberOfAyahs'];
    if (apiCount is num && apiCount.toInt() != hafsCount) {
      warnings.add(
        'Sourate $number : Hafs local=$hafsCount, API=${apiCount.toInt()}',
      );
    }
    if (hafsCount == 0) warnings.add('Sourate $number : aucun verset Hafs');
    if (warshCount == 0) warnings.add('Sourate $number : aucun verset Warsh');
    if (french[number] == null) warnings.add('Sourate $number : nom FR absent');
    if (api?['englishName'] == null) {
      warnings.add('Sourate $number : translittération absente');
    }

    catalog.add({
      'number': number,
      'name_arabic': hafsNames[number] ?? '',
      'name_transliteration': api?['englishName'],
      'name_fr': french[number],
      'name_en': api?['englishNameTranslation'],
      'name_wolof': wolof[number],
      'verses_hafs': hafsCount,
      'verses_warsh': warshCount,
      'revelation_type':
          revelationType(api?['revelationType'] ?? frenchPlace[number]),
    });
  }

  if (totalHafs != 6236) warnings.add('Total Hafs=$totalHafs (attendu 6236)');
  if (totalWarsh != 6214) warnings.add('Total Warsh=$totalWarsh (attendu 6214)');
  if (catalog.length != 114) warnings.add('Catalogue=${catalog.length} (attendu 114)');

  final output = {
    'metadata': {
      'generated_at': DateTime.now().toUtc().toIso8601String(),
      'generator': 'tool/build_surah_catalog.dart',
      'sources': {
        'arabic_names': 'data/hafs/tanzil-uthmani.xml (Tanzil Uthmani v1.1)',
        'transliteration_en': 'https://api.alquran.cloud/v1/surah',
        'name_en': 'https://api.alquran.cloud/v1/surah',
        'name_fr': 'https://api.quran.com/api/v4/chapters?language=fr',
        'name_wolof': 'wolof/quran_wolof.json',
        'verses_hafs': 'data/hafs/tanzil-uthmani.xml',
        'verses_warsh': 'data/warsh/kfgqpc_warsh_v30.json',
        'revelation_type': 'https://api.alquran.cloud/v1/surah',
      },
      'integrity': 'voir data/catalog/README.md (SHA-256 des sources)',
      'notes':
          'Noms arabes alignés sur le corpus Hafs. Noms FR/EN/translittération '
              'et type de révélation issus de sources externes : à vérifier.',
    },
    'surahs': catalog,
  };

  final file = File('app/assets/catalog/surahs.json');
  file.parent.createSync(recursive: true);
  file.writeAsStringSync(
    const JsonEncoder.withIndent('  ').convert(output),
    encoding: utf8,
  );

  stdout.writeln('Catalogue écrit : ${file.path}');
  stdout.writeln('Sourates : ${catalog.length}');
  stdout.writeln('Versets Hafs : $totalHafs (attendu 6236)');
  stdout.writeln('Versets Warsh : $totalWarsh (attendu 6214)');
  if (warnings.isEmpty) {
    stdout.writeln('Aucun avertissement.');
  } else {
    stdout.writeln('Avertissements (${warnings.length}) :');
    for (final warning in warnings) {
      stdout.writeln('- $warning');
    }
  }
}
