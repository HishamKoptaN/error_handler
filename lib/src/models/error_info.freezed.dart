// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'error_info.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ErrorInfo {

 String get title; String get message; String get code; String get kind; bool get retryable; int? get retryAfterSeconds; String? get suggestedAction; String? get actionLabel; Map<String, List<String>> get fieldErrors; String? get technicalDetails; String? get messageKey; Map<String, String> get messageArgs; bool get reportToCrashlytics; bool get fatal;
/// Create a copy of ErrorInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorInfoCopyWith<ErrorInfo> get copyWith => _$ErrorInfoCopyWithImpl<ErrorInfo>(this as ErrorInfo, _$identity);

  /// Serializes this ErrorInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorInfo&&(identical(other.title, title) || other.title == title)&&(identical(other.message, message) || other.message == message)&&(identical(other.code, code) || other.code == code)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.retryable, retryable) || other.retryable == retryable)&&(identical(other.retryAfterSeconds, retryAfterSeconds) || other.retryAfterSeconds == retryAfterSeconds)&&(identical(other.suggestedAction, suggestedAction) || other.suggestedAction == suggestedAction)&&(identical(other.actionLabel, actionLabel) || other.actionLabel == actionLabel)&&const DeepCollectionEquality().equals(other.fieldErrors, fieldErrors)&&(identical(other.technicalDetails, technicalDetails) || other.technicalDetails == technicalDetails)&&(identical(other.messageKey, messageKey) || other.messageKey == messageKey)&&const DeepCollectionEquality().equals(other.messageArgs, messageArgs)&&(identical(other.reportToCrashlytics, reportToCrashlytics) || other.reportToCrashlytics == reportToCrashlytics)&&(identical(other.fatal, fatal) || other.fatal == fatal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,message,code,kind,retryable,retryAfterSeconds,suggestedAction,actionLabel,const DeepCollectionEquality().hash(fieldErrors),technicalDetails,messageKey,const DeepCollectionEquality().hash(messageArgs),reportToCrashlytics,fatal);

@override
String toString() {
  return 'ErrorInfo(title: $title, message: $message, code: $code, kind: $kind, retryable: $retryable, retryAfterSeconds: $retryAfterSeconds, suggestedAction: $suggestedAction, actionLabel: $actionLabel, fieldErrors: $fieldErrors, technicalDetails: $technicalDetails, messageKey: $messageKey, messageArgs: $messageArgs, reportToCrashlytics: $reportToCrashlytics, fatal: $fatal)';
}


}

/// @nodoc
abstract mixin class $ErrorInfoCopyWith<$Res>  {
  factory $ErrorInfoCopyWith(ErrorInfo value, $Res Function(ErrorInfo) _then) = _$ErrorInfoCopyWithImpl;
@useResult
$Res call({
 String title, String message, String code, String kind, bool retryable, int? retryAfterSeconds, String? suggestedAction, String? actionLabel, Map<String, List<String>> fieldErrors, String? technicalDetails, String? messageKey, Map<String, String> messageArgs, bool reportToCrashlytics, bool fatal
});




}
/// @nodoc
class _$ErrorInfoCopyWithImpl<$Res>
    implements $ErrorInfoCopyWith<$Res> {
  _$ErrorInfoCopyWithImpl(this._self, this._then);

  final ErrorInfo _self;
  final $Res Function(ErrorInfo) _then;

/// Create a copy of ErrorInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? message = null,Object? code = null,Object? kind = null,Object? retryable = null,Object? retryAfterSeconds = freezed,Object? suggestedAction = freezed,Object? actionLabel = freezed,Object? fieldErrors = null,Object? technicalDetails = freezed,Object? messageKey = freezed,Object? messageArgs = null,Object? reportToCrashlytics = null,Object? fatal = null,}) {
  return _then(_self.copyWith(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,retryable: null == retryable ? _self.retryable : retryable // ignore: cast_nullable_to_non_nullable
as bool,retryAfterSeconds: freezed == retryAfterSeconds ? _self.retryAfterSeconds : retryAfterSeconds // ignore: cast_nullable_to_non_nullable
as int?,suggestedAction: freezed == suggestedAction ? _self.suggestedAction : suggestedAction // ignore: cast_nullable_to_non_nullable
as String?,actionLabel: freezed == actionLabel ? _self.actionLabel : actionLabel // ignore: cast_nullable_to_non_nullable
as String?,fieldErrors: null == fieldErrors ? _self.fieldErrors : fieldErrors // ignore: cast_nullable_to_non_nullable
as Map<String, List<String>>,technicalDetails: freezed == technicalDetails ? _self.technicalDetails : technicalDetails // ignore: cast_nullable_to_non_nullable
as String?,messageKey: freezed == messageKey ? _self.messageKey : messageKey // ignore: cast_nullable_to_non_nullable
as String?,messageArgs: null == messageArgs ? _self.messageArgs : messageArgs // ignore: cast_nullable_to_non_nullable
as Map<String, String>,reportToCrashlytics: null == reportToCrashlytics ? _self.reportToCrashlytics : reportToCrashlytics // ignore: cast_nullable_to_non_nullable
as bool,fatal: null == fatal ? _self.fatal : fatal // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ErrorInfo].
extension ErrorInfoPatterns on ErrorInfo {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ErrorInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ErrorInfo() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ErrorInfo value)  $default,){
final _that = this;
switch (_that) {
case _ErrorInfo():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ErrorInfo value)?  $default,){
final _that = this;
switch (_that) {
case _ErrorInfo() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String message,  String code,  String kind,  bool retryable,  int? retryAfterSeconds,  String? suggestedAction,  String? actionLabel,  Map<String, List<String>> fieldErrors,  String? technicalDetails,  String? messageKey,  Map<String, String> messageArgs,  bool reportToCrashlytics,  bool fatal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ErrorInfo() when $default != null:
return $default(_that.title,_that.message,_that.code,_that.kind,_that.retryable,_that.retryAfterSeconds,_that.suggestedAction,_that.actionLabel,_that.fieldErrors,_that.technicalDetails,_that.messageKey,_that.messageArgs,_that.reportToCrashlytics,_that.fatal);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String message,  String code,  String kind,  bool retryable,  int? retryAfterSeconds,  String? suggestedAction,  String? actionLabel,  Map<String, List<String>> fieldErrors,  String? technicalDetails,  String? messageKey,  Map<String, String> messageArgs,  bool reportToCrashlytics,  bool fatal)  $default,) {final _that = this;
switch (_that) {
case _ErrorInfo():
return $default(_that.title,_that.message,_that.code,_that.kind,_that.retryable,_that.retryAfterSeconds,_that.suggestedAction,_that.actionLabel,_that.fieldErrors,_that.technicalDetails,_that.messageKey,_that.messageArgs,_that.reportToCrashlytics,_that.fatal);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String message,  String code,  String kind,  bool retryable,  int? retryAfterSeconds,  String? suggestedAction,  String? actionLabel,  Map<String, List<String>> fieldErrors,  String? technicalDetails,  String? messageKey,  Map<String, String> messageArgs,  bool reportToCrashlytics,  bool fatal)?  $default,) {final _that = this;
switch (_that) {
case _ErrorInfo() when $default != null:
return $default(_that.title,_that.message,_that.code,_that.kind,_that.retryable,_that.retryAfterSeconds,_that.suggestedAction,_that.actionLabel,_that.fieldErrors,_that.technicalDetails,_that.messageKey,_that.messageArgs,_that.reportToCrashlytics,_that.fatal);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ErrorInfo implements ErrorInfo {
  const _ErrorInfo({this.title = 'خطأ', this.message = 'حدث خطأ', this.code = 'unknown', this.kind = 'unknown', this.retryable = false, this.retryAfterSeconds = null, this.suggestedAction = null, this.actionLabel = null, final  Map<String, List<String>> fieldErrors = const <String, List<String>>{}, this.technicalDetails = null, this.messageKey = null, final  Map<String, String> messageArgs = const <String, String>{}, this.reportToCrashlytics = false, this.fatal = false}): _fieldErrors = fieldErrors,_messageArgs = messageArgs;
  factory _ErrorInfo.fromJson(Map<String, dynamic> json) => _$ErrorInfoFromJson(json);

@override@JsonKey() final  String title;
@override@JsonKey() final  String message;
@override@JsonKey() final  String code;
@override@JsonKey() final  String kind;
@override@JsonKey() final  bool retryable;
@override@JsonKey() final  int? retryAfterSeconds;
@override@JsonKey() final  String? suggestedAction;
@override@JsonKey() final  String? actionLabel;
 final  Map<String, List<String>> _fieldErrors;
@override@JsonKey() Map<String, List<String>> get fieldErrors {
  if (_fieldErrors is EqualUnmodifiableMapView) return _fieldErrors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_fieldErrors);
}

@override@JsonKey() final  String? technicalDetails;
@override@JsonKey() final  String? messageKey;
 final  Map<String, String> _messageArgs;
@override@JsonKey() Map<String, String> get messageArgs {
  if (_messageArgs is EqualUnmodifiableMapView) return _messageArgs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_messageArgs);
}

@override@JsonKey() final  bool reportToCrashlytics;
@override@JsonKey() final  bool fatal;

/// Create a copy of ErrorInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ErrorInfoCopyWith<_ErrorInfo> get copyWith => __$ErrorInfoCopyWithImpl<_ErrorInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ErrorInfoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ErrorInfo&&(identical(other.title, title) || other.title == title)&&(identical(other.message, message) || other.message == message)&&(identical(other.code, code) || other.code == code)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.retryable, retryable) || other.retryable == retryable)&&(identical(other.retryAfterSeconds, retryAfterSeconds) || other.retryAfterSeconds == retryAfterSeconds)&&(identical(other.suggestedAction, suggestedAction) || other.suggestedAction == suggestedAction)&&(identical(other.actionLabel, actionLabel) || other.actionLabel == actionLabel)&&const DeepCollectionEquality().equals(other._fieldErrors, _fieldErrors)&&(identical(other.technicalDetails, technicalDetails) || other.technicalDetails == technicalDetails)&&(identical(other.messageKey, messageKey) || other.messageKey == messageKey)&&const DeepCollectionEquality().equals(other._messageArgs, _messageArgs)&&(identical(other.reportToCrashlytics, reportToCrashlytics) || other.reportToCrashlytics == reportToCrashlytics)&&(identical(other.fatal, fatal) || other.fatal == fatal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,message,code,kind,retryable,retryAfterSeconds,suggestedAction,actionLabel,const DeepCollectionEquality().hash(_fieldErrors),technicalDetails,messageKey,const DeepCollectionEquality().hash(_messageArgs),reportToCrashlytics,fatal);

@override
String toString() {
  return 'ErrorInfo(title: $title, message: $message, code: $code, kind: $kind, retryable: $retryable, retryAfterSeconds: $retryAfterSeconds, suggestedAction: $suggestedAction, actionLabel: $actionLabel, fieldErrors: $fieldErrors, technicalDetails: $technicalDetails, messageKey: $messageKey, messageArgs: $messageArgs, reportToCrashlytics: $reportToCrashlytics, fatal: $fatal)';
}


}

/// @nodoc
abstract mixin class _$ErrorInfoCopyWith<$Res> implements $ErrorInfoCopyWith<$Res> {
  factory _$ErrorInfoCopyWith(_ErrorInfo value, $Res Function(_ErrorInfo) _then) = __$ErrorInfoCopyWithImpl;
@override @useResult
$Res call({
 String title, String message, String code, String kind, bool retryable, int? retryAfterSeconds, String? suggestedAction, String? actionLabel, Map<String, List<String>> fieldErrors, String? technicalDetails, String? messageKey, Map<String, String> messageArgs, bool reportToCrashlytics, bool fatal
});




}
/// @nodoc
class __$ErrorInfoCopyWithImpl<$Res>
    implements _$ErrorInfoCopyWith<$Res> {
  __$ErrorInfoCopyWithImpl(this._self, this._then);

  final _ErrorInfo _self;
  final $Res Function(_ErrorInfo) _then;

/// Create a copy of ErrorInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? message = null,Object? code = null,Object? kind = null,Object? retryable = null,Object? retryAfterSeconds = freezed,Object? suggestedAction = freezed,Object? actionLabel = freezed,Object? fieldErrors = null,Object? technicalDetails = freezed,Object? messageKey = freezed,Object? messageArgs = null,Object? reportToCrashlytics = null,Object? fatal = null,}) {
  return _then(_ErrorInfo(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,retryable: null == retryable ? _self.retryable : retryable // ignore: cast_nullable_to_non_nullable
as bool,retryAfterSeconds: freezed == retryAfterSeconds ? _self.retryAfterSeconds : retryAfterSeconds // ignore: cast_nullable_to_non_nullable
as int?,suggestedAction: freezed == suggestedAction ? _self.suggestedAction : suggestedAction // ignore: cast_nullable_to_non_nullable
as String?,actionLabel: freezed == actionLabel ? _self.actionLabel : actionLabel // ignore: cast_nullable_to_non_nullable
as String?,fieldErrors: null == fieldErrors ? _self._fieldErrors : fieldErrors // ignore: cast_nullable_to_non_nullable
as Map<String, List<String>>,technicalDetails: freezed == technicalDetails ? _self.technicalDetails : technicalDetails // ignore: cast_nullable_to_non_nullable
as String?,messageKey: freezed == messageKey ? _self.messageKey : messageKey // ignore: cast_nullable_to_non_nullable
as String?,messageArgs: null == messageArgs ? _self._messageArgs : messageArgs // ignore: cast_nullable_to_non_nullable
as Map<String, String>,reportToCrashlytics: null == reportToCrashlytics ? _self.reportToCrashlytics : reportToCrashlytics // ignore: cast_nullable_to_non_nullable
as bool,fatal: null == fatal ? _self.fatal : fatal // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
