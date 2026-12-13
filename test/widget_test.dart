import 'package:flutter_test/flutter_test.dart';

import 'package:app/main.dart';

void main() {
  testWidgets('App opens on the task splash screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const TaskApp());

    expect(find.text('Task Manager'), findsOneWidget);
  });
}
