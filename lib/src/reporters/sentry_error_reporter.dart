import 'dart:async';

import 'package:sentry_flutter/sentry_flutter.dart';

import '../models/error_info.dart';
import 'error_reporter.dart';

/// ربط `ErrorReporter` بـ Sentry بدون إرسال بيانات خام للمستخدم.
final class SentryErrorReporter implements ErrorReporter {
  const SentryErrorReporter();

  @override
  void report({
    required Object error,
    StackTrace? stackTrace,
    ErrorInfo? errorInfo,
    String? operation,
    bool fatal = false,
  }) {
    unawaited(
      Sentry.captureException(
        error,
        stackTrace: stackTrace,
        withScope: (scope) {
          scope.level = fatal ? SentryLevel.fatal : SentryLevel.error;
          if (operation != null) scope.setTag('operation', operation);
          if (errorInfo != null) {
            scope.setTag('code', errorInfo.code);
            scope.setTag('kind', errorInfo.kind);
            if (errorInfo.messageKey != null) {
              scope.setTag('messageKey', errorInfo.messageKey!);
            }
            scope.setContexts(
              'error_info',
              <String, Object?>{
                'code': errorInfo.code,
                'kind': errorInfo.kind,
                'messageKey': errorInfo.messageKey,
                'retryable': errorInfo.retryable,
                'fatal': errorInfo.fatal,
              },
            );
          }
        },
      ),
    );
  }
}
