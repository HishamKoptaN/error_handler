# مثال Sentry

```dart
import 'package:error_handler/error_handler.dart';
import 'package:flutter/widgets.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SentryFlutter.init(
    (options) {
      options.dsn = const String.fromEnvironment(
        'SENTRY_DSN',
        defaultValue: 'YOUR_SENTRY_DSN',
      );
      options.tracesSampleRate = 1.0;
      options.sendDefaultPii = false;
    },
    appRunner: () {
      ErrorHandler.setReporter(const SentryErrorReporter());
      runApp(const App());
    },
  );
}
```

لا تضع DSN أو أسراراً في المستودع. استخدم `--dart-define=SENTRY_DSN=...` أو آلية أسرار CI. `SentryErrorReporter` يرسل `code`, `kind`, `messageKey`, `operation`, `retryable`, `fatal` فقط ولا يرسل `technicalDetails`. `options.sendDefaultPii = false;` يقلل جمع البيانات الشخصية.
