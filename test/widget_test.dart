import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:api_demo_flutter/main.dart';

void main() {
  testWidgets('App renders without crashing', (WidgetTester tester) async {
    await tester.pumpWidget(const ApiDemoApp());
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
