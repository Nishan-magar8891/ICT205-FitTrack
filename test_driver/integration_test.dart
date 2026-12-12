import 'dart:io';
import 'package:integration_test/integration_test_driver_extended.dart';

Future<void> main() async {
  final sdk = Platform.environment['ANDROID_HOME'];
  final adb = sdk == null ? 'adb' : '$sdk/platform-tools/adb';
  final evidence = Platform.environment['EVIDENCE_DIR'] ?? '../evidence';
  await Directory(evidence).create(recursive: true);
  Process? recording;
  await integrationDriver(onScreenshot: (String name, List<int> bytes, [Map<String, Object?>? args]) async {
    await File('$evidence/$name.png').writeAsBytes(bytes);
    if (name == '01-welcome') {
      recording = await Process.start(adb, ['shell', 'screenrecord', '--bit-rate', '6000000', '--time-limit', '170', '/sdcard/fittrack-demo.mp4']);
      recording!.stdout.drain<void>(); recording!.stderr.drain<void>();
    }
    if (name == 'rotate-now') {
      await Process.run(adb, ['shell', 'settings', 'put', 'system', 'accelerometer_rotation', '0']);
      await Process.run(adb, ['shell', 'settings', 'put', 'system', 'user_rotation', '1']);
    }
    return true;
  });
  if (recording != null) {
    await Process.run(adb, ['shell', 'pkill', '-INT', 'screenrecord']);
    await recording!.exitCode;
    await Process.run(adb, ['pull', '/sdcard/fittrack-demo.mp4', '$evidence/actual-android-demo.mp4']);
    await Process.run(adb, ['shell', 'settings', 'put', 'system', 'user_rotation', '0']);
  }
}
