// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';

import '../../core/app_services.dart';
import '../../core/constants.dart';
import '../../data/catalog/surah_catalog.dart';
import '../../data/corpus/corpus_models.dart';
import '../reading/reading_screen.dart';

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  String riwaya = AppConstants.riwayaHafs;
  int? selectedSurah;
  late final Future<SurahCatalog> _catalog;

  @override
  void initState() {
    super.initState();
    _catalog = AppServices.instance.corpus.loadCatalog();
  }

  @override
  Widget build(BuildContext context) {
    final corpus = AppServices.instance.corpus;
    return Scaffold(
      appBar: AppBar(title: const Text('Bibliothèque')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'hafs', label: Text('Hafs')),
                ButtonSegment(value: 'warsh', label: Text('Warsh')),
              ],
              selected: {riwaya},
              onSelectionChanged: (s) => setState(() {
                riwaya = s.first;
                selectedSurah = null;
              }),
            ),
          ),
          Expanded(
            child: FutureBuilder<SurahCatalog>(
              future: _catalog,
              builder: (context, catalogSnap) {
                final catalog = catalogSnap.data;
                return FutureBuilder<List<AyahText>>(
                  future: riwaya == AppConstants.riwayaHafs
                      ? corpus.loadHafs()
                      : corpus.loadWarsh(),
                  builder: (context, snap) {
                    if (!snap.hasData) {
                      if (snap.hasError) {
                        return Center(child: Text('Erreur: ${snap.error}'));
                      }
                      return const Center(child: CircularProgressIndicator());
                    }
                    final ayahs = snap.data!;
                    final surahs = ayahs.map((e) => e.surah).toSet().toList()
                      ..sort();
                    return ListView.builder(
                      itemCount: surahs.length,
                      itemBuilder: (context, i) {
                        final s = surahs[i];
                        final info = catalog?.byNumber(s);
                        final count = (riwaya == AppConstants.riwayaHafs
                                ? info?.versesHafs
                                : info?.versesWarsh) ??
                            ayahs.where((a) => a.surah == s).length;
                        final arabic = info?.nameArabic;
                        final arabicName =
                            (arabic == null || arabic.isEmpty) ? null : arabic;
                        final fr = info?.nameFr;
                        return ListTile(
                          leading: CircleAvatar(child: Text('$s')),
                          title: Text(info?.nameTransliteration ?? 'Sourate $s'),
                          subtitle: Text([
                            ?arabicName,
                            ?fr,
                            '$count versets ($riwaya)',
                            if (info != null) info.revelationType,
                          ].join(' · ')),
                          onTap: () {
                            Navigator.of(context).push(MaterialPageRoute(
                              builder: (_) =>
                                  ReadingScreen(riwaya: riwaya, surah: s),
                            ));
                          },
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
