import 'package:dio/dio.dart';
import 'package:error_handler/error_handler.dart';
import 'package:error_handler/src/mappers/types/dio_error_mapper.dart';
import 'package:error_handler/src/mappers/types/firebase_error_mapper.dart';
import 'package:error_handler/src/mappers/types/platform_error_mapper.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Dio mapper covers exception types and HTTP statuses', () {
    final mapper = DioErrorMapper();
    final requestOptions = RequestOptions();

    for (final type in DioExceptionType.values) {
      final info = mapper.map(
        DioException(type: type, requestOptions: requestOptions),
        null,
      );
      expect(info.message, isNotEmpty);
    }

    for (final status in <int>[400, 401, 403, 404, 429, 500, 502, 503, 504, 418]) {
      final info = mapper.map(
        DioException(
          type: DioExceptionType.badResponse,
          requestOptions: requestOptions,
          response: Response<dynamic>(
            requestOptions: requestOptions,
            statusCode: status,
            data: status == 418 ? 'raw string' : <String, dynamic>{'message': 'raw'},
          ),
        ),
        null,
      );
      expect(info.message, isNotEmpty);
      expect(info.message, isNot(contains('raw string')));
    }
  });

  test('Firebase mapper uses safe default for unknown code', () {
    final mapper = FirebaseErrorMapper();
    final info = mapper.map(
      FirebaseAuthException(code: 'unknown-code', message: 'raw'),
      null,
    );
    expect(info.message, 'حدث خطأ غير متوقع. الرجاء المحاولة مرة أخرى');
    expect(mapper.canHandle(FirebaseAuthException(code: 'x'), null), isTrue);
  });

  test('Platform mapper covers not available and unknown', () {
    final mapper = PlatformErrorMapper();
    expect(
      mapper.map(PlatformException(code: 'NOT_AVAILABLE', message: 'raw'), null).message,
      'هذه الميزة غير متاحة على هذا الجهاز.',
    );
    expect(
      mapper.map(PlatformException(code: 'X', message: 'raw'), null).message,
      isNot(contains('raw')),
    );
  });

  test('NoopErrorReporter does nothing', () {
    const NoopErrorReporter().report(error: Exception('x'));
  });
}
