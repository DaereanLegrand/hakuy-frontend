import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:integration_test/integration_test.dart';
import 'package:hakuy/core/router/app_router.dart';
import 'package:hakuy/core/theme/theme_provider.dart';
import 'package:hakuy/generated/l10n/app_localizations.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'test_helpers.dart';

Widget createTestApp() {
  return ProviderScope(
    child: _TestApp(),
  );
}

class _TestApp extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    final themeData = ref.watch(activeThemeDataProvider);
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      theme: themeData,
      routerConfig: router,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('es')],
      locale: const Locale('es'),
    );
  }
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  late String userId;
  final testEmail = 'privacy_ob_test_${DateTime.now().millisecondsSinceEpoch}@test.com';
  const testPassword = 'Pass1234!';

  setUpAll(() async {
    try {
      await Supabase.initialize(
        url: 'http://127.0.0.1:53886',
        publishableKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZS1kZW1vIiwicm9sZSI6ImFub24iLCJleHAiOjE5ODM4MTI5OTZ9.CRXP1A7WOeoJeXxjNni43kdEDwNnnxkLXYs5N6C8E50',
        authOptions: const FlutterAuthClientOptions(
          authFlowType: AuthFlowType.pkce,
          autoRefreshToken: true,
        ),
      );
    } catch (_) {}
  });

  setUp(() async {
    userId = await createTestAuthUser(email: testEmail, password: testPassword, confirmEmail: true);
  });

  tearDown(() async {
    await deleteFromTable('profiles', 'id', userId);
    await deleteTestAuthUser(userId);
  });

  group('Privacy Onboarding', () {
    testWidgets('OPT-004: Complete onboarding with different privacy choices',
        (tester) async {
      final token = await signInUser(testEmail, testPassword);
      await Supabase.instance.client.auth.setSession(token);

      await tester.pumpWidget(createTestApp());
      await tester.pumpAndSettle(const Duration(seconds: 4));

      // After splash + auth, user has no profile → redirects to onboarding
      // First step: activity type (Ciclista / Corredor / Ambos)
      await tester.pump(const Duration(seconds: 2));
      expect(find.text('¿Cuál es tu actividad principal?'), findsOneWidget);

      // Select "Ciclista" (first option)
      await tester.tap(find.text('Ciclista').last);
      await tester.pump(const Duration(milliseconds: 500));

      // Tap "Siguiente"
      await tester.tap(find.text('Siguiente'));
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Second step: theme preference (Auto / Claro / Oscuro)
      expect(find.text('Elige tu estilo'), findsOneWidget);

      // Select "Claro"
      await tester.tap(find.text('Claro').last);
      await tester.pump(const Duration(milliseconds: 500));

      // Tap "Siguiente"
      await tester.tap(find.text('Siguiente'));
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Third step: privacy (Siempre privado / Preguntar cada vez / Público por defecto)
      expect(find.text('Elige tu privacidad'), findsOneWidget);

      // Select "Público por defecto"
      await tester.tap(find.text('Público por defecto').last);
      await tester.pump(const Duration(milliseconds: 500));

      // Tap "Siguiente"
      await tester.tap(find.text('Siguiente'));
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Fourth step: time obfuscation
      // Select "30 minutos"
      await tester.tap(find.text('30 minutos').last);
      await tester.pump(const Duration(milliseconds: 500));

      // Tap "Comenzar a jugar"
      await tester.tap(find.text('Comenzar a jugar'));
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // After completing onboarding, should reach MapScreen
      expect(find.byType(FlutterMap), findsOneWidget);

      // Critical regression check: onboarding_complete must be persisted in the DB.
      final profile = await Supabase.instance.client
          .from('profiles')
          .select('onboarding_complete')
          .eq('id', userId)
          .single();
      expect(profile['onboarding_complete'], isTrue,
          reason: 'onboarding_complete must be true after finishing onboarding');
    });

    testWidgets('is_public_by_default stores distinct TEXT values not booleans',
        (tester) async {
      // Complete onboarding with "Siempre privado" choice
      final token = await signInUser(testEmail, testPassword);
      await Supabase.instance.client.auth.setSession(token);

      await tester.pumpWidget(createTestApp());
      await tester.pumpAndSettle(const Duration(seconds: 4));

      await tester.pump(const Duration(seconds: 2));
      expect(find.text('¿Cuál es tu actividad principal?'), findsOneWidget);

      // Step 1: Ciclista
      await tester.tap(find.text('Ciclista').last);
      await tester.pump(const Duration(milliseconds: 500));
      await tester.tap(find.text('Siguiente'));
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Step 2: Claro
      await tester.tap(find.text('Claro').last);
      await tester.pump(const Duration(milliseconds: 500));
      await tester.tap(find.text('Siguiente'));
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Step 3: Siempre privado (first option)
      await tester.tap(find.text('Siempre privado').last);
      await tester.pump(const Duration(milliseconds: 500));
      await tester.tap(find.text('Siguiente'));
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Step 4: 15 minutos
      await tester.tap(find.text('15 minutos').last);
      await tester.pump(const Duration(milliseconds: 500));
      await tester.tap(find.text('Comenzar a jugar'));
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Verify the profile was saved and is_public_by_default is a TEXT value ('always_private')
      final profile = await Supabase.instance.client
          .from('profiles')
          .select('is_public_by_default')
          .eq('id', userId)
          .single();

      final value = profile['is_public_by_default'];
      expect(value, isA<String>(), reason: 'is_public_by_default must be TEXT, not boolean');
      expect(value, 'always_private');
    });
  });
}
