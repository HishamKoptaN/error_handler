import 'package:flutter/foundation.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'messages/error_messages.dart';
import 'models/error_info.dart';

/// واجهة عرض موحدة لرسالة خطأ صديقة للمستخدم.
class ErrorPresenter extends StatelessWidget {
  const ErrorPresenter({
    super.key,
    required this.errorInfo,
    this.onRetry,
    this.onLogin,
    this.onContactSupport,
    this.showTechnicalDetails = kDebugMode,
  });

  final ErrorInfo errorInfo;
  final VoidCallback? onRetry;
  final VoidCallback? onLogin;
  final VoidCallback? onContactSupport;
  final bool showTechnicalDetails;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Icon(Icons.error_outline, size: 64),
            const SizedBox(height: 16),
            Text(errorInfo.title, textAlign: TextAlign.center),
            const SizedBox(height: 8),
            Text(errorInfo.message, textAlign: TextAlign.center),
            ..._fieldErrorWidgets(),
            if (errorInfo.retryable && onRetry != null) ...<Widget>[
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: onRetry,
                child: Text(
                  errorInfo.actionLabel ??
                      ErrorMessageCatalog.ar.resolve(ErrorMessageKeys.retry),
                ),
              ),
            ],
            if (onLogin != null) ...<Widget>[
              const SizedBox(height: 8),
              TextButton(onPressed: onLogin, child: const Text('تسجيل الدخول')),
            ],
            if (onContactSupport != null) ...<Widget>[
              const SizedBox(height: 8),
              TextButton(
                onPressed: onContactSupport,
                child: Text(
                  ErrorMessageCatalog.ar.resolve(ErrorMessageKeys.contactSupport),
                ),
              ),
            ],
            if (showTechnicalDetails && errorInfo.technicalDetails != null) ...[
              const SizedBox(height: 16),
              Text(errorInfo.technicalDetails!, textAlign: TextAlign.center),
            ],
          ],
        ),
      ),
    );
  }

  List<Widget> _fieldErrorWidgets() {
    if (errorInfo.fieldErrors.isEmpty) return const <Widget>[];
    return errorInfo.fieldErrors.entries
        .map(
          (entry) => Text(
            '${entry.key}: ${entry.value.join(' ')}',
            textAlign: TextAlign.center,
          ),
        )
        .toList();
  }
}

/// واجهة أخطاء قابلة لإعادة المحاولة.
class RetryableErrorWidget extends StatelessWidget {
  const RetryableErrorWidget({
    super.key,
    required this.errorInfo,
    required this.onRetry,
  });

  final ErrorInfo errorInfo;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return ErrorPresenter(
      errorInfo: errorInfo.copyWith(retryable: true),
      onRetry: onRetry,
    );
  }
}

/// عرض `SnackBar` موحد لرسالة خطأ.
void showErrorSnackBar(
  BuildContext context,
  ErrorInfo errorInfo, {
  VoidCallback? onRetry,
}) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(errorInfo.message),
      action: errorInfo.retryable && onRetry != null
          ? SnackBarAction(
              label: errorInfo.actionLabel ??
                  ErrorMessageCatalog.ar.resolve(ErrorMessageKeys.retry),
              onPressed: onRetry,
            )
          : null,
    ),
  );
}
