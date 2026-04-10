import 'package:flutter_test/flutter_test.dart';
import 'package:week7_1/app.dart';

void main() {
  testWidgets('renders Travlog landing content', (tester) async {
    await tester.pumpWidget(const Week71App());
    await tester.pumpAndSettle();

    expect(find.text('Travlog'), findsWidgets);
    expect(find.textContaining('Travel'), findsWidgets);
    expect(find.text('Get Started'), findsWidgets);
  });
}
