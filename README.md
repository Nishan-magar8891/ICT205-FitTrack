# FitTrack

ICT205 Assessment 2: an original Flutter/Dart front-end fitness dashboard with fictional demonstration data. Six screens: welcome, dashboard, workout list, workout details, activity form, profile/settings.

## Run

Install Flutter 3.50 or newer (the project is validated using the version recorded in docs/testing.md). Configure Android SDK, a compatible Java JDK, and an emulator or physical device. For iOS use macOS with full Xcode and an installed simulator runtime. The Dart SDK comes with Flutter.

```sh
flutter pub get
flutter analyze
flutter test
flutter devices
flutter run -d <device-id>
flutter build apk --debug
```

The repository includes Android and iOS runner projects and the Gradle wrapper. The official material_ui and cupertino_ui packages match the Flutter 3.50 design-library separation. No account, API key, database or backend is needed. `pubspec.lock` records the tested package versions. If your SDK is older than the tested version, update Flutter before reproducing the build.

## Demonstration

1. Start exploring, then inspect the Today summary and weekly chart.
2. Open Workouts, select Recovery, then open Evening stretch.
3. Open Log this workout and save the prefilled fictional entry.
4. Return to Today to see the new minutes and session count.
5. Open Log activity from Today and submit empty fields to see validation.
6. Enter Afternoon walk and 20 minutes, then save.
7. Open Profile. Change the weekly goal or demo reminder preference. Clear the history to see the empty state; Reset demo data restores samples after confirmation.
8. Rotate the emulator or change its display size. At larger widths navigation moves to a rail; increased text uses a simpler stacked layout.

## Scope and privacy

Data lives only in `FitnessState` memory and resets after process restart. The reminder switch stores a demo preference and schedules no notifications. No calories, diagnoses, weight, location, health records or credentials are collected. The 45-minute dashboard target and weekly preferences are demonstration values, not personalised health advice. Workouts are general examples and include a safety note.

## Structure

- `lib/models/fitness.dart`: immutable workout/activity models, validation, calendar aggregation and in-memory state.
- `lib/theme.dart`, `lib/widgets/`: design tokens and shared presentation components.
- `lib/screens/`: dashboard, workouts/details, logging and profile.
- `lib/main.dart`: welcome and primary navigation shell.
- `test/`: validation/state, navigation, responsive and accessibility checks.
- `design/`: editable wireframes, high-fidelity reference and connected HTML design prototype. These are design artifacts, not application execution evidence.
- `docs/`: requirements, test outcomes, future data/API plan and AI disclosure.

## Attribution and academic integrity

OpenAI ChatGPT/Codex assisted with research, design, code, tests and documentation. Development commits use the authorised contributor identity Nishan Magar. The student must review and understand all work, reproduce execution, provide accurate student details and complete the institution's declaration. See docs/AI_DISCLOSURE.md. No test participants or usability feedback are invented.

Repository: https://github.com/Nishan-magar8891/ICT205-FitTrack
