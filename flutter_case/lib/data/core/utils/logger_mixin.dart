import 'dart:developer' as dev show log;

import 'package:flutter/foundation.dart';

mixin LoggerMixin {
  void log(
    String message, {
    bool withDebugPrint = false,
    bool timeVisible = true,
  }) {
    String text = "";
    if (timeVisible) {
      final String time = DateTime.now().toIso8601String();
      text = "[$time] - ($runtimeType): $message";
    } else {
      text = "($runtimeType): $message";
    }

    if (kDebugMode) dev.log(text, level: 0);

    if (withDebugPrint) {
      debugPrint(message);
    }
  }
}
