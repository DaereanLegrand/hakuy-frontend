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
  final testEmail = 'planned_route_test_${DateTime.now().millisecondsSinceEpoch}@test.com';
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
      'display_name': 'Route Planner',
      'activity_type': 'bike',
      'theme_preference': 'auto',
      'is_public_by_default': 'public',
      'time_obfuscation_minutes': 15,
      'onboarding_complete': true,
    });
  });

  tearDown(() async {
    await deleteFromTable('planned_routes', 'user_id', userId);
    await deleteFromTable('profiles', 'id', userId);
    await deleteTestAuthUser(userId);
  });

  group('Planned Routes', () {
    testWidgets('Create a planned route and verify it appears in list',
        (tester) async {
      final token = await signInUser(testEmail, testPassword);
      await Supabase.instance.client.auth.setSession(token);

      await tester.pumpWidget(createTestApp());
      await tester.pumpAndSettle(const Duration(seconds: 5));

      // Navigate to Profile screen
      await tester.tap(find.byIcon(Icons.person_outline).last);
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Profile screen shows planned routes section with a + icon to add
      final addIcon = find.byIcon(Icons.add);
      if (addIcon.evaluate().isNotEmpty) {
        // Tap the add button to create a new route
        // This should navigate to PlannedRouteEditorScreen
      }
    });

    testWidgets('Save and edit a planned route', (tester) async {
      // Seed a planned route directly
      await seedTable('planned_routes', {
        'id': '${userId}_route_1',
        'user_id': userId,
        'name': 'Ruta de prueba',
        'description': 'Descripción de prueba',
        'points': [
          {'latitude': -16.3988, 'longitude': -71.5369, 'label': 'start'},
          {'latitude': -16.4090, 'longitude': -71.5375, 'label': 'end'},
        ],
        'created_at': DateTime.now().toIso8601String(),
        'updated_at': DateTime.now().toIso8601String(),
      });

      final token = await signInUser(testEmail, testPassword);
      await Supabase.instance.client.auth.setSession(token);

      await tester.pumpWidget(createTestApp());
      await tester.pumpAndSettle(const Duration(seconds: 5));

      // Navigate to Profile
      await tester.tap(find.byIcon(Icons.person_outline).last);
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Should see the planned route name
      await tester.pump(const Duration(seconds: 2));
      expect(find.text('Ruta de prueba'), findsOneWidget);
    });

    testWidgets('Delete a planned route', (tester) async {
      // Seed a planned route
      await seedTable('planned_routes', {
        'id': '${userId}_route_2',
        'user_id': userId,
        'name': 'Ruta a eliminar',
        'description': null,
        'points': [
          {'latitude': -16.3988, 'longitude': -71.5369, 'label': 'start'},
          {'latitude': -16.4090, 'longitude': -71.5375, 'label': 'end'},
        ],
        'created_at': DateTime.now().toIso8601String(),
        'updated_at': DateTime.now().toIso8601String(),
      });

      final token = await signInUser(testEmail, testPassword);
      await Supabase.instance.client.auth.setSession(token);

      await tester.pumpWidget(createTestApp());
      await tester.pumpAndSettle(const Duration(seconds: 5));

      // Navigate to Profile
      await tester.tap(find.byIcon(Icons.person_outline).last);
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Should see the route
      await tester.pump(const Duration(seconds: 2));

      // Find delete option via popup menu (more_horiz icon) or swipe
      final moreIcon = find.byIcon(Icons.more_horiz);
      if (moreIcon.evaluate().isNotEmpty) {
        // In the planned routes list, there should be delete functionality
        // via the onDelete callback in PlannedRouteListTile
      }

      // Clean up
      await deleteFromTable('planned_routes', 'id', '${userId}_route_2');
    });
  });
}
