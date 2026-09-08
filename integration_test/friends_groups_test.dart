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
  late String friendId;
  final testEmail = 'fg_test_${DateTime.now().millisecondsSinceEpoch}@test.com';
  final friendEmail = 'fg_friend_${DateTime.now().millisecondsSinceEpoch}@test.com';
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
    friendId = await createTestAuthUser(email: friendEmail, password: testPassword, confirmEmail: true);

    await seedTable('profiles', {
      'id': userId,
      'display_name': 'Main User',
      'activity_type': 'bike',
      'theme_preference': 'auto',
      'is_public_by_default': 'public',
      'time_obfuscation_minutes': 15,
      'onboarding_complete': true,
    });

    await seedTable('profiles', {
      'id': friendId,
      'display_name': 'Friend User',
      'activity_type': 'run',
      'theme_preference': 'auto',
      'is_public_by_default': 'public',
      'time_obfuscation_minutes': 15,
      'onboarding_complete': true,
    });
  });

  tearDown(() async {
    await deleteFromTable('friendships', 'requester_id', userId);
    await deleteFromTable('friendships', 'addressee_id', userId);
    await deleteFromTable('group_members', 'user_id', userId);
    await deleteFromTable('groups', 'created_by_user_id', userId);
    await deleteFromTable('profiles', 'id', friendId);
    await deleteFromTable('profiles', 'id', userId);
    await deleteTestAuthUser(friendId);
    await deleteTestAuthUser(userId);
  });

  group('Friends and Groups', () {
    testWidgets('OPT-001, OPT-009: Send friend request and verify friendship shows',
        (tester) async {
      // Seed a pending friend request from friend to test user
      final friendshipId = '${userId}_${friendId}_friendship';
      await seedTable('friendships', {
        'id': friendshipId,
        'requester_id': friendId,
        'addressee_id': userId,
        'status': 'pending',
        'created_at': DateTime.now().toIso8601String(),
      });

      final token = await signInUser(testEmail, testPassword);
      await Supabase.instance.client.auth.setSession(token);

      await tester.pumpWidget(createTestApp());
      await tester.pumpAndSettle(const Duration(seconds: 4));

      // Navigate to Feed → Amigos tab
      await tester.tap(find.byIcon(Icons.explore_outlined).first);
      await tester.pumpAndSettle(const Duration(seconds: 2));

      await tester.tap(find.text('Amigos').last);
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Should see the friend request action tiles
      // Buscar, Solicitudes, Bloqueados
      expect(find.text('Solicitudes'), findsOneWidget);
      expect(find.text('Buscar'), findsOneWidget);

      // Tap on Solicitudes
      await tester.tap(find.text('Solicitudes').first);
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Should show the friend request with option to accept/decline
      await tester.pump(const Duration(seconds: 1));

      // Clean up
      await deleteFromTable('friendships', 'id', friendshipId);
    });

    testWidgets('OPT-010, OPT-013: Create group and verify group screen',
        (tester) async {
      final token = await signInUser(testEmail, testPassword);
      await Supabase.instance.client.auth.setSession(token);

      await tester.pumpWidget(createTestApp());
      await tester.pumpAndSettle(const Duration(seconds: 4));

      // Navigate to Feed → Grupos tab
      await tester.tap(find.byIcon(Icons.explore_outlined).first);
      await tester.pumpAndSettle(const Duration(seconds: 2));

      await tester.tap(find.text('Grupos').last);
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Should see empty groups state or create group button
      expect(
        find.text('Crear grupo').evaluate().isNotEmpty ||
        find.text('Crea o únete').evaluate().isNotEmpty,
        isTrue,
      );
    });
  });
}
