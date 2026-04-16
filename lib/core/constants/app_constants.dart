/// Global constants for Juega!
class AppConstants {
  AppConstants._();

  // ── App Info ──────────────────────────────────────────────
  static const String appName = 'Juega!';
  static const String appTagline = 'Quema tu huella en Arequipa.';
  static const String appLocale = 'es_PE';

  // ── Tracking ──────────────────────────────────────────────
  /// GPS sampling interval in seconds
  static const int gpsIntervalSeconds = 2;

  /// Minimum speed (km/h) to consider user "moving"
  static const double minMovingSpeedKmh = 5.0;

  /// Minimum distance (meters) between GPS points to record
  static const double minDistanceFilterMeters = 5.0;

  // ── Trail ─────────────────────────────────────────────────
  /// How many days trail segments persist on the public map
  static const int trailExpiryDays = 30;

  /// Max trail buffer rendered behind user (meters)
  static const double trailRenderBufferMeters = 500.0;

  /// Pixel size range for Thanos dissolve effect
  static const double trailPixelSizeMax = 14.0;
  static const double trailPixelSizeMin = 2.0;

  /// Similarity threshold for grouping routes (Hausdorff distance in meters)
  static const double routeSimilarityThresholdMeters = 100.0;

  // ── Beast Mode ────────────────────────────────────────────
  /// Fallback beast mode speed if no monthly data yet (km/h)
  static const double defaultBeastModeSpeedKmh = 35.0;

  /// Fallback beast mode slope if no monthly data yet (%)
  static const double defaultBeastModeSlopePct = 8.0;

  // ── Pit-Stops ─────────────────────────────────────────────
  /// Radius to trigger casual pit-stop check-in (meters)
  static const double pitStopCheckInRadiusMeters = 50.0;

  // ── Prisma Economy ────────────────────────────────────────
  static const int prismaCommonShards = 10;
  static const int prismaRareShards = 50;
  static const int prismaEpicShards = 200;
  static const int prismaLegendaryShards = 1000;

  // ── Map ───────────────────────────────────────────────────
  static const double defaultMapZoom = 15.0;
  static const double trackingMapZoom = 17.0;

  /// Default center: Plaza de Armas, Arequipa, Peru
  static const double defaultLatitude = -16.3988;
  static const double defaultLongitude = -71.5369;

  // ── Privacy ───────────────────────────────────────────────
  /// Default time obfuscation window in minutes
  static const int defaultTimeObfuscationMinutes = 30;

  // ── Teams ─────────────────────────────────────────────────
  static const int maxTeamMembers = 16;
  static const int totalNations = 4;
}
