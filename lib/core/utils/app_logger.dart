import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:synchronized/synchronized.dart';

class AppLogger {
  final String _tag;
  static final Map<String, AppLogger> _instances = {};
  static final List<String> _pending = [];
  static Timer? _flushTimer;
  static RandomAccessFile? _file;
  static String? _dirPath;
  static bool _initialized = false;
  static bool _flushing = false;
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

    final logger = AppLogger('App');
    logger.info('Logger initialized — device: ${defaultTargetPlatform.name}');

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
    if (_flushing || _pending.isEmpty || _file == null) return;

    _lock.synchronized(() {
      _flushing = true;
      try {
        final batch = _pending.join();
        _pending.clear();
        _file!.writeStringSync(batch);
        _file!.flushSync();
      } catch (_) {
      } finally {
        _flushing = false;
      }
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
      final logger = AppLogger('App');
      logger.info('Recovered from previous crash — written to $_crashLogFilename');
    } catch (_) {
      try { marker.deleteSync(); } catch (_) {}
    }
  }

  static Future<void> markCrash(String error) async {
    if (_dirPath == null) return;
    final marker = File('$_dirPath/juega_crash.marker');
    try {
      await marker.writeAsString(error);
    } catch (_) {}
  }

  void info(String msg) => _enqueue('INFO', msg);
  void warn(String msg) => _enqueue('WARN', msg);
  void error(String msg) => _enqueue('ERROR', msg);
  void sync(String msg) {
    _enqueue('SYNC', msg);
    _flush();
  }

  void _enqueue(String level, String message) {
    if (_pending.length >= _maxQueueSize) {
      _pending.removeAt(0);
    }
    _pending.add(_format(level, message));
    _scheduleFlush();
  }

  void _scheduleFlush() {
    if (_flushTimer == null || !_flushTimer!.isActive) {
      _startFlushTimer();
    }
  }

  String _format(String level, String message) {
    final ts = DateTime.now().toUtc().toIso8601String();
    return '[$ts] [$level] [$_tag] $message\n';
  }
}
