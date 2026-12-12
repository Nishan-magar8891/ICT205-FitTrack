import 'package:flutter_test/flutter_test.dart';
import 'package:fittrack/models/fitness.dart';

void main() {
  test('validation rejects missing, fractional and out-of-range values', () {
    for (final value in ['', '0', '-1', '1.5', '301', 'abc']) {
      expect(validateMinutes(value), isNotNull, reason: value);
    }
    expect(validateMinutes('20'), isNull);
    expect(validateMinutes('300'), isNull);
    expect(validateName('  '), isNotNull);
    expect(validateName('A'), isNotNull);
    expect(validateName('Afternoon walk'), isNull);
  });
  test('adding activity updates today, week and serialised units', () {
    final state = FitnessState(clock: () => DateTime(2026, 12, 12, 12));
    final activity = Activity(
      name: 'Afternoon walk',
      minutes: 20,
      effort: 'Easy',
      date: state.now(),
    );
    final before = state.weekMinutes;
    state.add(activity);
    expect(state.todayMinutes, 40);
    expect(state.todaySessions, 2);
    expect(state.weekMinutes, before + 20);
    expect(activity.toJson()['duration_minutes'], 20);
    expect(state.weeklyMinutes.reduce((a, b) => a + b), state.weekMinutes);
    expect(
      () => state.add(
        Activity(name: '', minutes: 0, effort: 'Unknown', date: state.now()),
      ),
      throwsArgumentError,
    );
    state.clear();
    expect(state.activities, isEmpty);
    state.reset();
    expect(state.todayMinutes, 20);
    state.dispose();
  });
  test('daily and weekly aggregation use calendar boundaries', () {
    final state = FitnessState(clock: () => DateTime(2026, 12, 14, 12));
    expect(state.weekMinutes, 20); // Sunday sample belongs to previous week.
    expect(state.weeklyMinutes, [20, 0, 0, 0, 0, 0, 0]);
    state.setGoal(210);
    expect(state.weeklyGoal, 210);
    expect(() => state.setGoal(0), throwsArgumentError);
    state.setReminders(true);
    expect(state.reminders, isTrue);
    state.dispose();
  });
}
