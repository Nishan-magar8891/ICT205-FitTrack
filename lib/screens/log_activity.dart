import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../models/fitness.dart';
import '../widgets/common.dart';

class LogActivityScreen extends StatefulWidget {
  const LogActivityScreen({super.key, required this.state, this.workout});
  final FitnessState state;
  final Workout? workout;
  @override
  State<LogActivityScreen> createState() => _LogActivityScreenState();
}

class _LogActivityScreenState extends State<LogActivityScreen> {
  final _form = GlobalKey<FormState>();
  final _errorFocus = FocusNode();
  late final TextEditingController _name;
  late final TextEditingController _minutes;
  String _effort = 'Easy';
  bool _showErrors = false;
  @override
  void initState() {
    super.initState();
    _name = TextEditingController(text: widget.workout?.name ?? '');
    _minutes = TextEditingController(
      text: widget.workout?.minutes.toString() ?? '',
    );
    _effort = widget.workout?.effort ?? 'Easy';
  }

  @override
  void dispose() {
    _name.dispose();
    _minutes.dispose();
    _errorFocus.dispose();
    super.dispose();
  }

  void _save() {
    if (!_form.currentState!.validate()) {
      setState(() => _showErrors = true);
      _errorFocus.requestFocus();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final errorContext = _errorFocus.context;
        if (mounted && errorContext != null) {
          Scrollable.ensureVisible(errorContext, alignment: 0.1);
        }
      });
      return;
    }
    widget.state.add(
      Activity(
        name: _name.text.trim(),
        minutes: int.parse(_minutes.text.trim()),
        effort: _effort,
        date: widget.state.now(),
      ),
    );
    Navigator.pop(context);
    showNotice(context, 'Activity saved. Your dashboard is up to date.');
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Log activity')),
    body: PageBody(
      children: [
        const SectionTitle(
          'Every move counts.',
          subtitle: 'Record a little progress, at your own pace.',
        ),
        const Text(
          'Use fictional information only. Entries stay in memory and reset when the app restarts.',
        ),
        const SizedBox(height: 24),
        Form(
          key: _form,
          autovalidateMode: _showErrors
              ? AutovalidateMode.onUserInteraction
              : AutovalidateMode.disabled,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (_showErrors) ...[
                Focus(
                  focusNode: _errorFocus,
                  child: Semantics(
                    liveRegion: true,
                    child: Text(
                      'Check the highlighted fields, then save again.',
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],
              TextFormField(
                key: const Key('activity-name'),
                controller: _name,
                decoration: const InputDecoration(
                  labelText: 'Activity name',
                  hintText: 'For example, Afternoon walk',
                ),
                validator: validateName,
                maxLength: 60,
                textCapitalization: TextCapitalization.sentences,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 16),
              TextFormField(
                key: const Key('activity-minutes'),
                controller: _minutes,
                decoration: const InputDecoration(
                  labelText: 'Duration (minutes)',
                  helperText: 'A whole number from 1 to 300',
                ),
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                validator: validateMinutes,
                textInputAction: TextInputAction.done,
                onFieldSubmitted: (_) => _save(),
              ),
              const SizedBox(height: 24),
              Text(
                'How did it feel?',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final effort in ['Easy', 'Moderate', 'Hard'])
                    ChoiceChip(
                      label: Text(effort),
                      selected: _effort == effort,
                      onSelected: (_) => setState(() => _effort = effort),
                    ),
                ],
              ),
              const SizedBox(height: 32),
              FilledButton.icon(
                key: const Key('save-activity'),
                onPressed: _save,
                icon: const Icon(Icons.check),
                label: const Text('Save activity'),
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
