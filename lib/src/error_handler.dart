import 'mappers/error_mapper.dart';
import 'mappers/types/dio_error_mapper.dart';
import 'mappers/types/firebase_error_mapper.dart';
import 'mappers/types/firebase_functions_error_mapper.dart';
import 'mappers/types/platform_error_mapper.dart';
import 'mappers/types/socket_error_mapper.dart';
import 'mappers/types/timeout_error_mapper.dart';
import 'mappers/types/unknown_error_mapper.dart';
import 'models/error_info.dart';
import 'reporters/error_reporter.dart';

class ErrorHandler {
  static final List<ErrorMapper> _mappers = <ErrorMapper>[
    DioErrorMapper(),
    FirebaseFunctionsErrorMapper(),
    FirebaseErrorMapper(),
    SocketErrorMapper(),
    TimeoutErrorMapper(),
    PlatformErrorMapper(),
  ];

  static ErrorReporter _reporter = const NoopErrorReporter();

  static ErrorReporter get reporter => _reporter;

  static void setReporter(ErrorReporter reporter) {
    _reporter = reporter;
  }

  static void registerMapper(ErrorMapper mapper) {
    _mappers.add(mapper);
  }

  static ErrorInfo handle({
    required Object error,
    StackTrace? stackTrace,
    String? operation,
  }) {
    for (final mapper in _mappers) {
      if (mapper.canHandle(error, stackTrace)) {
        final errorInfo = mapper.map(error, stackTrace);
        _report(error, stackTrace, errorInfo, operation);
        return errorInfo;
      }
    }
    final errorInfo = UnknownErrorMapper().map(error, stackTrace);
    _report(error, stackTrace, errorInfo, operation);
    return errorInfo;
  }

  static void _report(
    Object error,
    StackTrace? stackTrace,
    ErrorInfo errorInfo,
    String? operation,
  ) {
    if (!errorInfo.reportToCrashlytics) return;
    _reporter.report(
      error: error,
      stackTrace: stackTrace,
      errorInfo: errorInfo,
      operation: operation,
      fatal: errorInfo.fatal,
    );
  }
}
