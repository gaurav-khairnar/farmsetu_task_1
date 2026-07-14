import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:farmsetu_task_1/main.dart';

void main() {
  testWidgets('App builds without crashing', (WidgetTester tester) async {
    await tester.pumpWidget(const FarmSetuApp());
    // Just confirms the widget tree builds - the real coverage is in
    // farms_cubit_test.dart for actual logic.
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}