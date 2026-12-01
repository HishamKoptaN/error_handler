import '../messages/error_messages.dart';
import '../models/error_info.dart';

/// نتيجة تحليل خطأ API موحدة.
final class ParsedApiError {
  const ParsedApiError({
    this.status,
    this.code,
    this.title,
    this.serverMessage,
    this.messageKey,
    this.messageArgs = const <String, String>{},
    this.retryable = false,
    this.retryAfterSeconds,
    this.fieldErrors = const <String, List<String>>{},
    this.technicalDetails,
    this.raw,
  });

  final int? status;
  final String? code;
  final String? title;
  final String? serverMessage;
  final String? messageKey;
  final Map<String, String> messageArgs;
  final bool retryable;
  final int? retryAfterSeconds;
  final Map<String, List<String>> fieldErrors;
  final String? technicalDetails;
  final Object? raw;

  ErrorInfo toErrorInfo({ErrorMessageCatalog? catalog}) {
    final messages = catalog ?? ErrorMessageCatalog.ar;
    final key = messageKey ??
        (fieldErrors.isNotEmpty ? ErrorMessageKeys.validation : null) ??
        ErrorMessageKeys.unknown;
    return ErrorInfo(
      title: messages.resolve(key, fallback: 'خطأ'),
      message: messages.resolve(key, args: messageArgs),
      code: code ?? key,
      kind: key,
      retryable: retryable,
      retryAfterSeconds: retryAfterSeconds,
      suggestedAction: retryable ? ErrorMessageKeys.retry : null,
      actionLabel: retryable ? messages.resolve(ErrorMessageKeys.retry) : null,
      fieldErrors: fieldErrors,
      technicalDetails: technicalDetails,
      messageKey: key,
      messageArgs: messageArgs,
      reportToCrashlytics: (status ?? 0) >= 500,
    );
  }
}
