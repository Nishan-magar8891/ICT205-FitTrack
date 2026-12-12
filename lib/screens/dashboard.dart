import 'package:material_ui/material_ui.dart';

import '../models/fitness.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'log_activity.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({
    super.key,
    required this.state,
    required this.onBrowse,
  });
  final FitnessState state;
  final VoidCallback onBrowse;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    return PageBody(
      children: [
        const SectionTitle(
          'Your day, in motion.',
          subtitle: 'Small steps add up. Find your own pace.',
        ),
        LayoutBuilder(
          builder: (context, constraints) {
            final hero = Panel(
              color: forest,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'DAILY MOVEMENT',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      letterSpacing: 1.4,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    '${state.todayMinutes} / 45 min',
                    key: const Key('today-minutes'),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Semantics(
                    label:
                        'Daily movement: ${state.todayMinutes} of 45 minutes',
                    value: '${(state.todayMinutes / 45 * 100).round()} percent',
                    child: ExcludeSemantics(
                      child: LinearProgressIndicator(
                        value: (state.todayMinutes / 45).clamp(0, 1).toDouble(),
                        minHeight: 10,
                        borderRadius: BorderRadius.circular(8),
                        color: lime,
                        backgroundColor: const Color(0xFF143B2A),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'A demo goal, not medical advice. Every comfortable move counts.',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            );
            final summary = Panel(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const IconBadge(Icons.insights_outlined),
                  const SizedBox(height: 12),
                  Text('A little momentum', style: theme.titleLarge),
                  const SizedBox(height: 12),
                  Text(
                    '${state.todaySessions} sessions today',
                    style: theme.bodyLarge,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${state.weekMinutes} / ${state.weeklyGoal} weekly minutes',
                    style: theme.bodyLarge,
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Progress is personal. Rest days belong here too.',
                  ),
                ],
              ),
            );
            if (constraints.maxWidth >= 650 &&
                MediaQuery.textScalerOf(context).scale(1) <= 1.5) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 3, child: hero),
                  const SizedBox(width: 20),
                  Flexible(flex: 2, child: summary),
                ],
              );
            }
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [hero, const SizedBox(height: 16), summary],
            );
          },
        ),
        const SizedBox(height: 24),
        FilledButton.icon(
          key: const Key('log-activity'),
          onPressed: () => openScreen(context, LogActivityScreen(state: state)),
          icon: const Icon(Icons.add),
          label: const Text('Log activity'),
        ),
        const SizedBox(height: 24),
        const SectionTitle(
          'This week',
          subtitle: 'Active minutes, Monday to Sunday',
        ),
        Panel(child: WeeklyChart(values: state.weeklyMinutes)),
        const SizedBox(height: 24),
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          spacing: 16,
          runSpacing: 8,
          children: [
            Text('Recent activity', style: theme.titleLarge),
            TextButton(
              onPressed: onBrowse,
              child: const Text('Find a workout'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        if (state.activities.isEmpty)
          Panel(
            child: Column(
              children: [
                const Text(
                  'No activities yet. Your next small step starts here.',
                ),
                const SizedBox(height: 16),
                OutlinedButton(
                  onPressed: () =>
                      openScreen(context, LogActivityScreen(state: state)),
                  child: const Text('Add your first activity'),
                ),
              ],
            ),
          ),
        for (final activity in state.activities.take(5))
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Panel(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const IconBadge(Icons.directions_walk_outlined),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(activity.name, style: theme.titleMedium),
                        const SizedBox(height: 4),
                        Text(
                          '${activity.minutes} minutes · ${activity.effort}',
                        ),
                        Text(
                          '${activity.date.day}/${activity.date.month}/${activity.date.year} · Fictional demo',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        const SizedBox(height: 8),
        const Text(
          'DEMO ONLY · Fictional information · Changes reset when the app restarts.',
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

class WeeklyChart extends StatelessWidget {
  const WeeklyChart({super.key, required this.values});
  final List<int> values;
  @override
  Widget build(BuildContext context) {
    const days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
    const fullDays = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    final max = values.fold<int>(45, (a, b) => a > b ? a : b);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: List.generate(
        7,
        (i) => Expanded(
          child: Semantics(
            label: '${fullDays[i]}: ${values[i]} active minutes',
            child: ExcludeSemantics(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 3),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    FittedBox(
                      child: Text(
                        '${values[i]}',
                        style: const TextStyle(color: ink),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      height: 12 + values[i] / max * 75,
                      width: 20,
                      decoration: BoxDecoration(
                        color: values[i] > 0 ? forest : pale,
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(days[i]),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
