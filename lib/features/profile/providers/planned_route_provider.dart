import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/utils/app_logger.dart';
import '../../../shared/services/supabase_config.dart';
import '../../auth/providers/auth_provider.dart';

final _log = AppLogger('PlannedRoutes');

class RoutePoint {
  final double latitude;
  final double longitude;
  final String label;

  const RoutePoint({
    required this.latitude,
    required this.longitude,
    required this.label,
  });

  Map<String, dynamic> toJson() => {
        'lat': latitude,
        'lng': longitude,
        'label': label,
      };

  factory RoutePoint.fromJson(Map<String, dynamic> json) => RoutePoint(
        latitude: (json['lat'] as num).toDouble(),
        longitude: (json['lng'] as num).toDouble(),
        label: json['label'] as String? ?? 'waypoint',
      );
}

class PlannedRoute {
  final String id;
  final String name;
  final String? description;
  final List<RoutePoint> points;
  final DateTime createdAt;
  final DateTime updatedAt;

  const PlannedRoute({
    required this.id,
    required this.name,
    this.description,
    required this.points,
    required this.createdAt,
    required this.updatedAt,
  });

  factory PlannedRoute.fromJson(Map<String, dynamic> json) {
    final pointsRaw = json['points'] as List<dynamic>? ?? [];
    return PlannedRoute(
      id: json['id'] as String,
      name: json['name'] as String? ?? '',
      description: json['description'] as String?,
      points: pointsRaw
          .map((p) => RoutePoint.fromJson(p as Map<String, dynamic>))
          .toList(),
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  int get pointCount => points.length;
}

class PlannedRouteState {
  final List<PlannedRoute> routes;
  final bool loading;
  final String? error;

  const PlannedRouteState({
    this.routes = const [],
    this.loading = false,
    this.error,
  });

  PlannedRouteState copyWith({
    List<PlannedRoute>? routes,
    bool? loading,
    String? error,
  }) =>
      PlannedRouteState(
        routes: routes ?? this.routes,
        loading: loading ?? this.loading,
        error: error,
      );
}

class PlannedRouteNotifier extends StateNotifier<PlannedRouteState> {
  PlannedRouteNotifier(this._ref) : super(const PlannedRouteState());

  final Ref _ref;

  Future<void> fetchRoutes() async {
    final user = _ref.read(currentUserProvider);
    if (user == null) return;

    state = state.copyWith(loading: true, error: null);
    try {
      final res = await SupabaseConfig.client
          .from('planned_routes')
          .select()
          .eq('user_id', user.id)
          .order('created_at', ascending: false);

      final rows = res as List<dynamic>? ?? [];
      final routes = rows
          .map((r) => PlannedRoute.fromJson(r as Map<String, dynamic>))
          .toList();

      state = state.copyWith(routes: routes, loading: false);
      _log.info('Loaded ${routes.length} planned routes');
    } catch (e) {
      _log.error('fetchRoutes error: $e');
      state = state.copyWith(loading: false, error: e.toString());
    }
  }

  Future<bool> createRoute({
    required String name,
    String? description,
    required List<RoutePoint> points,
  }) async {
    final user = _ref.read(currentUserProvider);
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

      await fetchRoutes();
      _log.info('Created planned route: $name');
      return true;
    } catch (e) {
      _log.error('createRoute error: $e');
      state = state.copyWith(error: e.toString());
      return false;
    }
  }

  Future<bool> updateRoute({
    required String id,
    required String name,
    String? description,
    required List<RoutePoint> points,
  }) async {
    final user = _ref.read(currentUserProvider);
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

      state = state.copyWith(
        routes: state.routes.map((r) {
          if (r.id != id) return r;
          return PlannedRoute(
            id: r.id,
            name: name,
            description: description,
            points: points,
            createdAt: r.createdAt,
            updatedAt: DateTime.now().toUtc(),
          );
        }).toList(),
      );
      _log.info('Updated planned route: $id');
      return true;
    } catch (e) {
      _log.error('updateRoute error: $e');
      state = state.copyWith(error: e.toString());
      return false;
    }
  }

  Future<bool> deleteRoute(String id) async {
    final user = _ref.read(currentUserProvider);
    if (user == null) return false;

    try {
      await SupabaseConfig.client
          .from('planned_routes')
          .delete()
          .eq('id', id)
          .eq('user_id', user.id);

      state = state.copyWith(
        routes: state.routes.where((r) => r.id != id).toList(),
      );
      _log.info('Deleted planned route: $id');
      return true;
    } catch (e) {
      _log.error('deleteRoute error: $e');
      state = state.copyWith(error: e.toString());
      return false;
    }
  }
}

final plannedRouteProvider =
    StateNotifierProvider<PlannedRouteNotifier, PlannedRouteState>(
  (ref) => PlannedRouteNotifier(ref),
);
