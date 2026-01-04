import 'dart:developer' as developer;
import 'package:flutter/foundation.dart';

/// Centralized logging utility for the app
class AppLogger {
  AppLogger._();

  static const String _name = 'HeatBeasts';

  /// Log debug messages (only in debug mode)
  static void debug(String message, {String? tag}) {
    if (kDebugMode) {
      developer.log(
        message,
        name: tag ?? _name,
        level: 500,
      );
    }
  }

  /// Log info messages
  static void info(String message, {String? tag}) {
    developer.log(
      '💡 $message',
      name: tag ?? _name,
      level: 800,
    );
  }

  /// Log warning messages
  static void warning(String message, {String? tag}) {
    developer.log(
      '⚠️ $message',
      name: tag ?? _name,
      level: 900,
    );
  }

  /// Log error messages
  static void error(
    String message, {
    String? tag,
    Object? error,
    StackTrace? stackTrace,
  }) {
    developer.log(
      '❌ $message',
      name: tag ?? _name,
      level: 1000,
      error: error,
      stackTrace: stackTrace,
    );
  }

  /// Log success messages
  static void success(String message, {String? tag}) {
    developer.log(
      '✅ $message',
      name: tag ?? _name,
      level: 800,
    );
  }

  /// Log network requests
  static void network(String message, {String? tag}) {
    if (kDebugMode) {
      developer.log(
        '🌐 $message',
        name: tag ?? '$_name/Network',
        level: 500,
      );
    }
  }

  /// Log navigation events
  static void navigation(String message, {String? tag}) {
    if (kDebugMode) {
      developer.log(
        '🧭 $message',
        name: tag ?? '$_name/Navigation',
        level: 500,
      );
    }
  }

  /// Log with custom emoji/prefix
  static void custom(
    String message, {
    String? tag,
    String prefix = '📝',
    int level = 800,
  }) {
    developer.log(
      '$prefix $message',
      name: tag ?? _name,
      level: level,
    );
  }
}
