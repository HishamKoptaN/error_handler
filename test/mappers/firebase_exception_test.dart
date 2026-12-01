import 'package:cloud_functions/cloud_functions.dart';
import 'package:error_handler/error_handler.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('FirebaseException produces friendly safe message', () {
    final info = ErrorHandler.handle(
      error: FirebaseException(
        plugin: 'cloud_firestore',
        code: 'permission-denied',
        message: 'raw secret',
      ),
    );

    expect(info.message, 'ليس لديك صلاحية لهذا الإجراء.');
    expect(info.message, isNot(contains('raw secret')));
    expect(info.code, 'permission-denied');
    expect(info.kind, 'firebase_cloud_firestore');
    expect(info.messageKey, ErrorMessageKeys.forbidden);
  });

  test('FirebaseException unavailable is retryable and reportable', () {
    final info = ErrorHandler.handle(
      error: FirebaseException(
        plugin: 'firebase_storage',
        code: 'unavailable',
        message: 'raw secret',
      ),
    );

    expect(info.retryable, isTrue);
    expect(info.reportToCrashlytics, isTrue);
    expect(info.actionLabel, 'إعادة المحاولة');
  });

  test('FirebaseFunctionsException produces friendly safe message', () {
    final info = ErrorHandler.handle(
      error: FirebaseFunctionsException(
        code: 'unavailable',
        message: 'raw secret',
        details: <String, dynamic>{'secret': 'x'},
      ),
    );

    expect(info.message, 'حدث خطأ في الخادم. حاول لاحقاً.');
    expect(info.message, isNot(contains('raw secret')));
    expect(info.kind, 'firebase_functions');
    expect(info.code, 'unavailable');
    expect(info.retryable, isTrue);
  });

  test('FirebaseFunctionsException invalid-argument maps validation', () {
    final info = ErrorHandler.handle(
      error: FirebaseFunctionsException(
        code: 'invalid-argument',
        message: 'raw secret',
      ),
    );

    expect(info.message, 'تحقق من الحقول المدخلة.');
    expect(info.messageKey, ErrorMessageKeys.validation);
  });
}
