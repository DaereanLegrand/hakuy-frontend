import 'dart:async';
import 'dart:collection';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

class AppLogger {
  final String _tag;
  static String? _filePath;
  static bool _initialized = false;
  static final Map<String, AppLogger> _instances = {};

  static final Queue<String> _pending = Queue<String>();
  static Timer? _flushTimer;
  static IOSink? _sink;
  static bool _flushing = false;

  AppLogger._(this._tag);

  factory AppLogger(String tag) {
    return _instances.putIfAbsent(tag, () => AppLogger._(tag));
  }

  static Future<void> init() async {
    if (_initialized) return;
    final dir = await getApplicationDocumentsDirectory();
    _filePath = '${dir.path}/juega_debug.log';

    _sink = File(_filePath!).openWrite(mode: FileMode.append);
    _startFlushTimer();
    _initialized = true;

    final logger = AppLogger('App');
    logger.info('Logger initialized — device: ${defaultTargetPlatform.name}');

    _checkCrashMarker(dir.path);
  }

  static void _startFlushTimer() {
    _flushTimer?.cancel();
    _flushTimer = Timer.periodic(const Duration(seconds: 2), (_) => _flush());
  }

  static void flushSync() {
    _flush();
    try {
      _sink?.flush();
    } catch (_) {}
  }

  static void _flush() {
    if (_flushing || _pending.isEmpty || _sink == null) return;
    _flushing = true;
    try {
      while (_pending.isNotEmpty) {
        _sink!.write(_pending.removeFirst());
      }
    } catch (_) {
    } finally {
      _flushing = false;
    }
  }

  static void _checkCrashMarker(String dirPath) {
    final marker = File('$dirPath/juega_crash.marker');
    if (!marker.existsSync()) return;
    try {
      final content = marker.readAsStringSync();
      marker.deleteSync();
      final logger = AppLogger('App');
      logger.info('Recovered from previous crash');
      if (content.isNotEmpty) {
        logger.info('Crash details: $content');
      }
    } catch (_) {
      try { marker.deleteSync(); } catch (_) {}
    }
  }

  static Future<void> markCrash(String error) async {
    if (_filePath == null) return;
    final dir = File(_filePath!).parent;
    final marker = File('${dir.path}/juega_crash.marker');
    try {
      await marker.writeAsString(error);
    } catch (_) {}
  }

  void _write(String level, String message) {
    final ts = DateTime.now().toIso8601String();
    final line = '[$ts] [$level] [$_tag] $message\n';

    // ignore: avoid_print
    print(line);

    if (_filePath == null) return;

    if (level == 'ERROR') {
      _writeSync(line);
    } else {
      _enqueue(line);
    }
  }

  void _enqueue(String line) {
    _pending.add(line);
    if (_pending.length > 200) {
      _pending.removeFirst();
    }
  }

  void _writeSync(String line) {
    try {
      _sink?.write(line);
    } catch (_) {
      try {
        File(_filePath!).writeAsStringSync(line, mode: FileMode.append);
      } catch (_) {}
    }
  }

  void sync(String message) {
    _flush();
    _writeSync('[$ts()] [SYNC] [$_tag] $message\n');
    try { _sink?.flush(); } catch (_) {}
  }

  static String ts() => DateTime.now().toIso8601String();

  void info(String message) => _write('INFO', message);

  void warn(String message) => _write('WARN', message);

  void error(String message) {
    _write('ERROR', message);
    _flush();
  }
}
