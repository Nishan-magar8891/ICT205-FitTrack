import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:integration_test/integration_test_driver_extended.dart';

Future<void> main() async {
  final sdk = Platform.environment['ANDROID_HOME'];
  final adb = sdk == null ? 'adb' : '$sdk/platform-tools/adb';
  final evidence = Platform.environment['EVIDENCE_DIR'] ?? '../evidence';
  await Directory(evidence).create(recursive: true);
  await Process.run(adb, ['logcat', '-c']);
  final logs = await Process.start(adb, [
    'logcat',
    '-v',
    'raw',
    '-s',
    'flutter',
  ]);
  Process? recording;
  DateTime? started;
  final timings = <String, double>{};
  Future<void> pending = Future.value();
  final subscription = logs.stdout
      .transform(utf8.decoder)
      .transform(const LineSplitter())
      .listen((line) {
        if (!line.startsWith('FITTRACK_CAPTURE:')) return;
        final name = line.substring('FITTRACK_CAPTURE:'.length).trim();
        pending = pending.then((_) async {
          if (name == '01-welcome') {
            started = DateTime.now();
            recording = await Process.start(adb, [
              'shell',
              'screenrecord',
              '--size',
              '720x1280',
              '--bit-rate',
              '3000000',
              '--time-limit',
              '170',
              '/sdcard/fittrack-demo.mp4',
            ]);
            unawaited(recording!.stdout.drain<void>());
            unawaited(recording!.stderr.drain<void>());
          }
          timings[name] = started == null
              ? 0
              : DateTime.now().difference(started!).inMilliseconds / 1000;
          if (name == 'rotate-now') {
            await Process.run(adb, [
              'shell',
              'settings',
              'put',
              'system',
              'accelerometer_rotation',
              '0',
            ]);
            await Process.run(adb, [
              'shell',
              'cmd',
              'window',
              'user-rotation',
              'lock',
              '1',
            ]);
          }
        });
      });
  try {
    await integrationDriver(
      onScreenshot:
          (String name, List<int> bytes, [Map<String, Object?>? args]) async {
            await File('$evidence/$name.png').writeAsBytes(bytes);
            return true;
          },
    );
  } finally {
    await pending;
    await subscription.cancel();
    logs.kill();
    await File('$evidence/capture-times.txt').writeAsString(
      timings.entries.map((e) => '${e.key}: ${e.value}').join('\n'),
    );
    if (recording != null) {
      await Process.run(adb, ['shell', 'pkill', '-INT', 'screenrecord']);
      await recording!.exitCode;
      await Process.run(adb, [
        'pull',
        '/sdcard/fittrack-demo.mp4',
        '$evidence/actual-android-demo.mp4',
      ]);
    }
    await Process.run(adb, ['shell', 'cmd', 'window', 'user-rotation', 'free']);
  }
}
