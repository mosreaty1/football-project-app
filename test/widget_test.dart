import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:striq/main.dart';

void main() {
  testWidgets('Home screen renders with bottom navigation', (WidgetTester tester) async {
    await tester.pumpWidget(const StriqApp());
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('MATCH'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.sports_soccer));
    await tester.pumpAndSettle();

    expect(find.text('Matches'), findsOneWidget);
    expect(find.text('Football Leagues'), findsOneWidget);
  });
}
