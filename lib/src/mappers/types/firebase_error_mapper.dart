import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

import '../../messages/error_messages.dart';
import '../../models/error_info.dart';
import '../error_mapper.dart';

class FirebaseErrorMapper implements ErrorMapper {
  @override
  bool canHandle(Object error, StackTrace? stackTrace) {
    return error is FirebaseException;
  }

  @override
  ErrorInfo map(Object error, StackTrace? stackTrace) {
    if (error is FirebaseAuthException) {
      debugPrint('Firebase code: ${error.code}');
      return ErrorInfo(
        message: _getAuthErrorMessage(error.code),
        code: error.code,
        kind: 'firebase_auth',
        messageKey: ErrorMessageKeys.unknown,
      );
    }

    final e = error as FirebaseException;
    final code = e.code;
    return ErrorInfo(
      message: _getFirebaseErrorMessage(code),
      code: code,
      kind: 'firebase_${e.plugin}',
      retryable: _retryableFirebaseCode(code),
      suggestedAction: _retryableFirebaseCode(code) ? ErrorMessageKeys.retry : null,
      actionLabel: _retryableFirebaseCode(code)
          ? ErrorMessageCatalog.ar.resolve(ErrorMessageKeys.retry)
          : null,
      messageKey: _messageKeyForFirebaseCode(code),
      reportToCrashlytics: _reportableFirebaseCode(code),
    );
  }

  static String _messageKeyForFirebaseCode(String? code) {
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

  static bool _retryableFirebaseCode(String? code) {
    return code == 'unavailable' || code == 'deadline-exceeded' || code == 'internal' || code == 'unknown';
  }

  static bool _reportableFirebaseCode(String? code) {
    return code == 'internal' || code == 'unknown' || code == 'data-loss' || code == 'unavailable';
  }

  static String _getFirebaseErrorMessage(String? code) {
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

  static String _getAuthErrorMessage(String? code) {
    switch (code) {
      case 'invalid-credential': return 'البريد الإلكتروني أو كلمة المرور غير صحيحة';
      case 'user-not-found': return 'لا يوجد حساب مرتبط بهذا البريد الإلكتروني.';
      case 'wrong-password': return 'كلمة المرور غير صحيحة. يرجى المحاولة مرة أخرى';
      case 'invalid-email': return 'عنوان البريد الإلكتروني غير صالح';
      case 'user-disabled': return 'تم تعطيل هذا الحساب';
      case 'too-many-requests': return 'عدد كبير جداً من المحاولات. يرجى المحاولة لاحقاً';
      case 'email-already-in-use': return 'البريد الإلكتروني مستخدم بالفعل';
      case 'invalid-phone-number': return 'رقم الهاتف الذي أدخلته غير صحيح، يرجى التأكد منه.';
      case 'invalid-verification-code': return 'رمز التحقق الذي أدخلته غير صحيح.';
      case 'session-expired': return 'انتهت صلاحية الرمز، يرجى طلب رمز جديد.';
      case 'network-request-failed': return 'خطأ في الاتصال بالإنترنت، يرجى التحقق من الشبكة.';
      case 'weak-password': return 'كلمة المرور ضعيفة جداً';
      case 'operation-not-allowed': return 'طريقة تسجيل الدخول هذه غير مفعلة.';
      case 'expired-action-code': return 'انتهت صلاحية رابط إعادة تعيين كلمة المرور.';
      case 'invalid-action-code': return 'رابط إعادة تعيين كلمة المرور غير صالح.';
      case 'missing-phone-number': return 'يرجى إدخال رقم الهاتف.';
      case 'invalid-verification-id': return 'معرّف جلسة التحقق غير صالح.';
      case 'quota-exceeded': return 'تم تجاوز الحد المسموح لإرسال الرسائل. حاول لاحقًا.';
      case 'captcha-check-failed': return 'فشل التحقق الأمني. حاول مرة أخرى.';
      case 'account-exists-with-different-credential': return 'يوجد حساب بهذا البريد الإلكتروني باستخدام طريقة تسجيل دخول أخرى.';
      case 'credential-already-in-use': return 'بيانات تسجيل الدخول مستخدمة بالفعل مع حساب آخر.';
      case 'provider-already-linked': return 'طريقة تسجيل الدخول هذه مرتبطة بالحساب بالفعل.';
      case 'no-such-provider': return 'طريقة تسجيل الدخول غير مرتبطة بهذا الحساب.';
      case 'requires-recent-login': return 'يرجى تسجيل الدخول مرة أخرى لإتمام هذه العملية.';
      default: return 'حدث خطأ غير متوقع. الرجاء المحاولة مرة أخرى';
    }
  }
}
