# مثال Firebase Crashlytics

```dart
import 'dart:async';
import 'dart:ui';

import 'package:error_handler/error_handler.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();
  await FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(!kDebugMode);

  // يستقبل الأخطاء التي تمر عبر error_handler ويرسلها بأمان إلى Crashlytics.
  ErrorHandler.setReporter(CrashlyticsErrorReporter());

  // تمرير أخطاء Flutter والمنصة كذلك.
  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
  PlatformDispatcher.instance.onError = (error, stackTrace) {
    FirebaseCrashlytics.instance.recordError(error, stackTrace, fatal: true);
    return true;
  };

  runApp(const App());
}
```

`CrashlyticsErrorReporter` يرسل `code`, `kind`, `messageKey`, و`operation` فقط. لا يرسل `technicalDetails` ولا رسالة المستخدم الخام. لا يقوم بتهيئة Firebase ولا `FirebaseCrashlytics`؛ التطبيق مسؤول عن `Firebase.initializeApp()` وإعداد المنصة.
