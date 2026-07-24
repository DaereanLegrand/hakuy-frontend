import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/extensions/error_mapper.dart';
import '../../../core/utils/app_logger.dart';
import '../../../shared/models/planned_route.dart';
import '../../../shared/services/supabase_config.dart';
import '../../../shared/utils/input_sanitizer.dart';
import '../../auth/providers/auth_provider.dart';
import 'package:juega/core/constants/supabase_schema.dart';

final _log = AppLogger('PlannedRoutes');

class PlannedRouteNotifier extends AsyncNotifier<List<PlannedRoute>> {
  @override
  Future<List<PlannedRoute>> build() async {
    final user = ref.watch(currentUserProvider);
    if (user == null) return [];
    return _fetchRoutes(user.id);
  }

  Future<List<PlannedRoute>> _fetchRoutes(String userId) async {
    final res = await SupabaseConfig.client
        .from(SupabaseSchema.plannedRoutes)
        .select()
        .eq(SupabaseSchema.colUserId, userId)
        .order(SupabaseSchema.colCreatedAt, ascending: false);
    final rows = res as List<dynamic>? ?? [];
    final routes = rows
        .map((r) => PlannedRoute.fromJson(r as Map<String, dynamic>))
        .toList();
    _log.info('Loaded ${routes.length} planned routes');
    return routes;
  }

  Future<bool> createRoute({
    required String name,
    String? description,
    required List<RoutePoint> points,
  }) async {
    final user = ref.read(currentUserProvider);
    if (user == null) return false;

    try {
      final safeName = InputSanitizer.sanitize(name, maxLength: 100);
      final safeDesc = InputSanitizer.sanitizeOptional(description, maxLength: 250);
      final now = DateTime.now().toUtc().toIso8601String();
      await SupabaseConfig.client.from(SupabaseSchema.plannedRoutes).insert({
        'user_id': user.id,
        'name': safeName,
        'description': safeDesc,
        'points': points.map((p) => p.toJson()).toList(),
        'created_at': now,
        'updated_at': now,
      });

      ref.invalidateSelf();
      _log.info('Created planned route: $name');
      return true;
    } catch (e, st) {
      _log.error('createRoute failed', e, st);
      state = AsyncError(e.toAppError(), st);
      return false;
    }
  }

  Future<bool> updateRoute({
    required String id,
    required String name,
    String? description,
    required List<RoutePoint> points,
  }) async {
    final user = ref.read(currentUserProvider);
    if (user == null) return false;

    try {
      final safeName = InputSanitizer.sanitize(name, maxLength: 100);
      final safeDesc = InputSanitizer.sanitizeOptional(description, maxLength: 250);
      await SupabaseConfig.client
          .from(SupabaseSchema.plannedRoutes)
          .update({
            'name': safeName,
            'description': safeDesc,
            'points': points.map((p) => p.toJson()).toList(),
            'updated_at': DateTime.now().toUtc().toIso8601String(),
          })
          .eq(SupabaseSchema.colId, id)
          .eq(SupabaseSchema.colUserId, user.id);

      ref.invalidateSelf();
      _log.info('Updated planned route: $id');
      return true;
    } catch (e, st) {
      _log.error('updateRoute failed', e, st);
      state = AsyncError(e.toAppError(), st);
      return false;
    }
  }

  Future<bool> deleteRoute(String id) async {
    final user = ref.read(currentUserProvider);
    if (user == null) return false;

    try {
      await SupabaseConfig.client
          .from(SupabaseSchema.plannedRoutes)
          .delete()
          .eq(SupabaseSchema.colId, id)
          .eq(SupabaseSchema.colUserId, user.id);

      ref.invalidateSelf();
      _log.info('Deleted planned route: $id');
      return true;
    } catch (e, st) {
      _log.error('deleteRoute failed', e, st);
      state = AsyncError(e.toAppError(), st);
      return false;
    }
  }
}

final plannedRouteProvider =
    AsyncNotifierProvider<PlannedRouteNotifier, List<PlannedRoute>>(
  PlannedRouteNotifier.new,
);
