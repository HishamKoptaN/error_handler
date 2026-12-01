import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('json_serializable regeneration lint guard is configured', () {
    final analysisOptions = File('analysis_options.yaml').readAsStringSync();
    final script = File('scripts/test-json-serializable-regeneration.sh').readAsStringSync();

    expect(analysisOptions, contains('unnecessary_null_in_if_null_operators: ignore'));
    expect(script, contains('dart run build_runner build'));
    expect(script, contains('dart analyze'));
    expect(File('pubspec.yaml').readAsStringSync(), contains('json_annotation: ^4.12.0'));
  });
}
