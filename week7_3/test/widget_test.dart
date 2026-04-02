import 'package:flutter_test/flutter_test.dart';

import 'package:week7_3/app.dart';

void main() {
  testWidgets('renders the splash screen from week7_3', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const Week73App());

    expect(find.text('Food Ordering App'), findsOneWidget);
    expect(find.text('Get a meal'), findsOneWidget);
  });
}
