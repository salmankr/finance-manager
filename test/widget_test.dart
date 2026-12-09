import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:finance_manager/app.dart';

void main() {
  testWidgets('shows validation errors when submitting empty form',
      (tester) async {
    await tester.pumpWidget(const FinanceManagerApp());

    await tester.tap(find.text('Sign in'));
    await tester.pump();

    expect(find.text('Email is required'), findsOneWidget);
    expect(find.text('Password is required'), findsOneWidget);
  });

  testWidgets('rejects malformed email', (tester) async {
    await tester.pumpWidget(const FinanceManagerApp());

    await tester.enterText(find.byType(TextFormField).first, 'not-an-email');
    await tester.tap(find.text('Sign in'));
    await tester.pump();

    expect(find.text('Enter a valid email'), findsOneWidget);
  });
}
