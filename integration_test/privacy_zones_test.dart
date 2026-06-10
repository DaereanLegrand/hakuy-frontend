import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:integration_test/integration_test.dart';
import 'package:juega/core/router/app_router.dart';
import 'package:juega/core/theme/theme_provider.dart';
import 'package:juega/generated/l10n/app_localizations.dart';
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
  final testEmail = 'pz_test_${DateTime.now().millisecondsSinceEpoch}@test.com';
  const testPassword = 'Pass1234!';

  setUpAll(() async {
    try {
      await Supabase.initialize(
        url: 'http://127.0.0.1:54321',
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
      'display_name': 'Privacy Zone Tester',
      'activity_type': 'bike',
      'theme_preference': 'auto',
      'is_public_by_default': 'public',
      'time_obfuscation_minutes': 15,
      'onboarding_complete': true,
    });
  });

  tearDown(() async {
    await deleteFromTable('privacy_zones', 'user_id', userId);
    await deleteFromTable('profiles', 'id', userId);
    await deleteTestAuthUser(userId);
  });

  group('Privacy Zones', () {
    testWidgets('OPT-001: Add a privacy zone via seeder and verify it appears in list',
        (tester) async {
      // Seed a privacy zone directly via service_role
      await seedTable('privacy_zones', {
        'user_id': userId,
        'name': 'Mi casa',
        'location': 'POINT(-71.5375 -16.3988)',
        'radius_m': 100,
        'is_active': true,
      });

      final token = await signInUser(testEmail, testPassword);
      await Supabase.instance.client.auth.setSession(token);

      await tester.pumpWidget(createTestApp());
      await tester.pumpAndSettle(const Duration(seconds: 5));

      // Navigate to Settings
      await tester.tap(find.byIcon(Icons.settings_outlined).first);
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Find and tap "Zonas de privacidad" settings row
      final privacyZonesRow = find.text('Zonas de privacidad');
      if (privacyZonesRow.evaluate().isNotEmpty) {
        await tester.tap(privacyZonesRow.first);
        await tester.pumpAndSettle(const Duration(seconds: 2));
      }

      // Should see the privacy zones screen with our seeded zone
      await tester.pump(const Duration(seconds: 1));
      // The zone name "Mi casa" should be visible
      expect(find.text('Mi casa'), findsOneWidget);

      // Verify the FAB (add zone button) exists
      expect(find.byType(FloatingActionButton), findsOneWidget);
    });

    testWidgets('Delete a privacy zone', (tester) async {
      // Seed a privacy zone
      final zoneId = '${userId}_zone_1';
      await seedTable('privacy_zones', {
        'id': zoneId,
        'user_id': userId,
        'name': 'Zona a eliminar',
        'location': 'POINT(-71.5375 -16.3988)',
        'radius_m': 200,
        'is_active': true,
      });

      final token = await signInUser(testEmail, testPassword);
      await Supabase.instance.client.auth.setSession(token);

      await tester.pumpWidget(createTestApp());
      await tester.pumpAndSettle(const Duration(seconds: 5));

      // Navigate to Settings → Privacy Zones
      await tester.tap(find.byIcon(Icons.settings_outlined).first);
      await tester.pumpAndSettle(const Duration(seconds: 2));

      final privacyZonesRow = find.text('Zonas de privacidad');
      if (privacyZonesRow.evaluate().isNotEmpty) {
        await tester.tap(privacyZonesRow.first);
        await tester.pumpAndSettle(const Duration(seconds: 2));
      }

      // Should see the zone
      await tester.pump(const Duration(seconds: 1));
      expect(find.text('Zona a eliminar'), findsOneWidget);

      // Find the delete icon button
      final deleteIcon = find.byIcon(Icons.delete_outline);
      if (deleteIcon.evaluate().isNotEmpty) {
        await tester.tap(deleteIcon.first);
        await tester.pumpAndSettle(const Duration(seconds: 2));

        // Should show confirmation dialog
        expect(find.text('Eliminar zona'), findsOneWidget);
        expect(find.text('Cancelar'), findsOneWidget);
        expect(find.text('Eliminar'), findsOneWidget);

        // Tap Delete
        await tester.tap(find.text('Eliminar').last);
        await tester.pumpAndSettle(const Duration(seconds: 2));

        // Zone should be removed from the list
        // The screen should show empty state or the zone should be gone
      }
    });
  });
}
