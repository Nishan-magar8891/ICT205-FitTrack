import 'package:material_ui/material_ui.dart';

import '../models/fitness.dart';
import '../widgets/common.dart';
import '../theme.dart';
import 'log_activity.dart';

IconData workoutIcon(String category) => switch (category) {
  'Strength' => Icons.fitness_center_outlined,
  'Recovery' => Icons.self_improvement_outlined,
  _ => Icons.directions_walk_outlined,
};

class WorkoutsScreen extends StatefulWidget {
  const WorkoutsScreen({super.key, required this.state});
  final FitnessState state;
  @override
  State<WorkoutsScreen> createState() => _WorkoutsScreenState();
}

class _WorkoutsScreenState extends State<WorkoutsScreen> {
  String category = 'All';
  @override
  Widget build(BuildContext context) {
    final filtered = workouts
        .where((w) => category == 'All' || w.category == category)
        .toList();
    return PageBody(
      children: [
        const SectionTitle(
          'Find your next move.',
          subtitle: 'Choose what feels right for today.',
        ),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final c in ['All', 'Cardio', 'Strength', 'Recovery'])
              ChoiceChip(
                label: Text(c),
                selected: category == c,
                onSelected: (_) => setState(() => category = c),
              ),
          ],
        ),
        const SizedBox(height: 24),
        LayoutBuilder(
          builder: (context, constraints) {
            final twoColumns =
                constraints.maxWidth >= 650 &&
                MediaQuery.textScalerOf(context).scale(1) <= 1.5;
            return Wrap(
              spacing: 16,
              runSpacing: 16,
              children: [
                for (final workout in filtered)
                  SizedBox(
                    width: twoColumns
                        ? (constraints.maxWidth - 16) / 2
                        : constraints.maxWidth,
                    child: WorkoutCard(
                      workout: workout,
                      onTap: () => openScreen(
                        context,
                        WorkoutDetailsScreen(
                          state: widget.state,
                          workout: workout,
                        ),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
        const SizedBox(height: 24),
        const Text(
          'General movement ideas, not a personalised training plan. Adapt the activity to your ability and stop if it feels uncomfortable.',
        ),
      ],
    );
  }
}

class WorkoutCard extends StatelessWidget {
  const WorkoutCard({super.key, required this.workout, required this.onTap});
  final Workout workout;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    onTap: onTap,
    label:
        '${workout.name}, ${workout.category}, ${workout.minutes} minutes, ${workout.effort}. Open details',
    child: ExcludeSemantics(
      child: Card(
        margin: EdgeInsets.zero,
        color: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: const BorderSide(color: Color(0xFFD5DED7)),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    IconBadge(workoutIcon(workout.category)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        workout.category.toUpperCase(),
                        style: const TextStyle(color: forest, letterSpacing: 1),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  workout.name,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                Text(workout.description),
                const SizedBox(height: 20),
                Wrap(
                  spacing: 12,
                  runSpacing: 8,
                  children: [
                    Text(
                      '${workout.minutes} min',
                      style: const TextStyle(
                        color: ink,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(workout.effort),
                    const Text(
                      'View details →',
                      style: TextStyle(color: forest),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

class WorkoutDetailsScreen extends StatelessWidget {
  const WorkoutDetailsScreen({
    super.key,
    required this.state,
    required this.workout,
  });
  final FitnessState state;
  final Workout workout;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Workout details')),
    body: PageBody(
      children: [
        IconBadge(workoutIcon(workout.category)),
        const SizedBox(height: 20),
        SectionTitle(workout.name, subtitle: workout.description),
        Wrap(
          spacing: 12,
          runSpacing: 8,
          children: [
            Chip(label: Text(workout.category)),
            Chip(label: Text('${workout.minutes} minutes')),
            Chip(label: Text(workout.effort)),
          ],
        ),
        const SizedBox(height: 24),
        Panel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Make it your own',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              for (final (i, step) in workout.steps.indexed)
                Padding(
                  padding: const EdgeInsets.only(top: 16),
                  child: Text(
                    '${i + 1}. $step',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const Panel(
          color: pale,
          child: Text(
            'Listen to your body. Stop if you feel pain, dizziness or discomfort. These fictional workout examples are not medical advice.',
          ),
        ),
        const SizedBox(height: 24),
        FilledButton.icon(
          onPressed: () => openScreen(
            context,
            LogActivityScreen(state: state, workout: workout),
          ),
          icon: const Icon(Icons.add),
          label: const Text('Log this workout'),
        ),
        const SizedBox(height: 12),
        OutlinedButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Back to workouts'),
        ),
      ],
    ),
  );
}
