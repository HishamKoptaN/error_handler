import 'dart:async';

import 'package:firebase_crashlytics/firebase_crashlytics.dart';

import '../models/error_info.dart';
import 'error_reporter.dart';

/// ربط `ErrorReporter` بـ Firebase Crashlytics بدون إرسال نصوص خام للمستخدم.
final class CrashlyticsErrorReporter implements ErrorReporter {
  CrashlyticsErrorReporter({this.crashlytics});

  final FirebaseCrashlytics? crashlytics;

  @override
  void report({
    required Object error,
    StackTrace? stackTrace,
    ErrorInfo? errorInfo,
    String? operation,
    bool fatal = false,
  }) {
    final crashlytics = this.crashlytics ?? FirebaseCrashlytics.instance;
    unawaited(
      crashlytics.recordError(
        error,
        stackTrace,
        reason: operation ?? errorInfo?.kind,
        fatal: fatal,
        information: <Object>[
          if (errorInfo != null) 'code:${errorInfo.code}',
          if (errorInfo != null) 'kind:${errorInfo.kind}',
          if (errorInfo?.messageKey != null) 'messageKey:${errorInfo!.messageKey}',
        ],
      ),
    );
  }
}
