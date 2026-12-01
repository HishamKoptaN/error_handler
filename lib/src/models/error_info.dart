import 'package:freezed_annotation/freezed_annotation.dart';

part 'error_info.freezed.dart';
part 'error_info.g.dart';

@freezed
abstract class ErrorInfo with _$ErrorInfo {
  const factory ErrorInfo({
    @Default('خطأ') String title,
    @Default('حدث خطأ') String message,
    @Default('unknown') String code,
    @Default('unknown') String kind,
    @Default(false) bool retryable,
    @Default(null) int? retryAfterSeconds,
    @Default(null) String? suggestedAction,
    @Default(null) String? actionLabel,
    @Default(<String, List<String>>{}) Map<String, List<String>> fieldErrors,
    @Default(null) String? technicalDetails,
    @Default(null) String? messageKey,
    @Default(<String, String>{}) Map<String, String> messageArgs,
    @Default(false) bool reportToCrashlytics,
    @Default(false) bool fatal,
  }) = _ErrorInfo;
  factory ErrorInfo.fromJson(Map<String, dynamic> json) =>
      _$ErrorInfoFromJson(json);
}
