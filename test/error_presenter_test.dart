import 'package:error_handler/error_handler.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('ErrorPresenter shows message and retry', (tester) async {
    var retried = false;
    await tester.pumpWidget(
      MaterialApp(
        home: ErrorPresenter(
          errorInfo: const ErrorInfo(
            title: 'خطأ',
            message: 'حدث خطأ',
            retryable: true,
            actionLabel: 'إعادة المحاولة',
            fieldErrors: <String, List<String>>{
              'email': <String>['email invalid'],
            },
          ),
          onRetry: () => retried = true,
        ),
      ),
    );

    expect(find.text('حدث خطأ'), findsOneWidget);
    expect(find.text('email: email invalid'), findsOneWidget);
    expect(find.text('إعادة المحاولة'), findsOneWidget);

    await tester.tap(find.text('إعادة المحاولة'));
    expect(retried, isTrue);
  });

  testWidgets('RetryableErrorWidget forces retry', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: RetryableErrorWidget(
          errorInfo: const ErrorInfo(message: 'raw'),
          onRetry: () {},
        ),
      ),
    );

    expect(find.text('إعادة المحاولة'), findsOneWidget);
  });

  testWidgets('showErrorSnackBar shows message', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () => showErrorSnackBar(
                context,
                const ErrorInfo(message: 'حدث خطأ'),
              ),
              child: const Text('show'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('show'));
    await tester.pump();
    expect(find.text('حدث خطأ'), findsOneWidget);
  });
}
