import 'package:dio/dio.dart';

import '../../messages/error_messages.dart';
import '../../models/error_info.dart';
import '../error_mapper.dart';

class UnknownErrorMapper implements ErrorMapper {
  @override
  bool canHandle(Object error, StackTrace? stackTrace) {
    return error is! DioException;
  }

  @override
  ErrorInfo map(Object error, StackTrace? stackTrace) {
    return ErrorInfo(
      message: ErrorMessageCatalog.ar.resolve(ErrorMessageKeys.unknown),
      code: ErrorMessageKeys.unknown,
      kind: ErrorMessageKeys.unknown,
      messageKey: ErrorMessageKeys.unknown,
      reportToCrashlytics: true,
    );
  }
}
