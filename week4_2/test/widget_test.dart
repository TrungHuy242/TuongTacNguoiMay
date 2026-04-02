import 'package:flutter_test/flutter_test.dart';

import 'package:week4_2/main.dart';

void main() {
  testWidgets('onboarding screen renders primary CTA', (tester) async {
    await tester.pumpWidget(const Week42App());

    expect(find.text('Get Started'), findsOneWidget);
    expect(find.textContaining('More Comfortable Chat'), findsOneWidget);
  });
}
