import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:week15_navigation_forms/main.dart';
import 'package:week15_navigation_forms/screens/confirmation_screen.dart';

void main() {
  Future<void> submit(WidgetTester tester, String name, String email) async {
    await tester.pumpWidget(const MyApp());
    await tester.enterText(find.byType(TextFormField).at(0), name);
    await tester.enterText(find.byType(TextFormField).at(1), email);
    await tester.tap(find.widgetWithText(FilledButton, 'Submit'));
    await tester.pumpAndSettle();
  }

  testWidgets('empty fields show errors and stay on the form', (tester) async {
    await submit(tester, '   ', '');

    expect(find.text('Please enter your full name'), findsOneWidget);
    expect(find.text('Please enter your email address'), findsOneWidget);
    expect(find.byType(ConfirmationScreen), findsNothing);
  });

  for (final email in ['jane', 'jane@', 'jane@mail', 'jane@mail..com']) {
    testWidgets('malformed email "$email" is rejected', (tester) async {
      await submit(tester, 'Jane Cruz', email);

      expect(
        find.text('Enter a valid email, like name@example.com'),
        findsOneWidget,
      );
      expect(find.byType(ConfirmationScreen), findsNothing);
    });
  }

  testWidgets('valid input shows both values, Back returns', (tester) async {
    await submit(tester, 'Jane Cruz', 'jane@example.com');

    expect(find.byType(ConfirmationScreen), findsOneWidget);
    expect(find.text('Jane Cruz'), findsOneWidget);
    expect(find.text('jane@example.com'), findsOneWidget);

    await tester.tap(find.widgetWithText(FilledButton, 'Back'));
    await tester.pumpAndSettle();

    expect(find.byType(ConfirmationScreen), findsNothing);
    expect(find.text('Create Account'), findsOneWidget);
  });
}
