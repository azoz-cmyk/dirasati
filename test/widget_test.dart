
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/app/app.dart';

void main() {
  testWidgets('Study Organizer app displays welcome message', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const StudyOrganizerApp());

    expect(
      find.text('مرحباً بك في تطبيق موادي الدراسية'),
      findsOneWidget,
    );
  });
}
