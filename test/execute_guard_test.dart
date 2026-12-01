import 'package:error_handler/error_handler.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('customExecuteApiCall returns success and failure', () async {
    final success = await customExecuteApiCall(() async => 1);
    expect(success, isA<Success<int>>());
    expect((success as Success<int>).data, 1);

    final failure = await customExecuteApiCall<int>(() async => throw Exception('x'));
    expect(failure, isA<Failure<int>>());
    expect(
      (failure as Failure<int>).errorInfo.message,
      'حدث خطأ غير متوقع. حاول مرة أخرى.',
    );
  });

  testWidgets('CustomErrorWidget shows message and retry', (tester) async {
    var retried = false;
    await tester.pumpWidget(
      MaterialApp(
        home: CustomErrorWidget(
          message: 'حدث خطأ',
          onRetry: () => retried = true,
        ),
      ),
    );

    expect(find.text('حدث خطأ'), findsOneWidget);
    await tester.tap(find.text('إعادة المحاولة'));
    expect(retried, isTrue);
  });
}
