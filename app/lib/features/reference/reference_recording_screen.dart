// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';

class ReferenceRecordingScreen extends StatelessWidget {
  const ReferenceRecordingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Banque de références (Hafs)')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Text('Enregistrement in-app guidé des 5–8 premiers cas Hafs',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Text('• L’app guidera la récitation de passages cibles.'),
          Text('• Consentement et traçabilité requis avant enregistrement.'),
          Text('• Audio stocké localement (hors dépôt), avec métadonnées/SHA-256 selon protocole.'),
          Text('• Guide de calibration intégré in-app ; tests/résultats reportés.'),
          SizedBox(height: 16),
          Card(
            child: Padding(
              padding: EdgeInsets.all(12),
              child: Text('Module en cours de réalisation (étape 4). Les enregistrements constitueront progressivement la banque de références audio.'),
            ),
          ),
        ],
      ),
    );
  }
}
