import 'package:error_handler/error_handler.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('CrashlyticsErrorReporter records safe metadata', () async {
    final crashlytics = _FakeCrashlytics();
    final reporter = CrashlyticsErrorReporter(crashlytics: crashlytics);

    reporter.report(
      error: Exception('boom'),
      stackTrace: StackTrace.current,
      errorInfo: const ErrorInfo(
        message: 'حدث خطأ',
        code: 'unknown',
        kind: 'unknown',
        messageKey: 'unknown',
        technicalDetails: 'raw secret',
      ),
      operation: 'loadUser',
      fatal: true,
    );
    await Future<void>.delayed(Duration.zero);

    expect(crashlytics.calls, hasLength(1));
    expect(crashlytics.calls.single.fatal, isTrue);
    expect(crashlytics.calls.single.reason, 'loadUser');
    expect(crashlytics.calls.single.information.join(' '), isNot(contains('raw secret')));
  });
}

final class _FakeCrashlytics extends Fake implements FirebaseCrashlytics {
  final calls = <_RecordErrorCall>[];

  @override
  Future<void> recordError(
    dynamic exception,
    StackTrace? stack, {
    dynamic reason,
    Iterable<Object> information = const <Object>[],
    bool? printDetails,
    bool fatal = false,
  }) async {
    calls.add(
      _RecordErrorCall(
        reason: reason,
        information: information.toList(),
        fatal: fatal,
      ),
    );
  }
}

final class _RecordErrorCall {
  const _RecordErrorCall({this.reason, required this.information, required this.fatal});

  final Object? reason;
  final List<Object> information;
  final bool fatal;
}
