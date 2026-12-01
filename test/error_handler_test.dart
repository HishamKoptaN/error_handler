import 'package:error_handler/error_handler.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('unknown errors are safe and reported', () {
    final reports = <ErrorInfo>[];
    ErrorHandler.setReporter(_RecordingReporter(reports));
    addTearDown(() => ErrorHandler.setReporter(const NoopErrorReporter()));

    final info = ErrorHandler.handle(error: Exception('raw secret'));

    expect(info.message, isNot(contains('raw secret')));
    expect(info.reportToCrashlytics, isTrue);
    expect(reports, hasLength(1));
  });
}

final class _RecordingReporter implements ErrorReporter {
  _RecordingReporter(this.reports);

  final List<ErrorInfo> reports;

  @override
  void report({
    required Object error,
    StackTrace? stackTrace,
    ErrorInfo? errorInfo,
    String? operation,
    bool fatal = false,
  }) {
    if (errorInfo != null) reports.add(errorInfo);
  }
}
