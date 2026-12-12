import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fittrack/main.dart';
import 'package:fittrack/models/fitness.dart';
import 'package:fittrack/screens/log_activity.dart';
import 'package:fittrack/screens/workouts.dart';
import 'package:fittrack/theme.dart';

Future<void> start(
  WidgetTester tester, {
  FitnessState? state,
  TargetPlatform? platform,
}) async {
  await tester.pumpWidget(FitTrackApp(state: state, platform: platform));
  await tester.ensureVisible(find.byKey(const Key('start')));
  await tester.tap(find.byKey(const Key('start')));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('startup, navigation, category filtering, details and profile', (
    tester,
  ) async {
    await start(tester);
    expect(find.text('Your day, in motion.'), findsOneWidget);
    await tester.tap(find.text('Workouts').last);
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ChoiceChip, 'Recovery'));
    await tester.pumpAndSettle();
    expect(find.byType(WorkoutCard), findsOneWidget);
    expect(find.text('Evening stretch'), findsOneWidget);
    await tester.tap(find.byType(WorkoutCard));
    await tester.pumpAndSettle();
    expect(find.text('Workout details'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Profile').last);
    await tester.pumpAndSettle();
    expect(find.text('Alex Morgan'), findsOneWidget);
    await tester.tap(find.widgetWithText(ChoiceChip, '210 min'));
    await tester.pumpAndSettle();
    expect(
      find.text('210 minutes · A personal demo preference'),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });
  testWidgets('invalid entry retains errors; valid entry updates dashboard', (
    tester,
  ) async {
    final state = FitnessState();
    await start(tester, state: state);
    await tester.ensureVisible(find.byKey(const Key('log-activity')));
    await tester.tap(find.byKey(const Key('log-activity')));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const Key('save-activity')));
    await tester.tap(find.byKey(const Key('save-activity')));
    await tester.pumpAndSettle();
    expect(find.text('Enter an activity name.'), findsOneWidget);
    expect(
      find.text('Enter a whole number from 1 to 300 minutes.'),
      findsOneWidget,
    );
    await tester.enterText(
      find.byKey(const Key('activity-name')),
      'Afternoon walk',
    );
    await tester.enterText(find.byKey(const Key('activity-minutes')), '20');
    await tester.ensureVisible(find.byKey(const Key('save-activity')));
    await tester.tap(find.byKey(const Key('save-activity')));
    await tester.pumpAndSettle();
    expect(state.todayMinutes, 40);
    expect(find.text('40 / 45 min'), findsOneWidget);
    expect(
      find.text('Activity saved. Your dashboard is up to date.'),
      findsOneWidget,
    );
    state.dispose();
  });
  testWidgets('clear, empty state, reset cancellation and confirmation', (
    tester,
  ) async {
    final state = FitnessState();
    await start(tester, state: state);
    state.clear();
    await tester.pumpAndSettle();
    await tester.ensureVisible(
      find.text('No activities yet. Your next small step starts here.'),
    );
    expect(
      find.text('No activities yet. Your next small step starts here.'),
      findsOneWidget,
    );
    await tester.tap(find.text('Profile').last);
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Reset demo data'));
    await tester.tap(find.text('Reset demo data'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(state.activities, isEmpty);
    await tester.tap(find.text('Reset demo data'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Confirm'));
    await tester.pumpAndSettle();
    expect(state.todayMinutes, 20);
    state.dispose();
  });
  for (final size in [
    const Size(320, 640),
    const Size(390, 844),
    const Size(430, 932),
    const Size(844, 390),
    const Size(768, 1024),
    const Size(1024, 768),
  ]) {
    for (final scale in [1.0, 2.0]) {
      testWidgets('six screens fit ${size.width}x${size.height} text $scale', (
        tester,
      ) async {
        tester.view.physicalSize = size;
        tester.view.devicePixelRatio = 1;
        tester.platformDispatcher.textScaleFactorTestValue = scale;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        await start(tester);
        expect(tester.takeException(), isNull);
        await tester.tap(find.text('Workouts').last);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        await tester.ensureVisible(find.byType(WorkoutCard).first);
        await tester.tap(find.byType(WorkoutCard).first);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        await tester.ensureVisible(find.text('Log this workout'));
        await tester.tap(find.text('Log this workout'));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        await tester.pageBack();
        await tester.pumpAndSettle();
        await tester.pageBack();
        await tester.pumpAndSettle();
        await tester.tap(find.text('Profile').last);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });
    }
  }
  testWidgets('iOS adaptive profile renders', (tester) async {
    await start(tester, platform: TargetPlatform.iOS);
    await tester.tap(find.text('Profile').last);
    await tester.pumpAndSettle();
    expect(find.byType(SwitchListTile), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
  testWidgets('labels, contrast and touch targets on welcome and dashboard', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await tester.pumpWidget(const FitTrackApp());
    await tester.pumpAndSettle();
    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    await expectLater(tester, meetsGuideline(textContrastGuideline));
    await tester.ensureVisible(find.byKey(const Key('start')));
    await tester.tap(find.byKey(const Key('start')));
    await tester.pumpAndSettle();
    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    await expectLater(tester, meetsGuideline(textContrastGuideline));
    semantics.dispose();
  });
  testWidgets('form shows visible validation feedback', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: buildTheme(),
        home: LogActivityScreen(state: FitnessState()),
      ),
    );
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const Key('save-activity')));
    await tester.tap(find.byKey(const Key('save-activity')));
    await tester.pumpAndSettle();
    expect(
      find.text('Check the highlighted fields, then save again.'),
      findsOneWidget,
    );
  });
  testWidgets(
    'visible workout profile detail and form controls meet accessibility guidelines',
    (tester) async {
      final semantics = tester.ensureSemantics();
      Future<void> check() async {
        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        await expectLater(tester, meetsGuideline(textContrastGuideline));
      }

      await start(tester);
      await tester.tap(find.text('Workouts').last);
      await tester.pumpAndSettle();
      await check();
      await tester.ensureVisible(find.byType(WorkoutCard).first);
      await tester.tap(find.byType(WorkoutCard).first);
      await tester.pumpAndSettle();
      await check();
      await tester.ensureVisible(find.text('Log this workout'));
      await tester.tap(find.text('Log this workout'));
      await tester.pumpAndSettle();
      await check();
      await tester.pageBack();
      await tester.pumpAndSettle();
      await tester.pageBack();
      await tester.pumpAndSettle();
      await tester.tap(find.text('Profile').last);
      await tester.pumpAndSettle();
      await check();
      semantics.dispose();
    },
  );
}
