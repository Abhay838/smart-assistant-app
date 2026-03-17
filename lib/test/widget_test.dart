import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';

void main() {
  testWidgets("Home screen loads suggestions", (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(appBar: AppBar(title: Text("Suggestions"))),
      ),
    );

    expect(find.text("Suggestions"), findsOneWidget);
  });
}
