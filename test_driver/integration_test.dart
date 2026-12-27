import 'dart:io';

import 'package:integration_test/integration_test_driver.dart';

Future<void> main() async {
  final outDir = Platform.environment['SHOT_DIR'] ?? '/tmp/shots';
  Directory(outDir).createSync(recursive: true);
  await integrationDriver(
    responseDataCallback: (Map<String, dynamic>? data) async {
      final shots = (data?['screenshots'] as List<dynamic>? ?? []);
      for (final shot in shots) {
        final m = shot as Map<String, dynamic>;
        final name = (m['screenshotName'] ?? m['screenshot_name']) as String;
        final bytes = (m['bytes'] as List<dynamic>).cast<int>();
        File('$outDir/$name.png').writeAsBytesSync(bytes);
        print('saved $outDir/$name.png');
      }
    },
  );
}
