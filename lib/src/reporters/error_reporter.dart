import '../models/error_info.dart';

/// واجهة تتبع الأخطاء؛ يمكن ربطها بـ Crashlytics أو Sentry أو خدمة داخلية.
abstract interface class ErrorReporter {
  void report({
    required Object error,
    StackTrace? stackTrace,
    ErrorInfo? errorInfo,
    String? operation,
    bool fatal = false,
  });
}

/// لا ينفذ أي شيء؛ مفيد للاختبارات.
final class NoopErrorReporter implements ErrorReporter {
  const NoopErrorReporter();

  @override
  void report({
    required Object error,
    StackTrace? stackTrace,
    ErrorInfo? errorInfo,
    String? operation,
    bool fatal = false,
  }) {}
}
