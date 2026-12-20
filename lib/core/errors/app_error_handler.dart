import 'dart:async';

import 'package:flutter/foundation.dart';

abstract final class AppErrorHandler {
  const AppErrorHandler._();

  static void install() {
    FlutterError.onError = (details) {
      FlutterError.presentError(details);
      if (kReleaseMode) {
        Zone.current.handleUncaughtError(
          details.exception,
          details.stack ?? StackTrace.current,
        );
      }
    };

    PlatformDispatcher.instance.onError = (error, stack) {
      if (kDebugMode) {
        debugPrint('Uncaught app error: $error\n$stack');
      }
      return true;
    };
  }
}
