import 'package:flutter/foundation.dart';

class Workout {
  const Workout(
    this.id,
    this.name,
    this.category,
    this.minutes,
    this.effort,
    this.description,
    this.steps,
  );
  final String id, name, category, effort, description;
  final int minutes;
  final List<String> steps;
}

const workouts = [
  Workout(
    'walk',
    'Morning walk',
    'Cardio',
    20,
    'Easy',
    'A gentle walk to clear your head and build a little momentum.',
    [
      'Begin with a few minutes at an easy pace.',
      'Walk at a comfortable pace where you can still talk.',
      'Slow down to finish and take a moment to rest.',
    ],
  ),
  Workout(
    'strength',
    'Full-body basics',
    'Strength',
    25,
    'Moderate',
    'Simple bodyweight movement, with time to rest between sets.',
    [
      'Warm up with gentle marching and shoulder circles.',
      'Try comfortable sets of chair squats and wall push-ups.',
      'Rest between sets and finish with an easy stretch.',
    ],
  ),
  Workout(
    'stretch',
    'Evening stretch',
    'Recovery',
    10,
    'Easy',
    'An unhurried reset for the end of your day.',
    [
      'Find a comfortable space and breathe normally.',
      'Stretch gently, staying within a comfortable range.',
      'Release each stretch slowly; never force a movement.',
    ],
  ),
  Workout(
    'cycle',
    'Steady cycling',
    'Cardio',
    30,
    'Moderate',
    'A steady ride at a pace that works for you.',
    [
      'Check your equipment and use a safe route or stationary bike.',
      'Start slowly and settle into a comfortable rhythm.',
      'Ease the pace before finishing.',
    ],
  ),
];

class Activity {
  const Activity({
    required this.name,
    required this.minutes,
    required this.effort,
    required this.date,
  });
  final String name, effort;
  final int minutes;
  final DateTime date;

  // Explicit units and ISO date support a later API boundary; no request is sent.
  Map<String, Object> toJson() => {
    'name': name,
    'duration_minutes': minutes,
    'effort': effort,
    'occurred_at': date.toIso8601String(),
  };
}

class FitnessState extends ChangeNotifier {
  FitnessState({DateTime Function()? clock}) : now = clock ?? DateTime.now {
    reset(notify: false);
  }
  final DateTime Function() now;
  final List<Activity> _activities = [];
  bool reminders = false;
  int weeklyGoal = 150;
  List<Activity> get activities => List.unmodifiable(_activities);
  bool _sameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
  int get todayMinutes => _activities
      .where((a) => _sameDay(a.date, now()))
      .fold(0, (sum, a) => sum + a.minutes);
  int get todaySessions =>
      _activities.where((a) => _sameDay(a.date, now())).length;
  int get weekMinutes {
    final day = DateTime(now().year, now().month, now().day);
    final monday = DateTime(day.year, day.month, day.day - day.weekday + 1);
    return _activities
        .where(
          (a) =>
              !a.date.isBefore(monday) &&
              a.date.isBefore(
                DateTime(monday.year, monday.month, monday.day + 7),
              ),
        )
        .fold(0, (sum, a) => sum + a.minutes);
  }

  List<int> get weeklyMinutes {
    final day = DateTime(now().year, now().month, now().day);
    final monday = DateTime(day.year, day.month, day.day - day.weekday + 1);
    return List.generate(
      7,
      (i) => _activities
          .where(
            (a) => _sameDay(
              a.date,
              DateTime(monday.year, monday.month, monday.day + i),
            ),
          )
          .fold(0, (sum, a) => sum + a.minutes),
    );
  }

  void add(Activity activity) {
    if (validateName(activity.name) != null ||
        validateMinutes('${activity.minutes}') != null ||
        !['Easy', 'Moderate', 'Hard'].contains(activity.effort)) {
      throw ArgumentError('Enter a valid activity.');
    }
    _activities.insert(0, activity);
    notifyListeners();
  }

  void setReminders(bool value) {
    reminders = value;
    notifyListeners();
  }

  void setGoal(int value) {
    if (value < 30 || value > 600) {
      throw ArgumentError('Goal must be 30–600 minutes.');
    }
    weeklyGoal = value;
    notifyListeners();
  }

  void clear() {
    _activities.clear();
    notifyListeners();
  }

  void reset({bool notify = true}) {
    reminders = false;
    weeklyGoal = 150;
    _activities.clear();
    _activities.add(
      Activity(name: 'Morning walk', minutes: 20, effort: 'Easy', date: now()),
    );
    _activities.add(
      Activity(
        name: 'Evening stretch',
        minutes: 10,
        effort: 'Easy',
        date: now().subtract(const Duration(days: 1)),
      ),
    );
    if (notify) notifyListeners();
  }
}

String? validateName(String? value) {
  final name = (value ?? '').trim();
  if (name.isEmpty) return 'Enter an activity name.';
  if (name.length < 2 || name.length > 60) return 'Use 2–60 characters.';
  return null;
}

String? validateMinutes(String? value) {
  final minutes = int.tryParse((value ?? '').trim());
  if (minutes == null || minutes < 1 || minutes > 300) {
    return 'Enter a whole number from 1 to 300 minutes.';
  }
  return null;
}
