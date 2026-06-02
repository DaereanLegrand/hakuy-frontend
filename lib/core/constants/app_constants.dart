/// Global constants for Juega!
/// [CONST-000] Constants file — all app-wide immutable configuration values.
class AppConstants {
  AppConstants._();

  // [CONST-001] App identity
  static const String appName = 'Juega!';
  static const String appTagline = 'Quema tu huella en Arequipa.';
  static const String appLocale = 'es_PE';

  // [CONST-002] Tracking — GPS & motion thresholds
  /// GPS sampling interval in seconds
  static const int gpsIntervalSeconds = 2;

  /// Minimum speed (km/h) to consider user "moving"
  static const double minMovingSpeedKmh = 5.0;

  /// Minimum distance (meters) between GPS points for tracking engine
  static const int minDistanceFilterMeters = 5;

  /// Minimum distance (meters) between GPS points for map screen (proximity checks)
  static const int mapGpsDistanceFilterMeters = 10;

  // [CONST-003] Trail — rendering & expiry
  /// How many days trail segments persist on the public map
  static const int trailExpiryDays = 30;

  /// Max trail buffer rendered behind user (meters)
  static const double trailRenderBufferMeters = 500.0;

  /// Pixel size range for Thanos dissolve effect
  static const double trailPixelSizeMax = 14.0;
  static const double trailPixelSizeMin = 2.0;

  /// Similarity threshold for grouping routes (Hausdorff distance in meters)
  static const double routeSimilarityThresholdMeters = 100.0;

  // [CONST-004] Beast Mode — fallback thresholds
  /// Fallback beast mode speed if no monthly data yet (km/h)
  static const double defaultBeastModeSpeedKmh = 35.0;

  /// Fallback beast mode slope if no monthly data yet (%)
  static const double defaultBeastModeSlopePct = 8.0;

  // [CONST-005] Pit-Stops
  /// Radius to trigger casual pit-stop check-in (meters)
  static const double pitStopCheckInRadiusMeters = 50.0;

  // [CONST-006] Prisma economy — shard values are now deterministically generated
  // by PrismaGenerator from the daily seed. Ranges: bronce 40-60, plata 20-59,
  // oro 180-220. These constants are retained as reference defaults only.
  static const int prismaShardsBronce = 10;
  static const int prismaShardsPlata = 50;
  static const int prismaShardsOro = 200;
  static const int prismaShardsLegendary = 1000;

  // [CONST-006B] Prisma client-side generation (RADIUS-driven)
  /// View radius (meters) within which prismas are rendered on the map.
  static const double prismaViewRadius = 1000.0;
  /// Regenerate prismas when user moves beyond RADIUS/2.
  static const double prismaRefreshThreshold = prismaViewRadius / 2;
  /// World grid cell size (meters) for deterministic prisma cell addressing.
  static const double prismaCellSize = 500.0;

  // [CONST-006C] Prisma collection — proximity threshold
  /// Maximum distance (meters) between user and prisma to trigger collection.
  static const double prismaCollectRadiusMeters = 50.0;

  // [CONST-007] Prisma Economy — cooldown durations by rarity (hours)
  static const int prismaCooldownBronceHours = 6;
  static const int prismaCooldownPlataHours = 12;
  static const int prismaCooldownOroHours = 24;

  // [CONST-008] Map — zoom & center
  static const double defaultMapZoom = 15.0;
  static const double trackingMapZoom = 17.0;

  /// Default center: Plaza de Armas, Arequipa, Peru
  static const double defaultLatitude = -16.3988;
  static const double defaultLongitude = -71.5369;

  // [CONST-009] Privacy
  /// Default time obfuscation window in minutes
  static const int defaultTimeObfuscationMinutes = 30;

  // [CONST-010] Teams (V1.5 future)
  static const int maxTeamMembers = 16;
  static const int totalNations = 4;
}
