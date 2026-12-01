import 'package:error_handler/error_handler.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ApiErrorParser', () {
    test('parses RFC 7807 problem details', () {
      final parsed = ApiErrorParser.parse(
        const <String, dynamic>{
          'type': 'https://example.com/problems/validation',
          'title': 'Validation failed',
          'status': 422,
          'detail': 'raw detail',
        },
        status: 422,
      );

      expect(parsed.status, 422);
      expect(parsed.messageKey, ErrorMessageKeys.validation);
      expect(parsed.toErrorInfo().message, 'تحقق من الحقول المدخلة.');
      expect(parsed.toErrorInfo().message, isNot(contains('raw detail')));
    });

    test('parses field errors', () {
      final parsed = ApiErrorParser.parse(
        const <String, dynamic>{
          'message': 'raw server message',
          'errors': <String, dynamic>{
            'email': <String>['email invalid'],
            'password': <String>['password short'],
          },
        },
      );

      expect(parsed.fieldErrors['email'], contains('email invalid'));
      expect(parsed.fieldErrors['password'], contains('password short'));
      expect(parsed.messageKey, ErrorMessageKeys.validation);
      expect(parsed.toErrorInfo().fieldErrors, parsed.fieldErrors);
    });

    test('does not use raw server message for user-facing output', () {
      final info = ApiErrorParser.parse(
        const <String, dynamic>{'message': 'raw secret server error'},
      ).toErrorInfo();

      expect(info.message, ErrorMessageCatalog.ar.fallbackMessage);
      expect(info.message, isNot(contains('raw secret')));
    });

    test('marks retryable server errors', () {
      final info = ApiErrorParser.parse(null, status: 503).toErrorInfo();

      expect(info.retryable, isTrue);
      expect(info.messageKey, ErrorMessageKeys.server);
      expect(info.actionLabel, 'إعادة المحاولة');
    });
  });
}
