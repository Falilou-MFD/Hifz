// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:hifz_app/app.dart';
import 'package:hifz_app/data/database/app_database.dart';
import 'package:hifz_app/features/home/home_screen.dart';

Future<List<Passage>> _emptyPassages() async => const [];

void main() {
  testWidgets('App boots to home screen', (WidgetTester tester) async {
    await tester.pumpWidget(
      HifzApp(home: HomeScreen(passageLoader: _emptyPassages)),
    );
    expect(find.textContaining('Hifz'), findsWidgets);
    expect(find.text('Bibliothèque & lecture'), findsOneWidget);
    expect(find.text('Séance guidée'), findsOneWidget);
    expect(find.text('Évaluation'), findsOneWidget);
  });
}
