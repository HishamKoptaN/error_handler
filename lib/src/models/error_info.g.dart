// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'error_info.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ErrorInfo _$ErrorInfoFromJson(Map<String, dynamic> json) => _ErrorInfo(
  title: json['title'] as String? ?? "خطأ",
  message: json['message'] as String? ?? "حدث خطأ",
  reportToCrashlytics: json['reportToCrashlytics'] as bool? ?? false,
  fatal: json['fatal'] as bool? ?? false,
);

Map<String, dynamic> _$ErrorInfoToJson(_ErrorInfo instance) =>
    <String, dynamic>{
      'title': instance.title,
      'message': instance.message,
      'reportToCrashlytics': instance.reportToCrashlytics,
      'fatal': instance.fatal,
    };
