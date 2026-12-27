// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';

import 'features/home/home_screen.dart';

class HifzApp extends StatelessWidget {
  final Widget? home;

  const HifzApp({super.key, this.home});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hifz',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1B5E20)),
        useMaterial3: true,
      ),
      home: home ?? const HomeScreen(),
    );
  }
}
