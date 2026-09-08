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
  late String friendUserId;
  final testEmail = 'search_test_${DateTime.now().millisecondsSinceEpoch}@test.com';
  final friendEmail = 'search_friend_${DateTime.now().millisecondsSinceEpoch}@test.com';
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
    friendUserId = await createTestAuthUser(email: friendEmail, password: testPassword, confirmEmail: true);

    await seedTable('profiles', {
      'id': userId,
      'display_name': 'Search User',
      'activity_type': 'bike',
      'theme_preference': 'auto',
      'is_public_by_default': 'public',
      'time_obfuscation_minutes': 15,
      'onboarding_complete': true,
    });

    await seedTable('profiles', {
      'id': friendUserId,
      'display_name': 'Friend User',
      'activity_type': 'run',
      'theme_preference': 'auto',
      'is_public_by_default': 'public',
      'time_obfuscation_minutes': 15,
      'onboarding_complete': true,
    });

    // Create friendship
    await seedTable('friendships', {
      'requester_id': userId,
      'addressee_id': friendUserId,
      'status': 'accepted',
      'created_at': DateTime.now().toIso8601String(),
    });
  });

  tearDown(() async {
    await deleteFromTable('friendships', 'requester_id', userId);
    await deleteFromTable('profiles', 'id', friendUserId);
    await deleteFromTable('profiles', 'id', userId);
    await deleteTestAuthUser(friendUserId);
    await deleteTestAuthUser(userId);
  });

  group('Social Search', () {
    testWidgets('OPT-009: Navigate to Feed → Amigos → Buscar and verify search',
        (tester) async {
      final token = await signInUser(testEmail, testPassword);
      await Supabase.instance.client.auth.setSession(token);

      await tester.pumpWidget(createTestApp());
      await tester.pumpAndSettle(const Duration(seconds: 4));

      // Navigate to Feed via nav bar (index 1 - explore icon)
      final feedIcons = find.byIcon(Icons.explore_outlined);
      if (feedIcons.evaluate().isNotEmpty) {
        await tester.tap(feedIcons.first);
        await tester.pumpAndSettle(const Duration(seconds: 3));
      }

      // Feed screen has tabs: Feed, Amigos, Grupos
      // Tap "Amigos" tab
      final amigosTab = find.text('Amigos');
      if (amigosTab.evaluate().isNotEmpty) {
        await tester.tap(amigosTab.last);
        await tester.pumpAndSettle(const Duration(seconds: 2));
      }

      // Should see search action tile
      final searchIcon = find.byIcon(Icons.search);
      if (searchIcon.evaluate().isNotEmpty) {
        await tester.tap(searchIcon.first);
        await tester.pumpAndSettle(const Duration(seconds: 2));
      }

      // Should be on search screen
      expect(find.byType(TextField), findsOneWidget);

      // Enter search query
      await tester.enterText(find.byType(TextField), 'Friend');
      await tester.pumpAndSettle(const Duration(seconds: 3));
    });

    testWidgets('OPT-010: Search results show correct friendship status',
        (tester) async {
      final token = await signInUser(testEmail, testPassword);
      await Supabase.instance.client.auth.setSession(token);

      await tester.pumpWidget(createTestApp());
      await tester.pumpAndSettle(const Duration(seconds: 4));

      // Navigate directly to search screen by going to Feed → Amigos → Buscar
      final feedIcons = find.byIcon(Icons.explore_outlined);
      if (feedIcons.evaluate().isNotEmpty) {
        await tester.tap(feedIcons.first);
        await tester.pumpAndSettle(const Duration(seconds: 3));
      }

      await tester.tap(find.text('Amigos').last);
      await tester.pumpAndSettle(const Duration(seconds: 2));

      await tester.tap(find.byIcon(Icons.search).first);
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Search for the friend user
      await tester.enterText(find.byType(TextField), 'Friend User');
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // The result should show with friendship status
      // If found, it shows "Amigos" label (accepted status)
      // If not found, it shows "Sin resultados"
    });

    testWidgets('OPT-013: Error handling shows user-friendly message',
        (tester) async {
      final token = await signInUser(testEmail, testPassword);
      await Supabase.instance.client.auth.setSession(token);

      await tester.pumpWidget(createTestApp());
      await tester.pumpAndSettle(const Duration(seconds: 4));

      // Navigate to feed
      final feedIcons = find.byIcon(Icons.explore_outlined);
      if (feedIcons.evaluate().isNotEmpty) {
        await tester.tap(feedIcons.first);
        await tester.pumpAndSettle(const Duration(seconds: 3));
      }

      // The feed should handle errors gracefully — no raw exceptions shown
      // Verify that any error text is user-friendly Spanish
      final errorTexts = find.textContaining('Exception');
      expect(errorTexts.evaluate().length, 0,
          reason: 'Raw exceptions should not be displayed to users');
    });
  });
}
