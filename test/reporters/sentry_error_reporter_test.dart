import 'package:error_handler/error_handler.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('SentryErrorReporter is an ErrorReporter', () {
    const reporter = SentryErrorReporter();
    ErrorHandler.setReporter(reporter);
    addTearDown(() => ErrorHandler.setReporter(const NoopErrorReporter()));

    expect(ErrorHandler.reporter, isA<SentryErrorReporter>());
    expect(() => reporter.report(error: Exception('x')), returnsNormally);
  });
}
