import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'core/router/app_router.dart';
import 'core/theme/theme_provider.dart';
import 'core/utils/app_logger.dart';
import 'shared/services/supabase_config.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await AppLogger.init();
  } catch (_) {
    // Logger failed to initialize — non-fatal, app continues without file logging
    // ignore: avoid_print
    print('[App] Logger init failed — continuing without file logging');
  }

  await initializeDateFormatting('es');

  // Lock to portrait + landscape (cyclists may rotate device in mount)
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);

  // Make status bar transparent so map bleeds to top
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
  ));

  await SupabaseConfig.initialize();

  // Global error handlers — catch all unhandled errors
  final crashLog = AppLogger('Crash');
  FlutterError.onError = (details) {
    crashLog.error('Flutter error: ${details.exception}\n${details.stack}');
    AppLogger.markCrash(details.exception.toString());
    FlutterError.presentError(details);
  };
  PlatformDispatcher.instance.onError = (error, stack) {
    crashLog.error('Unhandled error: $error\n$stack');
    AppLogger.markCrash(error.toString());
    return false;
  };

  runApp(
    const ProviderScope(
      child: JuegaApp(),
    ),
  );
}

class JuegaApp extends ConsumerWidget {
  const JuegaApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router    = ref.watch(routerProvider);
    final themeData = ref.watch(activeThemeDataProvider);

    return MaterialApp.router(
      title: 'Juega!',
      debugShowCheckedModeBanner: false,
      theme: themeData,
      routerConfig: router,
      builder: (context, child) {
        // Enforce text scale factor for consistent UI across devices
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: TextScaler.linear(
              MediaQuery.of(context).textScaler.scale(1.0).clamp(0.85, 1.15),
            ),
          ),
          child: child!,
        );
      },
    );
  }
}
