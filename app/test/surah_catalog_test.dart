import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('catalogue : 114 sourates, totaux et champs obligatoires', () {
    final raw = File('assets/catalog/surahs.json').readAsStringSync();
    final decoded = json.decode(raw) as Map<String, dynamic>;
    final surahs = decoded['surahs'] as List<dynamic>;

    expect(surahs, hasLength(114));
    var hafs = 0;
    var warsh = 0;
    for (var i = 0; i < surahs.length; i++) {
      final entry = surahs[i] as Map<String, dynamic>;
      expect(entry['number'], i + 1);
      for (final key in [
        'name_arabic',
        'name_transliteration',
        'name_fr',
        'name_en',
        'revelation_type',
      ]) {
        final value = entry[key];
        expect(value, isA<String>(), reason: 'sourate ${i + 1} : $key');
        expect((value as String).trim(), isNotEmpty,
            reason: 'sourate ${i + 1} : $key vide');
        expect(value.contains('<'), isFalse,
            reason: 'sourate ${i + 1} : balise dans $key');
      }
      expect(entry['revelation_type'], anyOf('mecquoise', 'médinoise'));
      hafs += entry['verses_hafs'] as int;
      warsh += entry['verses_warsh'] as int;
    }
    expect(hafs, 6236);
    expect(warsh, 6214);
  });
}
