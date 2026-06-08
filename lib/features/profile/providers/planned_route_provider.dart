import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/extensions/error_mapper.dart';
import '../../../core/utils/app_logger.dart';
import '../../../shared/models/planned_route.dart';
import '../../../shared/services/supabase_config.dart';
import '../../auth/providers/auth_provider.dart';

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
        .from('planned_routes')
        .select()
        .eq('user_id', userId)
        .order('created_at', ascending: false);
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
      final now = DateTime.now().toUtc().toIso8601String();
      await SupabaseConfig.client.from('planned_routes').insert({
        'user_id': user.id,
        'name': name,
        'description': description,
        'points': points.map((p) => p.toJson()).toList(),
        'created_at': now,
        'updated_at': now,
      });

      ref.invalidateSelf();
      _log.info('Created planned route: $name');
      return true;
    } catch (e) {
      _log.error('createRoute error: $e');
      state = AsyncError(e.toAppError(), StackTrace.current);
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
      await SupabaseConfig.client
          .from('planned_routes')
          .update({
            'name': name,
            'description': description,
            'points': points.map((p) => p.toJson()).toList(),
            'updated_at': DateTime.now().toUtc().toIso8601String(),
          })
          .eq('id', id)
          .eq('user_id', user.id);

      ref.invalidateSelf();
      _log.info('Updated planned route: $id');
      return true;
    } catch (e) {
      _log.error('updateRoute error: $e');
      state = AsyncError(e.toAppError(), StackTrace.current);
      return false;
    }
  }

  Future<bool> deleteRoute(String id) async {
    final user = ref.read(currentUserProvider);
    if (user == null) return false;

    try {
      await SupabaseConfig.client
          .from('planned_routes')
          .delete()
          .eq('id', id)
          .eq('user_id', user.id);

      ref.invalidateSelf();
      _log.info('Deleted planned route: $id');
      return true;
    } catch (e) {
      _log.error('deleteRoute error: $e');
      state = AsyncError(e.toAppError(), StackTrace.current);
      return false;
    }
  }
}

final plannedRouteProvider =
    AsyncNotifierProvider<PlannedRouteNotifier, List<PlannedRoute>>(
  PlannedRouteNotifier.new,
);
