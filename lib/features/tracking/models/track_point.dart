// [TRACK-001] TrackPoint — immutable GPS point with all derived metrics (latitude, longitude, altitude, speedKmh, slopePct, intensity, timestamp). Provides toJson()/fromJson() for Supabase serialization.
class TrackPoint {
  final double latitude;
  final double longitude;
  final double altitude;
  final double speedKmh;
  final double slopePct;
  final double intensity; // 0.0 → 1.0
  final DateTime timestamp;

  const TrackPoint({
    required this.latitude,
    required this.longitude,
    required this.altitude,
    required this.speedKmh,
    required this.slopePct,
    required this.intensity,
    required this.timestamp,
  });

  Map<String, dynamic> toJson() => {
    'latitude':  latitude,
    'longitude': longitude,
    'altitude':  altitude,
    'speed_kmh': speedKmh,
    'slope_pct': slopePct,
    'intensity': intensity,
    'timestamp': timestamp.toIso8601String(),
  };

  factory TrackPoint.fromJson(Map<String, dynamic> json) => TrackPoint(
    latitude:  (json['latitude']  as num).toDouble(),
    longitude: (json['longitude'] as num).toDouble(),
    altitude:  (json['altitude']  as num).toDouble(),
    speedKmh:  (json['speed_kmh'] as num).toDouble(),
    slopePct:  (json['slope_pct'] as num).toDouble(),
    intensity: (json['intensity'] as num).toDouble(),
    timestamp: DateTime.parse(json['timestamp'] as String),
  );
}
