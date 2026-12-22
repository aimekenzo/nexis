
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';

import 'package:mobile/main.dart';

void main() {
  testWidgets('NEXIS app launches successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const NexisApp());

    // Verify that the NEXIS application launches.
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
