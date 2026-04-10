import 'package:flutter_test/flutter_test.dart';

import 'package:week5_2/main.dart';

void main() {
  testWidgets('renders home screen', (WidgetTester tester) async {
    await tester.pumpWidget(const NatureArtApp());

    expect(find.text('Heading'), findsOneWidget);
    expect(find.text('Sub heading'), findsOneWidget);
  });
}
