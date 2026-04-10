import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';

import 'package:week7_2/main.dart';

void main() {
  final viewports = <Size>[
    const Size(280, 653),
    const Size(320, 640),
    const Size(375, 812),
    const Size(430, 932),
    const Size(768, 1024),
    const Size(1024, 1366),
  ];

  testWidgets('Travlog landing page stays stable across common device sizes',
      (tester) async {
    for (final viewport in viewports) {
      await tester.binding.setSurfaceSize(viewport);
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(const TravlogApp());
      await tester.pumpAndSettle();

      expect(find.text('Travlog'), findsWidgets);
      expect(find.text('Explore top destination'), findsOneWidget);
      expect(find.text('Trust our clients'), findsOneWidget);
      expect(tester.takeException(), isNull, reason: 'Viewport: $viewport');
    }
  });
}
