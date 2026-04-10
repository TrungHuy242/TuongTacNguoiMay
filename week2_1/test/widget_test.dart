// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:music_app/app.dart';

void main() {
  testWidgets('Home screen opens and shows title', (WidgetTester tester) async {
    await tester.pumpWidget(const MusicApp());
    await tester.pump(const Duration(milliseconds: 300));

    expect(tester.takeException(), isNull);
    expect(find.text('Browse'), findsOneWidget);
    expect(find.text('Recommendation'), findsOneWidget);
    expect(find.text('Clear mind'), findsOneWidget);
    expect(find.text('Em cua ngay hom qua'), findsOneWidget);
  });
}
