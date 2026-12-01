/// مفاتيح رسائل الخطأ المعتمدة.
final class ErrorMessageKeys {
  const ErrorMessageKeys._();

  static const unknown = 'unknown';
  static const network = 'network';
  static const offline = 'offline';
  static const timeout = 'timeout';
  static const server = 'server';
  static const unauthorized = 'unauthorized';
  static const forbidden = 'forbidden';
  static const notFound = 'not_found';
  static const validation = 'validation';
  static const cancelled = 'cancelled';
  static const permissionDenied = 'permission_denied';
  static const notAvailable = 'not_available';
  static const retry = 'retry';
  static const contactSupport = 'contact_support';
}

/// كتالوج رسائل محلي قابل للتخصيص؛ لا يمرر نصوصاً خام من الخادم.
final class ErrorMessageCatalog {
  const ErrorMessageCatalog({
    required this.messages,
    this.locale = 'ar',
    this.fallbackMessage = 'حدث خطأ غير متوقع. حاول مرة أخرى.',
  });

  final String locale;
  final String fallbackMessage;
  final Map<String, String> messages;

  static const ErrorMessageCatalog ar = ErrorMessageCatalog(
    locale: 'ar',
    messages: _arMessages,
  );

  static const ErrorMessageCatalog en = ErrorMessageCatalog(
    locale: 'en',
    fallbackMessage: 'Something went wrong. Please try again.',
    messages: _enMessages,
  );

  String resolve(
    String? messageKey, {
    String? fallback,
    Map<String, String> args = const <String, String>{},
  }) {
    final template = messageKey == null ? null : messages[messageKey];
    final selected = (template != null && template.trim().isNotEmpty)
        ? template
        : (fallback != null && fallback.trim().isNotEmpty)
            ? fallback
            : fallbackMessage;
    return _interpolate(selected, args);
  }

  ErrorMessageCatalog merge(ErrorMessageCatalog other) {
    return ErrorMessageCatalog(
      locale: other.locale.isNotEmpty ? other.locale : locale,
      fallbackMessage: other.fallbackMessage.trim().isNotEmpty
          ? other.fallbackMessage
          : fallbackMessage,
      messages: <String, String>{...messages, ...other.messages},
    );
  }

  static String _interpolate(String template, Map<String, String> args) {
    var result = template;
    args.forEach((key, value) {
      result = result.replaceAll('{$key}', value);
    });
    return result;
  }
}

const Map<String, String> _arMessages = <String, String>{
  ErrorMessageKeys.unknown: 'حدث خطأ غير متوقع. حاول مرة أخرى.',
  ErrorMessageKeys.network: 'تعذر الاتصال. تحقق من الإنترنت وحاول مرة أخرى.',
  ErrorMessageKeys.offline: 'لا يوجد اتصال بالإنترنت.',
  ErrorMessageKeys.timeout: 'انتهت مهلة الاتصال. حاول مرة أخرى.',
  ErrorMessageKeys.server: 'حدث خطأ في الخادم. حاول لاحقاً.',
  ErrorMessageKeys.unauthorized: 'انتهت جلستك. سجّل الدخول مرة أخرى.',
  ErrorMessageKeys.forbidden: 'ليس لديك صلاحية لهذا الإجراء.',
  ErrorMessageKeys.notFound: 'لم يتم العثور على المطلوب.',
  ErrorMessageKeys.validation: 'تحقق من الحقول المدخلة.',
  ErrorMessageKeys.cancelled: 'تم إلغاء العملية.',
  ErrorMessageKeys.permissionDenied: 'تم رفض الصلاحية المطلوبة.',
  ErrorMessageKeys.notAvailable: 'هذه الميزة غير متاحة على هذا الجهاز.',
  ErrorMessageKeys.retry: 'إعادة المحاولة',
  ErrorMessageKeys.contactSupport: 'تواصل مع الدعم',
};

const Map<String, String> _enMessages = <String, String>{
  ErrorMessageKeys.unknown: 'Something went wrong. Please try again.',
  ErrorMessageKeys.network:
      'Unable to connect. Check your internet and try again.',
  ErrorMessageKeys.offline: 'No internet connection.',
  ErrorMessageKeys.timeout: 'Connection timed out. Please try again.',
  ErrorMessageKeys.server: 'Server error. Please try again later.',
  ErrorMessageKeys.unauthorized: 'Your session expired. Please log in again.',
  ErrorMessageKeys.forbidden: 'You do not have permission for this action.',
  ErrorMessageKeys.notFound: 'The requested item was not found.',
  ErrorMessageKeys.validation: 'Check the entered fields.',
  ErrorMessageKeys.cancelled: 'The operation was cancelled.',
  ErrorMessageKeys.permissionDenied: 'The required permission was denied.',
  ErrorMessageKeys.notAvailable: 'This feature is not available on this device.',
  ErrorMessageKeys.retry: 'Try again',
  ErrorMessageKeys.contactSupport: 'Contact support',
};
