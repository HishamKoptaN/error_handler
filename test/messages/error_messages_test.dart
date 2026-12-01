import 'package:error_handler/error_handler.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ErrorMessageCatalog', () {
    test('resolves known keys in Arabic', () {
      expect(
        ErrorMessageCatalog.ar.resolve(ErrorMessageKeys.validation),
        'تحقق من الحقول المدخلة.',
      );
    });

    test('falls back for unknown or raw keys', () {
      expect(
        ErrorMessageCatalog.ar.resolve('raw_server_message'),
        ErrorMessageCatalog.ar.fallbackMessage,
      );
      expect(
        ErrorMessageCatalog.en.resolve(null),
        ErrorMessageCatalog.en.fallbackMessage,
      );
    });

    test('interpolates safe args', () {
      final catalog = ErrorMessageCatalog.ar.merge(
        const ErrorMessageCatalog(
          messages: <String, String>{'field': 'حقل {name} غير صالح'},
        ),
      );

      expect(
        catalog.resolve('field', args: const <String, String>{'name': 'email'}),
        'حقل email غير صالح',
      );
    });

    test('merge keeps app overrides', () {
      final merged = ErrorMessageCatalog.ar.merge(
        const ErrorMessageCatalog(
          messages: <String, String>{ErrorMessageKeys.unknown: 'custom'},
        ),
      );

      expect(merged.resolve(ErrorMessageKeys.unknown), 'custom');
      expect(merged.resolve(ErrorMessageKeys.validation),
          ErrorMessageCatalog.ar.resolve(ErrorMessageKeys.validation));
    });
  });
}
