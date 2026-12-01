import '../messages/error_messages.dart';
import 'parsed_api_error.dart';

/// محلل أشكال أخطاء API الشائعة بدون تمرير نصوص خام للمستخدم.
final class ApiErrorParser {
  const ApiErrorParser._();

  static ParsedApiError parse(dynamic body, {int? status}) {
    final map = _asMap(body);
    final nested = _asMap(map?['error']) ??
        _asMap(map?['data']) ??
        _asMap(map?['meta']);
    final merged = <String, dynamic>{...?map, ...?nested};
    final effectiveStatus = status ?? _int(merged['status'] ?? merged['statusCode']);
    final fieldErrors = _fieldErrors(merged['errors'] ?? merged['fieldErrors']);
    final code = _string(merged['code'] ?? merged['errorCode'] ?? merged['type']);

    return ParsedApiError(
      status: effectiveStatus,
      code: code,
      title: _string(merged['title']),
      serverMessage: _string(merged['message'] ?? merged['detail'] ?? merged['error']),
      messageKey: _messageKey(code, effectiveStatus, fieldErrors),
      retryable: _retryable(effectiveStatus, code),
      retryAfterSeconds: _int(merged['retryAfter'] ?? merged['retry_after']),
      fieldErrors: fieldErrors,
      technicalDetails: body?.toString(),
      raw: body,
    );
  }

  static String? _messageKey(String? code, int? status, Map<String, List<String>> fieldErrors) {
    if (fieldErrors.isNotEmpty) return ErrorMessageKeys.validation;
    final normalized = code?.trim().toLowerCase().replaceAll('-', '_');
    if (_codeKeys.containsKey(normalized)) return _codeKeys[normalized];
    switch (status) {
      case 401: return ErrorMessageKeys.unauthorized;
      case 403: return ErrorMessageKeys.forbidden;
      case 404: return ErrorMessageKeys.notFound;
      case 408: return ErrorMessageKeys.timeout;
      case 422: return ErrorMessageKeys.validation;
      case 429: case 500: case 502: case 503: case 504: return ErrorMessageKeys.server;
      default: return null;
    }
  }

  static bool _retryable(int? status, String? code) =>
      status == 429 || (status != null && status >= 500) || (code?.toLowerCase().contains('network') ?? false);

  static Map<String, List<String>> _fieldErrors(dynamic value) {
    final result = <String, List<String>>{};
    if (value is Map) {
      value.forEach((key, val) {
        final messages = _messages(val);
        if (messages.isNotEmpty) result['$key'] = messages;
      });
    } else if (value is List) {
      final messages = _messages(value);
      if (messages.isNotEmpty) result['_'] = messages;
    }
    return result;
  }

  static List<String> _messages(dynamic value) {
    if (value == null) return const <String>[];
    if (value is String) return value.trim().isEmpty ? [] : [value.trim()];
    if (value is List) return value.map(_string).whereType<String>().where((s) => s.isNotEmpty).toList();
    if (value is Map) {
      final message = _string(value['message'] ?? value['error'] ?? value['detail']);
      return message == null ? const <String>[] : <String>[message];
    }
    return <String>['$value'];
  }

  static Map<String, dynamic>? _asMap(dynamic body) {
    if (body is Map<String, dynamic>) return body;
    if (body is Map) return body.map((k, v) => MapEntry('$k', v));
    return null;
  }

  static String? _string(dynamic value) {
    if (value == null) return null;
    if (value is String) return value.trim().isEmpty ? null : value.trim();
    if (value is num || value is bool) return '$value';
    return null;
  }

  static int? _int(dynamic value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    if (value is String) return int.tryParse(value);
    return null;
  }
}

const Map<String, String?> _codeKeys = <String, String?>{
  'network_request_failed': ErrorMessageKeys.network,
  'offline': ErrorMessageKeys.offline,
  'timeout': ErrorMessageKeys.timeout,
  'server_error': ErrorMessageKeys.server,
  'unauthorized': ErrorMessageKeys.unauthorized,
  'forbidden': ErrorMessageKeys.forbidden,
  'permission_denied': ErrorMessageKeys.permissionDenied,
  'not_found': ErrorMessageKeys.notFound,
  'not_available': ErrorMessageKeys.notAvailable,
  'validation_error': ErrorMessageKeys.validation,
  'too_many_requests': ErrorMessageKeys.server,
};
