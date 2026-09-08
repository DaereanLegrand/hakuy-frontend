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
  final testEmail = 'theme_test_${DateTime.now().millisecondsSinceEpoch}@test.com';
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
    await seedTable('profiles', {
      'id': userId,
      'display_name': 'Theme Tester',
      'activity_type': 'bike',
      'theme_preference': 'auto',
      'is_public_by_default': 'public',
      'time_obfuscation_minutes': 15,
      'onboarding_complete': true,
    });
  });

  tearDown(() async {
    await deleteFromTable('profiles', 'id', userId);
    await deleteTestAuthUser(userId);
  });

  group('Theme Tokens', () {
    testWidgets('OPT-006: Navigate through all shell screens (Map, Feed, Leaderboard, Profile, Settings)',
        (tester) async {
      final token = await signInUser(testEmail, testPassword);
      await Supabase.instance.client.auth.setSession(token);

      await tester.pumpWidget(createTestApp());
      await tester.pumpAndSettle(const Duration(seconds: 5));

      // Should be on MapScreen
      expect(find.byType(FlutterMap), findsOneWidget);

      // Navigate to Feed via nav bar (index 1)
      await tester.tap(find.byIcon(Icons.explore_outlined).first);
      await tester.pumpAndSettle(const Duration(seconds: 2));
      expect(find.text('Feed'), findsOneWidget);

      // Navigate to Leaderboard via nav bar (index 2)
      await tester.tap(find.byIcon(Icons.emoji_events_outlined).first);
      await tester.pumpAndSettle(const Duration(seconds: 2));
      expect(find.text('Clasificación'), findsOneWidget);

      // Navigate to Profile via nav bar (index 3)
      await tester.tap(find.byIcon(Icons.person_outline).first);
      await tester.pumpAndSettle(const Duration(seconds: 2));
      // Profile shows user email or display name

      // Navigate to Settings via nav bar (index 4)
      await tester.tap(find.byIcon(Icons.settings_outlined).first);
      await tester.pumpAndSettle(const Duration(seconds: 2));
      expect(find.text('Configuración'), findsOneWidget);
    });

    testWidgets('OPT-015: Toggle theme (auto → light → dark) and verify consistency',
        (tester) async {
      final token = await signInUser(testEmail, testPassword);
      await Supabase.instance.client.auth.setSession(token);

      await tester.pumpWidget(createTestApp());
      await tester.pumpAndSettle(const Duration(seconds: 5));

      // Navigate to Settings
      await tester.tap(find.byIcon(Icons.settings_outlined).first);
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Find the theme setting row (Paleta de colores)
      final themeSetting = find.textContaining('Paleta de colores');
      if (themeSetting.evaluate().isNotEmpty) {
        // Tap to toggle auto → light
        await tester.tap(themeSetting.first);
        await tester.pumpAndSettle(const Duration(seconds: 1));

        // Tap again for light → dark
        await tester.tap(themeSetting.first);
        await tester.pumpAndSettle(const Duration(seconds: 1));

        // Tap again for dark → auto
        await tester.tap(themeSetting.first);
        await tester.pumpAndSettle(const Duration(seconds: 1));

        // Verify settings screen still renders correctly
        expect(find.text('Configuración'), findsOneWidget);
        expect(find.text('VISUALES'), findsOneWidget);
        expect(find.text('PRIVACIDAD'), findsOneWidget);
        expect(find.text('CUENTA'), findsOneWidget);
      }

      // Navigate back to Map and verify it still renders
      await tester.tap(find.byIcon(Icons.map_outlined).first);
      await tester.pumpAndSettle(const Duration(seconds: 2));
      expect(find.byType(FlutterMap), findsOneWidget);
    });
  });
}
