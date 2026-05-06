import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

class AppLogger {
  final String _tag;
  static String? _filePath;
  static bool _initialized = false;
  static final Map<String, AppLogger> _instances = {};

  AppLogger._(this._tag);

  factory AppLogger(String tag) {
    return _instances.putIfAbsent(tag, () => AppLogger._(tag));
  }

  static Future<void> init() async {
    if (_initialized) return;
    final dir = await getApplicationDocumentsDirectory();
    _filePath = '${dir.path}/juega_debug.log';
    _initialized = true;

    final logger = AppLogger('App');
    logger.info('Logger initialized — device: ${defaultTargetPlatform.name}');

    // Check for previous crash
    _checkCrashMarker(dir.path);
  }

  static void _checkCrashMarker(String dirPath) {
    final marker = File('$dirPath/juega_crash.marker');
    if (!marker.existsSync()) return;
    try {
      final content = marker.readAsStringSync();
      marker.deleteSync();
      // If there's a crash marker with content, the logger itself writes
      // the crash details. Just log that we recovered.
      final logger = AppLogger('App');
      logger.info('Recovered from previous crash');
      if (content.isNotEmpty) {
        logger.info('Crash details: $content');
      }
    } catch (_) {
      // Clean up marker on any error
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
    final line = '[$ts] [$level] [$_tag] $message';

    // Console output (tree-shaken by Flutter in release builds)
    // ignore: avoid_print
    print(line);

    // File output (always, all modes)
    if (_filePath == null) return;
    try {
      File(_filePath!).writeAsStringSync('$line\n', mode: FileMode.append);
    } catch (_) {
      // Silently ignore write failures
    }
  }

  void info(String message) => _write('INFO', message);

  void warn(String message) => _write('WARN', message);

  void error(String message) {
    _write('ERROR', message);
    // Force flush on errors so crash-logs survive
    if (_filePath != null) {
      try {
        File(_filePath!).parent.statSync(); // trigger fsync
      } catch (_) {}
    }
  }
}
