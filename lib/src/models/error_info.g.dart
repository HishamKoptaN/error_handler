// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: unnecessary_null_in_if_null_operators

part of 'error_info.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ErrorInfo _$ErrorInfoFromJson(Map<String, dynamic> json) => _ErrorInfo(
  title: json['title'] as String? ?? 'خطأ',
  message: json['message'] as String? ?? 'حدث خطأ',
  code: json['code'] as String? ?? 'unknown',
  kind: json['kind'] as String? ?? 'unknown',
  retryable: json['retryable'] as bool? ?? false,
  retryAfterSeconds: (json['retryAfterSeconds'] as num?)?.toInt() ?? null,
  suggestedAction: json['suggestedAction'] as String? ?? null,
  actionLabel: json['actionLabel'] as String? ?? null,
  fieldErrors:
      (json['fieldErrors'] as Map<String, dynamic>?)?.map(
        (k, e) =>
            MapEntry(k, (e as List<dynamic>).map((e) => e as String).toList()),
      ) ??
      const <String, List<String>>{},
  technicalDetails: json['technicalDetails'] as String? ?? null,
  messageKey: json['messageKey'] as String? ?? null,
  messageArgs:
      (json['messageArgs'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ) ??
      const <String, String>{},
  reportToCrashlytics: json['reportToCrashlytics'] as bool? ?? false,
  fatal: json['fatal'] as bool? ?? false,
);

Map<String, dynamic> _$ErrorInfoToJson(_ErrorInfo instance) =>
    <String, dynamic>{
      'title': instance.title,
      'message': instance.message,
      'code': instance.code,
      'kind': instance.kind,
      'retryable': instance.retryable,
      'retryAfterSeconds': instance.retryAfterSeconds,
      'suggestedAction': instance.suggestedAction,
      'actionLabel': instance.actionLabel,
      'fieldErrors': instance.fieldErrors,
      'technicalDetails': instance.technicalDetails,
      'messageKey': instance.messageKey,
      'messageArgs': instance.messageArgs,
      'reportToCrashlytics': instance.reportToCrashlytics,
      'fatal': instance.fatal,
    };
