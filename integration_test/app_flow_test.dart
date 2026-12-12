import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/services.dart';
import 'package:integration_test/integration_test.dart';
import 'package:fittrack/main.dart' as app;
import 'package:fittrack/screens/workouts.dart';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('actual Android six-screen flow and evidence', (tester) async {
    app.main();
    await tester.pumpAndSettle();
    await binding.convertFlutterSurfaceToImage();
    await tester.pumpAndSettle();
    Future<void> capture(String name, int seconds) async {
      await binding.takeScreenshot(name);
      await tester.runAsync(
        () => Future<void>.delayed(Duration(seconds: seconds)),
      );
    }

    await capture('01-welcome', 12);
    await tester.ensureVisible(find.byKey(const Key('start')));
    await tester.tap(find.byKey(const Key('start')));
    await tester.pumpAndSettle();
    expect(find.text('20 / 45 min'), findsOneWidget);
    await capture('02-dashboard', 14);
    await tester.tap(find.text('Workouts').last);
    await tester.pumpAndSettle();
    await capture('03-workouts', 10);
    await tester.tap(find.widgetWithText(ChoiceChip, 'Recovery'));
    await tester.pumpAndSettle();
    expect(find.byType(WorkoutCard), findsOneWidget);
    await capture('03-filtered', 6);
    await tester.tap(find.byType(WorkoutCard));
    await tester.pumpAndSettle();
    await capture('04-details', 12);
    await tester.ensureVisible(find.text('Log this workout'));
    await tester.tap(find.text('Log this workout'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const Key('save-activity')));
    await tester.tap(find.byKey(const Key('save-activity')));
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Today').last);
    await tester.pumpAndSettle();
    expect(find.text('30 / 45 min'), findsOneWidget);
    await tester.ensureVisible(find.byKey(const Key('log-activity')));
    await tester.tap(find.byKey(const Key('log-activity')));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const Key('save-activity')));
    await tester.tap(find.byKey(const Key('save-activity')));
    await tester.pumpAndSettle();
    await capture('05-validation', 12);
    expect(find.text('Enter an activity name.'), findsOneWidget);
    await tester.enterText(
      find.byKey(const Key('activity-name')),
      'Afternoon walk',
    );
    await tester.enterText(find.byKey(const Key('activity-minutes')), '20');
    // Hide the keyboard before saving and capturing feedback.
    await SystemChannels.textInput.invokeMethod<void>('TextInput.hide');
    await tester.pumpAndSettle();
    await capture('05-filled', 6);
    await tester.ensureVisible(find.byKey(const Key('save-activity')));
    await tester.tap(find.byKey(const Key('save-activity')));
    await tester.pumpAndSettle();
    expect(find.text('50 / 45 min'), findsOneWidget);
    await capture('05-saved', 10);
    await tester.tap(find.text('Profile').last);
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ChoiceChip, '210 min'));
    await tester.pumpAndSettle();
    await capture('06-profile', 8);
    await tester.ensureVisible(find.text('Privacy comes first'));
    await capture('06-privacy', 6);
    await tester.tap(find.text('Today').last);
    await tester.pumpAndSettle();
    // The host rotates the emulator at this capture for genuine landscape evidence.
    await capture('rotate-now', 5);
    await tester.pumpAndSettle();
    await capture('07-responsive', 14);
    expect(tester.takeException(), isNull);
  });
}
