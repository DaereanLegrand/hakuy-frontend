// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'planned_route.freezed.dart';
part 'planned_route.g.dart';

@freezed
class PlannedRoute with _$PlannedRoute {
  const factory PlannedRoute({
    required String id,
    required String name,
    String? description,
    @Default([]) List<RoutePoint> points,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
  }) = _PlannedRoute;

  factory PlannedRoute.fromJson(Map<String, dynamic> json) => _$PlannedRouteFromJson(json);
}

@freezed
class RoutePoint with _$RoutePoint {
  const factory RoutePoint({
    @JsonKey(name: 'lat') required double latitude,
    @JsonKey(name: 'lng') required double longitude,
    @Default('waypoint') String label,
  }) = _RoutePoint;

  factory RoutePoint.fromJson(Map<String, dynamic> json) => _$RoutePointFromJson(json);
}
