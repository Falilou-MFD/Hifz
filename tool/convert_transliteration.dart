import 'dart:convert';
import 'dart:io';

const Map<String, String> _perChar = {
  'a': 'ā',
  'i': 'ī',
  'u': 'ū',
  'h': 'ḥ',
  's': 'ṣ',
  'd': 'ḍ',
  't': 'ṭ',
  'z': 'ẓ',
  'S': 'ṣ',
};

const List<List<int>> _sampleRanges = [
  [1, 1, 7],
  [2, 1, 20],
  [2, 22, 22],
  [2, 28, 28],
  [112, 1, 4],
];

String _tokenize(String source, {required bool emphatic}) {
  final out = StringBuffer();
  var i = 0;
  while (i < source.length) {
    final rest = source.substring(i);
    if (emphatic && rest.startsWith('thth')) {
      out.write('ẓẓ');
      i += 4;
      continue;
    }
    if (emphatic && rest.startsWith('th')) {
      out.write('ẓ');
      i += 2;
      continue;
    }
    if (!emphatic && rest.startsWith('Th')) {
      out.write('Dh');
      i += 2;
      continue;
    }
    if (!emphatic && rest.startsWith('th')) {
      out.write('dh');
      i += 2;
      continue;
    }
    if (!emphatic && rest.startsWith('sh')) {
      out.write('sh');
      i += 2;
      continue;
    }
    if (!emphatic && rest.startsWith('dh')) {
      out.write('dh');
      i += 2;
      continue;
    }
    if (!emphatic && rest.startsWith('kh')) {
      out.write('kh');
      i += 2;
      continue;
    }
    final ch = source[i];
    out.write(_perChar[ch] ?? ch);
    i += 1;
  }
  return out.toString();
}

String convert(String text) {
  var value = text.replaceAll(
    RegExp(r'<b>.*?</b>', caseSensitive: false, dotAll: true),
    '',
  );
  value = value.replaceAllMapped(
    RegExp(r'<i>\s*<u>(.*?)</u>\s*</i>',
        caseSensitive: false, dotAll: true),
    (m) => _tokenize(m.group(1)!, emphatic: true),
  );
  value = value.replaceAllMapped(
    RegExp(r'<u>(.*?)</u>', caseSensitive: false, dotAll: true),
    (m) => _tokenize(m.group(1)!, emphatic: false),
  );
  value = value.replaceAll(
    RegExp(r'</?(?:i|strong)>', caseSensitive: false),
    '',
  );
  return value
      .replaceAll('AA', 'ʿ')
      .replaceAll('ee', 'ī')
      .replaceAll('oo', 'ū');
}

bool _inSample(int surah, int ayah) {
  for (final range in _sampleRanges) {
    if (surah == range[0] && ayah >= range[1] && ayah <= range[2]) {
      return true;
    }
  }
  return false;
}

void main(List<String> args) {
  final writeAll = args.contains('--all');
  final sourceFile = File('data/translations/en.transliteration.txt');
  if (!sourceFile.existsSync()) {
    stderr.writeln('Source introuvable: ${sourceFile.path}');
    exitCode = 1;
    return;
  }

  final lines = const LineSplitter().convert(sourceFile.readAsStringSync());
  final converted = <String>[];
  final sample = <String>[];
  var invalid = 0;
  var comments = 0;

  for (final line in lines) {
    if (line.isEmpty) continue;
    if (line.startsWith('#')) {
      comments++;
      continue;
    }
    final i1 = line.indexOf('|');
    final i2 = i1 < 0 ? -1 : line.indexOf('|', i1 + 1);
    if (i1 <= 0 || i2 <= i1) {
      invalid++;
      continue;
    }
    final surah = int.parse(line.substring(0, i1));
    final ayah = int.parse(line.substring(i1 + 1, i2));
    final raw = line.substring(i2 + 1);
    final text = convert(raw);
    converted.add('$surah|$ayah|$text');
    if (_inSample(surah, ayah)) {
      sample.add('| $surah:$ayah | `$raw` | `$text` |');
    }
  }

  final outAll = File(
    'app/assets/corpus/translations/en.transliteration.unicode.txt',
  );
  final outSample = File(
    'docs/echantillons/transliteration_tanzil_echantillon.md',
  );

  if (writeAll) {
    outAll.writeAsStringSync('${converted.join('\n')}\n');
  }

  final sampleBody = StringBuffer()
    ..writeln('# Échantillon — translittération Tanzil convertie')
    ..writeln()
    ..writeln(
      'Statut : **PROPOSITION — À VÉRIFIER**. '
      'Source : `data/translations/en.transliteration.txt` (non modifiée).',
    )
    ..writeln()
    ..writeln('| Verset | Source (balises) | Conversion proposée |')
    ..writeln('|---|---|---|')
    ..writeln(sample.join('\n'));
  outSample.writeAsStringSync(sampleBody.toString());

  final remainingTags =
      converted.where((l) => l.contains('<') || l.contains('>')).length;
  stdout.writeln('Lignes converties : ${converted.length}');
  stdout.writeln('Commentaires      : $comments');
  stdout.writeln('Lignes invalides   : $invalid');
  stdout.writeln('Balises restantes  : $remainingTags');
  stdout.writeln('Échantillon        : ${outSample.path}');
  if (writeAll) {
    stdout.writeln('Asset complet      : ${outAll.path}');
  }
}
