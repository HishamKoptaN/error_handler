import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:error_handler/error_handler.dart';
import 'package:error_handler/src/mappers/types/dio_error_mapper.dart';
import 'package:error_handler/src/mappers/types/firebase_error_mapper.dart';
import 'package:error_handler/src/mappers/types/platform_error_mapper.dart';
import 'package:error_handler/src/mappers/types/socket_error_mapper.dart';
import 'package:error_handler/src/mappers/types/timeout_error_mapper.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final requestOptions = RequestOptions();

  test('DioErrorMapper maps timeouts and cancellation', () {
    final mapper = DioErrorMapper();

    expect(
      mapper.map(
        DioException(
          type: DioExceptionType.connectionTimeout,
          requestOptions: requestOptions,
        ),
        null,
      ).message,
      'انتهت مهلة الاتصال',
    );
    expect(
      mapper.map(
        DioException(type: DioExceptionType.cancel, requestOptions: requestOptions),
        null,
      ).message,
      'تم إلغاء الطلب',
    );
  });

  test('DioErrorMapper does not pass raw server message', () {
    final mapper = DioErrorMapper();
    final info = mapper.map(
      DioException(
        type: DioExceptionType.badResponse,
        requestOptions: requestOptions,
        response: Response<dynamic>(
          requestOptions: requestOptions,
          statusCode: 422,
          data: <String, dynamic>{'message': 'raw server secret'},
        ),
      ),
      null,
    );

    expect(info.message, isNot(contains('raw server secret')));
    expect(info.messageKey, ErrorMessageKeys.validation);
  });

  test('FirebaseErrorMapper maps auth codes', () {
    final mapper = FirebaseErrorMapper();
    final info = mapper.map(
      FirebaseAuthException(code: 'wrong-password', message: 'raw'),
      null,
    );

    expect(info.message, 'كلمة المرور غير صحيحة. يرجى المحاولة مرة أخرى');
    expect(info.message, isNot(contains('raw')));
  });

  test('PlatformErrorMapper maps permissions without raw message', () {
    final mapper = PlatformErrorMapper();
    final info = mapper.map(
      PlatformException(code: 'PERMISSION_DENIED', message: 'raw'),
      null,
    );

    expect(info.message, 'تم رفض الصلاحية المطلوبة.');
    expect(info.message, isNot(contains('raw')));
  });

  test('Socket and Timeout mappers produce friendly messages', () {
    expect(
      SocketErrorMapper().map(const SocketException('raw'), null).message,
      'تعذر الاتصال بالإنترنت.',
    );
    expect(
      TimeoutErrorMapper().map(TimeoutException('raw'), null).message,
      'انتهت مهلة الاتصال، حاول مرة أخرى.',
    );
  });
}
