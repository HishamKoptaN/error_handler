import 'package:flutter/services.dart';

import '../../messages/error_messages.dart';
import '../../models/error_info.dart';
import '../error_mapper.dart';

class PlatformErrorMapper implements ErrorMapper {
  @override
  bool canHandle(Object error, StackTrace? stackTrace) {
    return error is PlatformException;
  }

  @override
  ErrorInfo map(Object error, StackTrace? stackTrace) {
    final e = error as PlatformException;
    switch (e.code) {
      case 'PERMISSION_DENIED':
        return const ErrorInfo(
          message: 'تم رفض الصلاحية المطلوبة.',
          code: 'permission_denied',
          kind: 'permission_denied',
          messageKey: ErrorMessageKeys.permissionDenied,
        );
      case 'NOT_AVAILABLE':
        return const ErrorInfo(
          message: 'هذه الميزة غير متاحة على هذا الجهاز.',
          code: 'not_available',
          kind: 'not_available',
          messageKey: ErrorMessageKeys.notAvailable,
        );
      default:
        return ErrorInfo(
          message: 'حدث خطأ بالنظام.',
          code: e.code,
          kind: 'platform',
          messageKey: ErrorMessageKeys.unknown,
        );
    }
  }
}
