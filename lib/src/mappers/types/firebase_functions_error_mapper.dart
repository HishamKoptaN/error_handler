import 'package:cloud_functions/cloud_functions.dart';

import '../../messages/error_messages.dart';
import '../../models/error_info.dart';
import '../error_mapper.dart';

class FirebaseFunctionsErrorMapper implements ErrorMapper {
  @override
  bool canHandle(Object error, StackTrace? stackTrace) {
    return error is FirebaseFunctionsException;
  }

  @override
  ErrorInfo map(Object error, StackTrace? stackTrace) {
    final e = error as FirebaseFunctionsException;
    final retryable = _retryable(e.code);
    return ErrorInfo(
      message: _message(e.code),
      code: e.code,
      kind: 'firebase_functions',
      retryable: retryable,
      suggestedAction: retryable ? ErrorMessageKeys.retry : null,
      actionLabel: retryable ? ErrorMessageCatalog.ar.resolve(ErrorMessageKeys.retry) : null,
      messageKey: _messageKey(e.code),
      reportToCrashlytics: _reportable(e.code),
    );
  }

  static bool _retryable(String? code) {
    return code == 'internal' || code == 'unavailable' || code == 'deadline-exceeded' ||
        code == 'resource-exhausted' || code == 'unknown';
  }

  static bool _reportable(String? code) {
    return code == 'internal' || code == 'unknown' || code == 'data-loss' || code == 'unavailable';
  }

  static String _messageKey(String? code) {
    switch (code) {
      case 'unauthenticated': return ErrorMessageKeys.unauthorized;
      case 'permission-denied': return ErrorMessageKeys.forbidden;
      case 'not-found': return ErrorMessageKeys.notFound;
      case 'deadline-exceeded': return ErrorMessageKeys.timeout;
      case 'unavailable': return ErrorMessageKeys.server;
      case 'invalid-argument':
      case 'failed-precondition':
      case 'already-exists':
      case 'aborted':
      case 'out-of-range':
      case 'resource-exhausted': return ErrorMessageKeys.validation;
      case 'cancelled': return ErrorMessageKeys.cancelled;
      default: return ErrorMessageKeys.unknown;
    }
  }

  static String _message(String? code) {
    switch (code) {
      case 'unauthenticated': return 'انتهت جلستك. سجّل الدخول مرة أخرى.';
      case 'permission-denied': return 'ليس لديك صلاحية لهذا الإجراء.';
      case 'not-found': return 'لم يتم العثور على المطلوب.';
      case 'deadline-exceeded': return 'انتهت مهلة الاتصال. حاول مرة أخرى.';
      case 'unavailable': return 'حدث خطأ في الخادم. حاول لاحقاً.';
      case 'invalid-argument':
      case 'failed-precondition':
      case 'already-exists':
      case 'aborted':
      case 'out-of-range':
      case 'resource-exhausted': return 'تحقق من الحقول المدخلة.';
      case 'cancelled': return 'تم إلغاء العملية.';
      default: return 'حدث خطأ غير متوقع. حاول مرة أخرى.';
    }
  }
}
