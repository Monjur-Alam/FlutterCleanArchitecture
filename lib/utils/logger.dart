import 'package:flutter/foundation.dart';

void logDebug(Object? message) {
  if (kDebugMode) {
    // ignore: avoid_print
    print(message);
  }
}
