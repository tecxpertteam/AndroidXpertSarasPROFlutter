import 'package:logger/logger.dart';

import '../config/env_config.dart';

/// App-wide logger wrapper.
class AppLogger {
  AppLogger._();

  static final Logger _logger = Logger(
    printer: PrettyPrinter(
      methodCount: 0,
      errorMethodCount: 5,
      lineLength: 80,
      colors: true,
      printEmojis: false,
    ),
    level: Level.debug,
  );

  static void d(String message, [Object? error, StackTrace? stackTrace]) {
    if (!EnvConfig.enableLogging) return;
    _logger.d(message, error: error, stackTrace: stackTrace);
  }

  static void i(String message, [Object? error, StackTrace? stackTrace]) {
    if (!EnvConfig.enableLogging) return;
    _logger.i(message, error: error, stackTrace: stackTrace);
  }

  static void w(String message, [Object? error, StackTrace? stackTrace]) {
    if (!EnvConfig.enableLogging) return;
    _logger.w(message, error: error, stackTrace: stackTrace);
  }

  static void e(String message, [Object? error, StackTrace? stackTrace]) {
    if (!EnvConfig.enableLogging) return;
    _logger.e(message, error: error, stackTrace: stackTrace);
  }
}
