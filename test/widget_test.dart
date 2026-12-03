import 'package:flutter/material.dart';
import 'package:flutter_application_1/app/app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('app builds and shows the home page with bottom navigation', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const StudyOrganizerApp());

    expect(find.byType(HomePage), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
  });
}
