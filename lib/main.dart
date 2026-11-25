import 'dart:io' show Platform, exit;
import 'dart:ui';


import 'package:flutter/foundation.dart' as foundation;
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter/services.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:purchases_flutter/purchases_flutter.dart' as rc;
import 'package:supabase_flutter/supabase_flutter.dart';

import 'core/router/app_router.dart';
import 'core/theme/app_colors.dart';
import 'core/theme/theme_provider.dart';
import 'core/utils/app_logger.dart';
import 'generated/l10n/app_localizations.dart';
import 'core/services/billing_service.dart' show revenueCatPublicSdkKey;
import 'shared/services/supabase_config.dart';
import 'crypto/e2ee_key_store.dart';
import 'crypto/e2ee_service.dart';

String _notificationStringForLocale(String localeName) {
  const notifications = {
    'es': 'Registrando tu ruta...',
    'en': 'Recording your route...',
    'fr': 'Enregistrement de votre parcours...',
    'pt': 'Gravando sua rota...',
    'ja': 'ルートを記録中...',
    'zh': '正在记录路线...',
    'de': 'Route wird aufgezeichnet...',
    'it': 'Registrazione del percorso...',
    'ko': '경로 기록 중...',
    'ru': 'Запись маршрута...',
    'ar': 'جارٍ تسجيل المسار...',
    'hi': 'रूट रिकॉर्ड किया जा रहा है...',
    'nl': 'Route wordt opgenomen...',
    'tr': 'Rota kaydediliyor...',
    'vi': 'Đang ghi lại lộ trình...',
    'th': 'กำลังบันทึกเส้นทาง...',
    'pl': 'Nagrywanie trasy...',
    'sv': 'Spelar in din rutt...',
  };
  final code = localeName.split('_').first;
  return notifications[code] ?? notifications['en']!;
}

@pragma('vm:entry-point')
void _onServiceStart(ServiceInstance service) {
  service.on('stop').listen((_) => service.stopSelf());
}

@pragma('vm:entry-point')
Future<bool> _onServiceIosBackground(ServiceInstance service) async {
  service.on('stop').listen((_) => service.stopSelf());
  return true;
}

String _explainError(String msg, String stack) {
  if (msg == 'Cancelled') {
    return 'Map tile loading was cancelled because the user navigated away before the tile finished rendering. This is expected and does not indicate a bug.';
  }
  if (msg.contains('No daily seed')) {
    return 'The daily prisma seed was not found in the database for today\'s date. The pg_cron job may not have run yet, or the container was started after the scheduled cron time (00:01 UTC). The app will retry on next restart or cold start.';
  }
  if (msg.contains('SocketException') || msg.contains('HandshakeException')) {
    return 'A network connection failed. This could be due to no internet connection, a server outage, or the Cloudflare tunnel being down.';
  }
  if (msg.contains('TimeoutException')) {
    return 'A network request timed out. The server may be slow or unreachable.';
  }
  if (msg.contains('PGRST')) {
    return 'A Supabase/PostgREST database error occurred. Check the backend logs for the specific query that failed.';
  }
  if (msg.contains('AuthException') || msg.contains('invalid_credentials')) {
    return 'An authentication error occurred. The session may have expired or the credentials are invalid.';
  }
  if (msg.contains('StorageException') || msg.contains('storage')) {
    return 'A Supabase Storage error occurred. This could be a permission issue, bucket misconfiguration, or upload limit exceeded.';
  }
  if (msg.contains('Barometer is not available')) {
    return 'The barometer sensor is not available on this device (expected on iOS Simulator). Altitude and slope will remain at 0.';
  }
  return '';
}

Future<void> _showFatalError() async {
  runApp(
    MaterialApp(
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en'), Locale('es'), Locale('fr'), Locale('pt'), Locale('ja'),
        Locale('zh'), Locale('de'), Locale('it'), Locale('ko'), Locale('ru'),
        Locale('ar'), Locale('hi'), Locale('nl'), Locale('tr'), Locale('vi'),
        Locale('th'), Locale('pl'), Locale('sv'),
      ],
      home: const _FatalErrorScreen(),
    ),
  );
  // [S-CQ-011] Flush pending log entries and write the crash marker before
  // exit(0) — dart:io exit() does not wait for async work, so pending queue
  // entries and crash markers would otherwise never reach disk.
  await Future.delayed(const Duration(seconds: 2));
  AppLogger.flushSync();
  await AppLogger.markCrash('Fatal error');
  exit(0);
}

class _FatalErrorScreen extends StatelessWidget {
  const _FatalErrorScreen();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: const Color(0xFF000000),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.cloud_off, size: 64, color: Color(0xFFB71C1C)),
              const SizedBox(height: 24),
              Text(
                l10n.fatalErrorServerDown,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Color(0xFFFFFFFF),
                  fontSize: 18,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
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

  // Suppress PII-leaking SplashDebug logs in release mode and
  // "Cancelled" tile noise in all modes
  // (ImageStreamCompleter, FlutterError.dumpErrorToConsole — these bypass FlutterError.onError)
  final originalDebugPrint = foundation.debugPrint;
  foundation.debugPrint = (String? message, {int? wrapWidth}) {
    if (foundation.kReleaseMode && message != null && message.startsWith('[SplashDebug]')) return;
    if (message != null && message.contains('Cancelled')) return;
    originalDebugPrint(message, wrapWidth: wrapWidth);
  };

  FlutterError.onError = (details) {
    final msg = details.exception.toString();
    final stack = details.stack?.toString() ?? '';
    final reason = _explainError(msg, stack);

    if (msg == 'Cancelled') {
      // [MAPS-DEBUG] Expected tile cancellation (flutter_map/vector_map_tiles)
      // during camera moves. The debugPrint suppression above only covers
      // messages routed through debugPrint — this handler bypassed it and
      // flooded the console. Drop it entirely.
      return;
    }

    if (reason.isNotEmpty) {
      crashLog.error('Flutter error: $msg | reason: $reason\n$stack');
    } else {
      crashLog.error('Flutter error: $msg\n$stack');
    }
    AppLogger.markCrash(msg);
    FlutterError.presentError(details);
  };
  PlatformDispatcher.instance.onError = (error, stack) {
    final reason = _explainError(error.toString(), stack.toString());
    if (reason.isNotEmpty) {
      crashLog.error('Unhandled error: $error | reason: $reason\n$stack');
    } else {
      crashLog.error('Unhandled error: $error\n$stack');
    }
    AppLogger.markCrash(error.toString());
    return false;
  };

  try {
    await initializeDateFormatting(Platform.localeName);
  } catch (_) {
    crashLog.info('Date formatting init failed — continuing');
  }

  try {
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
    ]);
  } catch (_) {}

  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: HakuyColors.transparent,
    statusBarIconBrightness: Brightness.dark,
  ));

  debugPrint('[SplashDebug] Main Supabase URL: ${SupabaseConfig.supabaseUrl}');
  debugPrint('[SplashDebug] Main isLocal: ${SupabaseConfig.isLocal}');
  debugPrint('[SplashDebug] Main effectiveUrl: ${SupabaseConfig.effectiveUrl}');

  try {
    await SupabaseConfig.initialize();
    debugPrint('[SplashDebug] Main Supabase initialized OK');
  } catch (e, st) {
    crashLog.error('Supabase init failed: $e\n$st');
    debugPrint('[SplashDebug] Main Supabase init FAILED: $e\n$st');
    _showFatalError();
    return;
  }

  debugPrint('[SplashDebug] Main currentUser after init: ${SupabaseConfig.currentUser?.id}');

  try {
    // [S-CQ-002] Only wait when a restored session actually needs refresh
    // confirmation: supabase_flutter's setInitialSession() already emits
    // AuthChangeEvent.initialSession (with the session) during initialize(),
    // and recoverSession() emits nothing for unexpired sessions — so the old
    // unconditional wait dead-delayed 5s on every cold start. Only an expired
    // stored session triggers a follow-up event (tokenRefreshed/signedOut).
    final session = SupabaseConfig.currentSession;
    if (SupabaseConfig.currentUser != null &&
        session != null &&
        session.isExpired) {
      debugPrint('[SplashDebug] Main waiting for session recovery...');
      await Supabase.instance.client.auth.onAuthStateChange
          .where((event) => event.event != AuthChangeEvent.initialSession)
          .first
          .timeout(const Duration(seconds: 5));
      debugPrint('[SplashDebug] Main session recovery event received');
    } else {
      debugPrint('[SplashDebug] Main skipping session recovery wait');
    }
  } catch (e) {
    debugPrint('[SplashDebug] Main session recovery wait done: $e');
  }

  debugPrint('[SplashDebug] Main currentUser after recovery: ${SupabaseConfig.currentUser?.id}');

  // [E2EE-C] Publish this device's public identity keys for the restored
  // session before any private ride can be saved. Best-effort: a failure is
  // logged and retried on the next auth event (see AuthNotifier listener).
  if (SupabaseConfig.currentUser != null) {
    await E2eeService(keyStore: SecureE2eeKeyStore())
        .ensureIdentityPublishedQuietly();
  }

  // [BILLING] Configure RevenueCat once, before any screen reads billing state.
  // Only a build carrying a public SDK key touches the plugin; a keyless build
  // stays in stub mode (purchase UI disabled) without ever calling the SDK.
  final rcKey = revenueCatPublicSdkKey();
  if (rcKey.isNotEmpty) {
    try {
      await rc.Purchases.configure(rc.PurchasesConfiguration(rcKey));
      final uid = SupabaseConfig.currentUser?.id;
      if (uid != null) await rc.Purchases.logIn(uid);
      debugPrint('[SplashDebug] RevenueCat configured');
    } catch (e, st) {
      crashLog.warn('RevenueCat configure failed: $e', e, st);
    }
  }

  await FlutterBackgroundService().configure(
    androidConfiguration: AndroidConfiguration(
      onStart: _onServiceStart,
      autoStart: false,
      autoStartOnBoot: false,
      isForegroundMode: true,
      foregroundServiceNotificationId: 888,
      initialNotificationTitle: 'Hakuy',
      initialNotificationContent: _notificationStringForLocale(Platform.localeName),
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
      child: HakuyApp(),
    ),
  );
}

class HakuyApp extends ConsumerWidget {
  const HakuyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router    = ref.watch(routerProvider);
    final themeData = ref.watch(activeThemeDataProvider);

    return MaterialApp.router(
      title: 'Hakuy',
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
        Locale('en'), Locale('es'), Locale('fr'), Locale('pt'), Locale('ja'),
        Locale('zh'), Locale('de'), Locale('it'), Locale('ko'), Locale('ru'),
        Locale('ar'), Locale('hi'), Locale('nl'), Locale('tr'), Locale('vi'),
        Locale('th'), Locale('pl'), Locale('sv'),
      ],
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
