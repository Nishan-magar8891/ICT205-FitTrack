# Test record

Execution date: 12 December 2026. Environment: macOS 26.5.1 arm64; Flutter 3.50.3 stable; Dart 3.14.3; Java 17; Gradle 9.5.0. All outcomes below come from actual commands. An iOS-configured widget test is not an iOS build or simulator execution.

## Automated checks

| Test ID | Feature | Test condition | Expected result | Actual result | Status | Evidence |
|---|---|---|---|---|---|---|
| T01 | Source analysis | flutter analyze | No diagnostics | No issues found | PASS | evidence/analyze.txt |
| T02 | Input boundaries | Blank/name length, non-number, zero, negative, fractional and >300 duration | Invalid values rejected; valid integer accepted | Assertions passed | PASS | fitness_test.dart; tests.txt |
| T03 | State and API representation | Add 20-minute activity | Today 20 to 40; session count 2; week +20; duration_minutes=20 | Assertions passed | PASS | fitness_test.dart; tests.txt |
| T04 | Calendar aggregation | Monday boundary with Sunday sample | Sunday excluded from current week | Assertions passed | PASS | fitness_test.dart; tests.txt |
| T05 | Navigation | Welcome, destinations, details and back | Intended screens reached | Assertions passed | PASS | app_test.dart; tests.txt |
| T06 | Category filtering | Select Recovery | Exactly one visible workout card | Assertions passed | PASS | app_test.dart; tests.txt |
| T07 | Validation feedback | Submit empty form | Named inline errors and summary | Assertions passed | PASS | app_test.dart; tests.txt |
| T08 | Successful logging | Save Afternoon walk, 20 minutes | Updated 40/45 summary and confirmation | Assertions passed | PASS | app_test.dart; tests.txt |
| T09 | Empty and reset states | Clear; cancel reset; confirm reset | Empty state; cancellation preserves; confirmation restores | Assertions passed | PASS | app_test.dart; tests.txt |
| T10 | Responsive layouts | 320x640, 390x844, 430x932, 844x390, 768x1024, 1024x768 at 1x and 2x text | Six-screen traversal without framework/overflow exceptions | All 12 configurations passed | PASS | app_test.dart; tests.txt |
| T11 | iOS widget configuration | Render profile using TargetPlatform.iOS | Adaptive widget tree renders | Assertion passed; no actual iPhone run | PASS (widget only) | app_test.dart; tests.txt |
| T12 | Accessibility | Guideline API: labelled targets, contrast and Android/iOS target size on visible screens | Checks pass | All guideline assertions passed | PASS (automated) | app_test.dart; tests.txt |
| T13 | Android APK | Build and install | Successful artifact and launch | Mobile tools installed; build verification in progress | UNVERIFIED | Device/build logs to follow |
| T14 | Actual Android flow | Emulator integration test | Navigation, filtering, validation, save and layout change | Pending | UNVERIFIED | app_flow_test.dart |
| T15 | Demonstration video | Actual device capture | Clear interactions, duration <=180 seconds | Pending | UNVERIFIED | Device capture to follow |
| T16 | Manual screen reader | TalkBack or VoiceOver navigation | Understandable announcements and order | Not performed | UNVERIFIED | No manual result claimed |
| T17 | Actual iOS build and run | iPhone simulator | Compile and execute | Full Xcode and runtime absent | NOT COMPLETE | flutter-doctor.txt |

The current automated suite contains 22 passing tests. Official material_ui 1.13.0 and cupertino_ui 1.1.8 provide design widgets on Flutter 3.50.3. Initial failures exposed a missing chart parenthesis, an obsolete generated counter test, large-text row overflow, an opaque panel hiding Material feedback and low-contrast chip labels. These were corrected and the affected suite rerun. The latest pass is evidence of these specific checks, not a guarantee of full accessibility conformance or a human usability study. No participants or feedback are invented.

## Reproduce the device evidence

With an Android emulator running and Android SDK on PATH:

```sh
flutter drive --driver=test_driver/integration_test.dart --target=integration_test/app_flow_test.dart -d <android-device-id>
```

The driver saves screenshots and records the real emulator app flow using adb screenrecord. Set EVIDENCE_DIR to choose its output directory. Android home is resolved from ANDROID_HOME, with adb on PATH as fallback. The capture is automated, not a recording of human user testing.
