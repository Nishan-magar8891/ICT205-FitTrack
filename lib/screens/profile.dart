import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../models/fitness.dart';
import '../widgets/common.dart';
import '../theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.state});
  final FitnessState state;
  Future<void> _confirm(BuildContext context, {required bool reset}) async {
    final title = reset ? 'Reset demo data?' : 'Clear activity history?';
    final message = reset
        ? 'This restores the fictional sample activities and default preferences.'
        : 'This removes activity entries from this session. You can restore samples with Reset demo data.';
    final confirmed = await showAdaptiveDialog<bool>(
      context: context,
      builder: (context) => Theme.of(context).platform == TargetPlatform.iOS
          ? CupertinoAlertDialog(
              title: Text(title),
              content: Text(message),
              actions: [
                CupertinoDialogAction(
                  onPressed: () => Navigator.pop(context, false),
                  child: const Text('Cancel'),
                ),
                CupertinoDialogAction(
                  isDestructiveAction: true,
                  onPressed: () => Navigator.pop(context, true),
                  child: const Text('Confirm'),
                ),
              ],
            )
          : AlertDialog(
              title: Text(title),
              content: Text(message),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context, false),
                  child: const Text('Cancel'),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(context, true),
                  child: const Text('Confirm'),
                ),
              ],
            ),
    );
    if (confirmed == true) {
      if (reset) {
        state.reset();
      } else {
        state.clear();
      }
      if (context.mounted) {
        showNotice(
          context,
          reset ? 'Demo data restored.' : 'Activity history cleared.',
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) => PageBody(
    children: [
      const SectionTitle(
        'Your space. Your pace.',
        subtitle: 'Preferences that work for you.',
      ),
      const Panel(
        color: pale,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            IconBadge(Icons.person_outline, color: Colors.white),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Alex Morgan',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: ink,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text('Fictional demo profile. No account is connected.'),
                ],
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 24),
      Panel(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Weekly movement goal',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text('${state.weeklyGoal} minutes · A personal demo preference'),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final goal in [90, 150, 210])
                  ChoiceChip(
                    label: Text('$goal min'),
                    selected: state.weeklyGoal == goal,
                    onSelected: (_) => state.setGoal(goal),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              title: const Text('Gentle reminders'),
              subtitle: const Text(
                'Demo preference only; no notifications are scheduled.',
              ),
              value: state.reminders,
              onChanged: state.setReminders,
            ),
          ],
        ),
      ),
      const SizedBox(height: 24),
      Panel(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Privacy comes first',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            const Text(
              'FitTrack uses fictional activities and a fictional profile. It does not collect your location, health records, contact details or login information. Nothing is uploaded. Entries and settings disappear when the app restarts.',
            ),
            const SizedBox(height: 12),
            const Text(
              'A future connected version would ask for clear consent before storing or sharing activity information. You would need access, correction and deletion controls.',
            ),
          ],
        ),
      ),
      const SizedBox(height: 24),
      OutlinedButton(
        onPressed: () => _confirm(context, reset: false),
        child: const Text('Clear activity history'),
      ),
      const SizedBox(height: 12),
      OutlinedButton(
        onPressed: () => _confirm(context, reset: true),
        child: const Text('Reset demo data'),
      ),
      const SizedBox(height: 24),
      const Text(
        'FitTrack 1.0 · ICT205 front-end prototype',
        textAlign: TextAlign.center,
      ),
    ],
  );
}
