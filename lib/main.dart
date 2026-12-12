import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import 'models/fitness.dart';
import 'theme.dart';
import 'screens/dashboard.dart';
import 'screens/workouts.dart';
import 'screens/profile.dart';
import 'widgets/common.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.dark);
  runApp(const FitTrackApp());
}

class FitTrackApp extends StatefulWidget {
  const FitTrackApp({super.key, this.state, this.platform});
  final FitnessState? state;
  final TargetPlatform? platform;
  @override
  State<FitTrackApp> createState() => _FitTrackAppState();
}

class _FitTrackAppState extends State<FitTrackApp> {
  late final FitnessState state = widget.state ?? FitnessState();
  @override
  void dispose() {
    if (widget.state == null) state.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'FitTrack',
    theme: buildTheme().copyWith(platform: widget.platform),
    home: WelcomeScreen(state: state),
  );
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key, required this.state});
  final FitnessState state;
  @override
  Widget build(BuildContext context) => Scaffold(
    body: PageBody(
      children: [
        const SizedBox(height: 24),
        const Row(
          children: [
            IconBadge(Icons.spa_outlined),
            SizedBox(width: 12),
            Expanded(
              child: Text(
                'FITTRACK',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  letterSpacing: 3,
                  color: forest,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 40),
        Panel(
          color: forest,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ExcludeSemantics(
                child: Icon(
                  Icons.directions_walk_outlined,
                  size: 72,
                  color: lime,
                ),
              ),
              const SizedBox(height: 32),
              Text(
                'Make room for\nmovement.',
                style: Theme.of(context).textTheme.headlineLarge!
                    .copyWith(color: Colors.white),
              ),
              const SizedBox(height: 16),
              const Text(
                'Small steps. A clearer picture.\nYour everyday fitness companion.',
                style: TextStyle(
                  fontSize: 18,
                  height: 1.5,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
        const SizedBox(height: 24),
        const SectionTitle(
          'A little progress,\nat your pace.',
          subtitle: 'Explore workouts, record activity and see your movement in one calm space.',
        ),
        const Text(
          'This is a front-end prototype with fictional data. No account, health access or personal information is required.',
        ),
        const SizedBox(height: 24),
        FilledButton(
          key: const Key('start'),
          onPressed: () => Navigator.of(context).pushReplacement(
            MaterialPageRoute<void>(builder: (_) => AppShell(state: state)),
          ),
          child: const Text('Start exploring'),
        ),
        const SizedBox(height: 24),
        const Text(
          'ICT205 · Health and wellbeing',
          textAlign: TextAlign.center,
        ),
      ],
    ),
  );
}

class AppShell extends StatefulWidget {
  const AppShell({super.key, required this.state});
  final FitnessState state;
  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int index = 0;
  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: widget.state,
    builder: (context, _) => Scaffold(
      appBar: AppBar(
        title: const Text(
          'FitTrack',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 20),
            child: Center(
              child: Text(
                'DEMO',
                style: TextStyle(color: forest, letterSpacing: 1.5),
              ),
            ),
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final rail =
              constraints.maxWidth >= 720 &&
              MediaQuery.textScalerOf(context).scale(1) <= 1.5;
          final pages = IndexedStack(
            index: index,
            children: [
              DashboardScreen(
                state: widget.state,
                onBrowse: () => setState(() => index = 1),
              ),
              WorkoutsScreen(state: widget.state),
              ProfileScreen(state: widget.state),
            ],
          );
          return Row(
            children: [
              if (rail) ...[
                NavigationRail(
                  selectedIndex: index,
                  labelType: NavigationRailLabelType.all,
                  onDestinationSelected: (value) =>
                      setState(() => index = value),
                  destinations: const [
                    NavigationRailDestination(
                      icon: Icon(Icons.home_outlined),
                      selectedIcon: Icon(Icons.home),
                      label: Text('Today'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.fitness_center_outlined),
                      label: Text('Workouts'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.person_outline),
                      selectedIcon: Icon(Icons.person),
                      label: Text('Profile'),
                    ),
                  ],
                ),
                const VerticalDivider(width: 1),
              ],
              Expanded(child: pages),
            ],
          );
        },
      ),
      bottomNavigationBar:
          MediaQuery.sizeOf(context).width >= 720 &&
              MediaQuery.textScalerOf(context).scale(1) <= 1.5
          ? null
          : NavigationBar(
              selectedIndex: index,
              onDestinationSelected: (value) => setState(() => index = value),
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home),
                  label: 'Today',
                ),
                NavigationDestination(
                  icon: Icon(Icons.fitness_center_outlined),
                  label: 'Workouts',
                ),
                NavigationDestination(
                  icon: Icon(Icons.person_outline),
                  selectedIcon: Icon(Icons.person),
                  label: 'Profile',
                ),
              ],
            ),
    ),
  );
}
