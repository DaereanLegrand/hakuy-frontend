import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:synchronized/synchronized.dart';

/// Centralized application logger with conditional compilation.
///
/// ## Production behavior (kReleaseMode)
/// - `error()`, `warn()`, `emergency()` — always active, written to file
/// - `info()` and `debug()` — **compiled out** at runtime (zero overhead)
///
/// ## Debug behavior
/// - All levels written to console via `debugPrint` AND file
class AppLogger {
  final String _tag;
  static final Map<String, AppLogger> _instances = {};
  static final List<String> _pending = [];
  static Timer? _flushTimer;
  static RandomAccessFile? _file;
  static String? _dirPath;
  static bool _initialized = false;
  static final Lock _lock = Lock();

  static const String _logFilename = 'juega_debug.log';
  static const String _crashLogFilename = 'juega_crash.log';
  static const Duration _flushInterval = Duration(seconds: 2);
  static const int _maxQueueSize = 200;
  static const int _maxInstances = 50;

  AppLogger._(this._tag);

  factory AppLogger(String tag) {
    if (_instances.length >= _maxInstances) {
      _instances.remove(_instances.keys.first);
    }
    return _instances.putIfAbsent(tag, () => AppLogger._(tag));
  }

  static Future<void> init() async {
    if (_initialized) return;
    final dir = await getApplicationDocumentsDirectory();
    _dirPath = dir.path;

    final path = '${dir.path}/$_logFilename';
    _file = await File(path).open(mode: FileMode.append);
    _initialized = true;
    _startFlushTimer();

    AppLogger('App').info('Logger initialized — device: ${defaultTargetPlatform.name}');

    _checkCrashMarker(dir.path);
  }

  static void dispose() {
    _flushTimer?.cancel();
    _flushTimer = null;
    _flush();
    _file?.closeSync();
    _file = null;
    _initialized = false;
    _pending.clear();
  }

  static void _startFlushTimer() {
    _flushTimer?.cancel();
    _flushTimer = Timer.periodic(_flushInterval, (_) => _flush());
  }

  static void flushSync() {
    _flush();
  }

  static void _flush() {
    if (_pending.isEmpty || _file == null) return;

    _lock.synchronized(() {
      if (_pending.isEmpty) return;
      try {
        for (final entry in _pending) {
          _file!.writeStringSync(entry);
        }
        _pending.clear();
        _file!.flushSync();
      } catch (_) {}
    });
  }

  static void _checkCrashMarker(String dirPath) {
    final marker = File('$dirPath/juega_crash.marker');
    if (!marker.existsSync()) return;
    try {
      final content = marker.readAsStringSync();
      marker.deleteSync();
      final crashLog = File('$dirPath/$_crashLogFilename');
      crashLog.writeAsStringSync(
        '--- Crash recovered at ${DateTime.now().toUtc().toIso8601String()} ---\n$content\n',
        mode: FileMode.append,
      );
      AppLogger('App').info('Recovered from previous crash — written to $_crashLogFilename');
    } catch (_) {
      try {
        marker.deleteSync();
      } catch (_) {}
    }
  }

  static Future<void> markCrash(String error) async {
    if (_dirPath == null) return;
    final marker = File('$_dirPath/juega_crash.marker');
    try {
      await marker.writeAsString(error);
    } catch (_) {}
  }

  void debug(String message, [Object? error, StackTrace? stack]) {
    if (kReleaseMode) return;
    _enqueue('DEBUG', message, error, stack);
  }

  void info(String message, [Object? error, StackTrace? stack]) {
    if (kReleaseMode) return;
    _enqueue('INFO', message, error, stack);
  }

  void warn(String message, [Object? error, StackTrace? stack]) {
    _enqueue('WARN', message, error, stack);
  }

  void error(String message, [Object? error, StackTrace? stack]) {
    _enqueue('ERROR', message, error, stack);
  }

  void emergency(String message, [Object? error, StackTrace? stack]) {
    _enqueue('EMERGENCY', message, error, stack);
    _flush();
  }

  void sync(String message) => emergency(message);

  void _enqueue(String level, String message, [Object? error, StackTrace? stack]) {
    final entry = _format(level, message, error, stack);

    if (!kReleaseMode) {
      debugPrint(entry.trim());
    }

    if (kReleaseMode && level != 'ERROR' && level != 'WARN' && level != 'EMERGENCY') return;

    _enqueueForFile(entry);
  }

  void _enqueueForFile(String entry) {
    if (_pending.length >= _maxQueueSize) {
      _pending.removeAt(0);
    }
    _pending.add(entry);
    _scheduleFlush();
  }

  void _scheduleFlush() {
    if (_flushTimer == null || !_flushTimer!.isActive) {
      _startFlushTimer();
    }
  }

  String _format(String level, String message, [Object? error, StackTrace? stack]) {
    final ts = DateTime.now().toUtc().toIso8601String();
    final sb = StringBuffer('[$ts] [$level] [$_tag] $message');
    if (error != null) {
      sb.write(' | error: $error');
    }
    if (stack != null) {
      sb.write('\n$stack');
    }
    sb.write('\n');
    return sb.toString();
  }
}
