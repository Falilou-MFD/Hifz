// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hifz_app/core/constants.dart';
import 'package:hifz_app/features/reading/reading_screen.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('non-Arabic content is restricted to Hafs', () {
    expect(
      AppConstants.supportsNonArabicContent(AppConstants.riwayaHafs),
      isTrue,
    );
    expect(
      AppConstants.supportsNonArabicContent(AppConstants.riwayaWarsh),
      isFalse,
    );
  });

  testWidgets('Warsh hides FR/EN/translit/wolof and shows a notice',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: ReadingScreen(riwaya: AppConstants.riwayaWarsh, surah: 1),
    ));
    await tester.runAsync(() async {
      await Future<void>.delayed(const Duration(seconds: 1));
    });
    await tester.pump(const Duration(milliseconds: 100));

    expect(
      find.text(AppConstants.nonArabicUnavailableForWarsh),
      findsOneWidget,
    );
    expect(find.text('FR'), findsNothing);
    expect(find.text('EN'), findsNothing);
    expect(find.text('Translit.'), findsNothing);
    expect(find.text('Wolof'), findsNothing);
  });
}
