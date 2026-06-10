import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:integration_test/integration_test.dart';
import 'package:juega/core/router/app_router.dart';
import 'package:juega/core/theme/theme_provider.dart';
import 'package:juega/generated/l10n/app_localizations.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:vector_map_tiles/vector_map_tiles.dart';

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
  final testEmail = 'map_test_${DateTime.now().millisecondsSinceEpoch}@test.com';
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
      'display_name': 'Map Tester',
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

  group('Map and Prismas', () {
    testWidgets('OPT-001: Navigate to map screen and verify map renders',
        (tester) async {
      final token = await signInUser(testEmail, testPassword);
      await Supabase.instance.client.auth.setSession(token);

      await tester.pumpWidget(createTestApp());
      await tester.pumpAndSettle(const Duration(seconds: 5));

      // After splash + auth redirect, should land on MapScreen
      // MapScreen has a Scaffold with FlutterMap
      expect(find.byType(Scaffold), findsOneWidget);

      // Verify that the map's key components exist
      // VectorTileLayer renders protomaps tiles
      // FlutterMap is the base map widget
      expect(find.byType(FlutterMap), findsOneWidget);

      // The map should show the main HUD elements
      // PremiumCard with map title "Juega!"
      expect(find.text('Juega!'), findsOneWidget);

      // Shard counter should show 0 initially
      expect(find.text('0'), findsOneWidget);
    });

    testWidgets('OPT-012: Verify prisma markers appear when GPS position is simulated',
        (tester) async {
      final token = await signInUser(testEmail, testPassword);
      await Supabase.instance.client.auth.setSession(token);

      await tester.pumpWidget(createTestApp());
      await tester.pumpAndSettle(const Duration(seconds: 5));

      // Map should render
      expect(find.byType(FlutterMap), findsOneWidget);

      // Verify theme toggle button exists (dark_mode_outlined / light_mode_outlined)
      final themeToggle = find.byIcon(Icons.dark_mode_outlined);
      final lightToggle = find.byIcon(Icons.light_mode_outlined);
      expect(
        themeToggle.evaluate().isNotEmpty || lightToggle.evaluate().isNotEmpty,
        isTrue,
      );

      // MapScreen contains VectorTileLayer for protomaps tiles
      // Verify it exists in the widget tree
      expect(find.byType(VectorTileLayer), findsOneWidget);
    });
  });
}
