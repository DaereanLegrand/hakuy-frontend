import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter/services.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'core/router/app_router.dart';
import 'core/theme/app_colors.dart';
import 'core/theme/theme_provider.dart';
import 'core/utils/app_logger.dart';
import 'generated/l10n/app_localizations.dart';
import 'shared/services/supabase_config.dart';

@pragma('vm:entry-point')
void _onServiceStart(ServiceInstance service) {
  service.on('stop').listen((_) => service.stopSelf());
}

@pragma('vm:entry-point')
Future<bool> _onServiceIosBackground(ServiceInstance service) async {
  service.on('stop').listen((_) => service.stopSelf());
  return true;
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await AppLogger.init();
  } catch (_) {
    // ignore: avoid_print
    print('[App] Logger init failed — continuing without file logging');
  }

  final crashLog = AppLogger('Crash');
  FlutterError.onError = (details) {
    final msg = details.exception.toString();
    final stack = details.stack?.toString() ?? '';
    if (msg == 'Cancelled' && stack.contains('TileLoader._renderTile')) {
      return;
    }
    crashLog.error('Flutter error: $msg\n$stack');
    AppLogger.markCrash(msg);
    FlutterError.presentError(details);
  };
  PlatformDispatcher.instance.onError = (error, stack) {
    crashLog.error('Unhandled error: $error\n$stack');
    AppLogger.markCrash(error.toString());
    return false;
  };

  try {
    await initializeDateFormatting('es');
  } catch (_) {
    crashLog.info('Date formatting init failed — continuing');
  }

  try {
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
    ]);
  } catch (_) {}

  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: JuegaColors.transparent,
    statusBarIconBrightness: Brightness.dark,
  ));

  try {
    await SupabaseConfig.initialize();
  } catch (e, st) {
    crashLog.error('Supabase init failed: $e\n$st');
  }

  // Wait for session recovery to complete before rendering the app.
  // Without this, setInitialSession() briefly makes the user appear
  // authenticated, but then recoverSession() runs async and may clear
  // the session if the stored refresh token is invalid (e.g. local
  // Supabase was reset, invalidating all DB sessions). This causes a
  // flash of authenticated UI + failed API calls before the redirect
  // to login.
  try {
    if (SupabaseConfig.currentUser != null) {
      await Supabase.instance.client.auth.onAuthStateChange
          .where((event) => event.event != AuthChangeEvent.initialSession)
          .first
          .timeout(const Duration(seconds: 10));
    }
  } catch (_) {
    // Supabase not initialized, recovery timed out, or no event fired.
    // The auth provider will use the current session state as-is.
  }

  await FlutterBackgroundService().configure(
    androidConfiguration: AndroidConfiguration(
      onStart: _onServiceStart,
      autoStart: false,
      autoStartOnBoot: false,
      isForegroundMode: true,
      foregroundServiceNotificationId: 888,
      initialNotificationTitle: 'Juega',
      initialNotificationContent: 'Registrando tu ruta...',
      foregroundServiceTypes: [AndroidForegroundType.location],
    ),
    iosConfiguration: IosConfiguration(
      autoStart: false,
      onForeground: _onServiceStart,
      onBackground: _onServiceIosBackground,
    ),
  );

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
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('es'),
      ],
      locale: const Locale('es'),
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
