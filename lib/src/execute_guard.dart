import 'package:freezed_annotation/freezed_annotation.dart';

import '../error_handler.dart';
part 'execute_guard.freezed.dart';

@Freezed()
abstract class ExecuteGuard<T> with _$ExecuteGuard<T> {
  const factory ExecuteGuard.success({required T? data}) = Success<T>;
  const factory ExecuteGuard.failure({required ErrorInfo errorInfo}) =
      Failure<T>;
}
