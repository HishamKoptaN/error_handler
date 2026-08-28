import 'package:error_handler/src/execute_guard.dart';

import 'error_handler.dart';

Future<ExecuteGuard<T>> customExecuteApiCall<T>(Future<T> Function() action) async {
  try {
    final result = await action();
    return ExecuteGuard.success(data: result);
  } catch (error, stackTrace) {
    return ExecuteGuard.failure(
      errorInfo: ErrorHandler.handle(error: error, stackTrace: stackTrace),
    );
  }
}
