

// ignore_for_file: type_annotate_public_apis

import 'package:flutter/foundation.dart';

class AppLogger {
  static void log(String? message) {
    if (kDebugMode) {
      print(message);
    }
  }
}