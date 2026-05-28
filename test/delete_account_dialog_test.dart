import 'package:chessever2/utils/responsive_helper.dart';
import 'package:chessever2/widgets/hamburger_menu/delete_account_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

void main() {
  testWidgets('delete account dialog warns and requires acknowledgement', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          home: Builder(
            builder: (context) {
              ResponsiveHelper.init(context);
              return Scaffold(
                body: TextButton(
                  onPressed: () => showDeleteAccountDialog(context),
                  child: const Text('Open delete dialog'),
                ),
              );
            },
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open delete dialog'));
    await tester.pumpAndSettle();

    expect(find.text('Delete Account?'), findsOneWidget);
    expect(
      find.text(
        'This action is permanent and cannot be undone. All your data, history, and preferences will be lost forever.',
      ),
      findsOneWidget,
    );
    expect(find.text('I understand the consequences'), findsOneWidget);

    final deleteButton = tester.widget<TextButton>(
      find.widgetWithText(TextButton, 'Delete'),
    );
    expect(deleteButton.onPressed, isNull);

    await tester.tap(find.text('I understand the consequences'));
    await tester.pumpAndSettle();

    final acknowledgedDeleteButton = tester.widget<TextButton>(
      find.widgetWithText(TextButton, 'Delete'),
    );
    expect(acknowledgedDeleteButton.onPressed, isNotNull);
  });
}
