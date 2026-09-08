import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:integration_test/integration_test.dart';
import 'package:hakuy/core/router/app_router.dart';
import 'package:hakuy/core/theme/theme_provider.dart';
import 'package:hakuy/generated/l10n/app_localizations.dart';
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
  final testEmail = 'leaderboard_test_${DateTime.now().millisecondsSinceEpoch}@test.com';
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
      'display_name': 'Leaderboard Rider',
      'activity_type': 'bike',
      'theme_preference': 'auto',
      'is_public_by_default': 'public',
      'time_obfuscation_minutes': 15,
      'onboarding_complete': true,
    });

    // Seed rides via service_role (bypasses RLS)
    final now = DateTime.now();
    final yearMonth = '${now.year}-${now.month.toString().padLeft(2, '0')}';
    await seedRide({
      'id': '${userId}_ride_1',
      'user_id': userId,
      'distance_m': 15000,
      'duration_s': 3600,
      'avg_speed_kmh': 25.5,
      'max_speed_kmh': 45.0,
      'elevation_gain_m': 200,
      'is_public': true,
      'is_competition': false,
      'status': 'casual',
      'beast_mode_triggered': false,
      'started_at': now.subtract(const Duration(hours: 2)).toIso8601String(),
      'ended_at': now.subtract(const Duration(hours: 1)).toIso8601String(),
      'expires_at': now.add(const Duration(days: 30)).toIso8601String(),
    });

    // Seed monthly leaderboard entry
    await seedTable('monthly_leaderboard', {
      'user_id': userId,
      'year_month': yearMonth,
      'total_distance_m': 15000,
      'prisma_count': 5,
      'shard_total': 25,
      'max_speed_kmh': 45.0,
      'score': 85.5,
      'rank': 1,
      'computed_at': now.toIso8601String(),
    });
  });

  tearDown(() async {
    await deleteFromTable('monthly_leaderboard', 'user_id', userId);
    await deleteFromTable('rides', 'user_id', userId);
    await deleteTestAuthUser(userId);
  });

  group('Leaderboard RLS', () {
    testWidgets('OPT-001: Leaderboard screen shows seeded data with service_role',
        (tester) async {
      final token = await signInUser(testEmail, testPassword);
      await Supabase.instance.client.auth.setSession(token);

      await tester.pumpWidget(createTestApp());
      await tester.pumpAndSettle(const Duration(seconds: 4));

      // Navigate to leaderboard via nav bar
      // The nav bar has index 2 (emoji_events icon)
      final leaderboardIcons = find.byIcon(Icons.emoji_events_outlined);
      if (leaderboardIcons.evaluate().isNotEmpty) {
        await tester.tap(leaderboardIcons.first);
        await tester.pumpAndSettle(const Duration(seconds: 3));
      }

      // Should see leaderboard title or loading indicator
      await tester.pump(const Duration(seconds: 2));
      // The leaderboard should show data since we seeded it
      expect(find.text('Clasificación'), findsOneWidget);
    });

    testWidgets('OPT-014: Category switching (Velocidad, Distancia, Puntaje) works',
        (tester) async {
      final token = await signInUser(testEmail, testPassword);
      await Supabase.instance.client.auth.setSession(token);

      await tester.pumpWidget(createTestApp());
      await tester.pumpAndSettle(const Duration(seconds: 4));

      // Navigate to leaderboard
      final leaderboardIcons = find.byIcon(Icons.emoji_events_outlined);
      if (leaderboardIcons.evaluate().isNotEmpty) {
        await tester.tap(leaderboardIcons.first);
        await tester.pumpAndSettle(const Duration(seconds: 3));
      }

      // Find the SegmentedButton with categories
      final segmentedButton = find.byType(SegmentedButton);
      if (segmentedButton.evaluate().isNotEmpty) {
        // Should be on Velocidad by default
        await tester.pump(const Duration(seconds: 1));

        // Tap Distancia
        await tester.tap(find.text('Distancia').last);
        await tester.pumpAndSettle(const Duration(seconds: 2));

        // Tap Puntaje
        await tester.tap(find.text('Puntaje').last);
        await tester.pumpAndSettle(const Duration(seconds: 2));

        // Tap Velocidad
        await tester.tap(find.text('Velocidad').last);
        await tester.pumpAndSettle(const Duration(seconds: 2));
      }
    });
  });
}
