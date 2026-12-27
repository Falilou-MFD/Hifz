// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';

import '../../core/app_services.dart';
import '../../core/constants.dart';

class ReadingScreen extends StatefulWidget {
  final String riwaya;
  final int surah;
  const ReadingScreen({super.key, required this.riwaya, required this.surah});

  @override
  State<ReadingScreen> createState() => _ReadingScreenState();
}

class _ReadingScreenState extends State<ReadingScreen> {
  bool showFr = false;
  bool showEn = false;
  bool showTranslit = false;
  bool showWolof = false;

  @override
  Widget build(BuildContext context) {
    final services = AppServices.instance;
    final corpus = services.corpus;
    final nonArabicAvailable =
        AppConstants.supportsNonArabicContent(widget.riwaya);
    final future = widget.riwaya == AppConstants.riwayaHafs
        ? corpus.loadHafs()
        : corpus.loadWarsh();
    final loads = <Future<dynamic>>[future];
    if (nonArabicAvailable) {
      loads.add(corpus.loadTranslations());
      loads.add(corpus.loadWolof());
    }
    return Scaffold(
      appBar: AppBar(title: Text('Lecture — Sourate ${widget.surah} (${widget.riwaya})')),
      body: FutureBuilder(
        future: Future.wait(loads),
        builder: (context, snap) {
          if (snap.hasError) return Center(child: Text('Erreur: ${snap.error}'));
          if (!snap.hasData) return const Center(child: CircularProgressIndicator());
          final all = (snap.data![0] as List).cast();
          final ayahs = all.where((a) => a.surah == widget.surah).toList();
          return Column(
            children: [
              if (nonArabicAvailable)
                Wrap(
                  spacing: 8,
                  children: [
                    FilterChip(label: const Text('FR'), selected: showFr, onSelected: (v) => setState(() => showFr = v)),
                    FilterChip(label: const Text('EN'), selected: showEn, onSelected: (v) => setState(() => showEn = v)),
                    FilterChip(label: const Text('Translit.'), selected: showTranslit, onSelected: (v) => setState(() => showTranslit = v)),
                    FilterChip(label: const Text('Wolof'), selected: showWolof, onSelected: (v) => setState(() => showWolof = v)),
                  ],
                )
              else
                Container(
                  width: double.infinity,
                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                  padding: const EdgeInsets.all(12),
                  child: const Text(AppConstants.nonArabicUnavailableForWarsh),
                ),
              const Divider(height: 1),
              Expanded(
                child: ListView.builder(
                  itemCount: ayahs.length,
                  itemBuilder: (context, i) {
                    final a = ayahs[i];
                    return Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text('${a.surah}:${a.ayah}', style: Theme.of(context).textTheme.labelMedium),
                          const SizedBox(height: 4),
                          Text(a.text, textAlign: TextAlign.right, style: const TextStyle(fontSize: 22, height: 1.8)),
                          if (nonArabicAvailable && showFr && corpus.translationFr(a.surah, a.ayah) != null)
                            Padding(padding: const EdgeInsets.only(top: 6), child: Text(corpus.translationFr(a.surah, a.ayah)!)),
                          if (nonArabicAvailable && showEn && corpus.translationEn(a.surah, a.ayah) != null)
                            Padding(padding: const EdgeInsets.only(top: 4), child: Text(corpus.translationEn(a.surah, a.ayah)!)),
                          if (nonArabicAvailable && showTranslit && corpus.transliteration(a.surah, a.ayah) != null)
                            Padding(padding: const EdgeInsets.only(top: 4), child: Text(corpus.transliteration(a.surah, a.ayah)!)),
                          if (nonArabicAvailable && showWolof)
                            Padding(padding: const EdgeInsets.only(top: 4), child: Text(corpus.wolofTranslation(a.surah, a.ayah))),
                          const Divider(),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
