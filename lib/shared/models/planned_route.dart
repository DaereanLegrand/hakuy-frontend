// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:geolocator/geolocator.dart';

part 'planned_route.freezed.dart';
part 'planned_route.g.dart';

@freezed
abstract class PlannedRoute with _$PlannedRoute {
  const factory PlannedRoute({
    required String id,
    required String name,
    String? description,
    @Default([]) List<RoutePoint> points,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
  }) = _PlannedRoute;

  factory PlannedRoute.fromJson(Map<String, dynamic> json) => _$PlannedRouteFromJson(json);

  static double calculateTotalDistanceKm(List<RoutePoint> points) {
    if (points.length < 2) return 0;
    double totalM = 0;
    for (int i = 0; i < points.length - 1; i++) {
      totalM += Geolocator.distanceBetween(
        points[i].latitude,
        points[i].longitude,
        points[i + 1].latitude,
        points[i + 1].longitude,
      );
    }
    return totalM / 1000;
  }
}

@freezed
abstract class RoutePoint with _$RoutePoint {
  const factory RoutePoint({
    @JsonKey(name: 'lat') required double latitude,
    @JsonKey(name: 'lng') required double longitude,
    @Default('waypoint') String label,
  }) = _RoutePoint;

  factory RoutePoint.fromJson(Map<String, dynamic> json) => _$RoutePointFromJson(json);
}
