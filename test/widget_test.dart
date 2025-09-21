import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:netflix_clone/main.dart';

void main() {
  testWidgets('Netflix logo appears in app bar', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Check Netflix logo in AppBar
    expect(find.byType(AppBar), findsOneWidget);
    expect(find.byType(Image), findsWidgets); // Netflix logo loaded
  });
}
