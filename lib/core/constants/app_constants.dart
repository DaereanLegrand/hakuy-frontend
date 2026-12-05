/// Global constants for Hakuy
/// [CONST-000] Constants file — all app-wide immutable configuration values.
class AppConstants {
  AppConstants._();

  // [CONST-001] App identity
  static const String appName = 'Hakuy';
  static const String appVersion = '1.1.1+5';
  // Tagline is now in l10n (app_localizations) — see appTagline in arb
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

  /// Legacy pixel-size range from the retired dissolve renderer (unused)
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

  // [ALLC-001] AlleyCat event guard rails (mirrored server-side in the RPCs)
  /// Maximum accepted GPS accuracy for a GPS-verified stamp (meters).
  static const double alleycatMaxAccuracyMeters = 100.0;

  /// Minimum seconds between two stamps of the same run (anti-replay).
  static const int alleycatMinCheckInGapSeconds = 10;

  /// Plausible travel speed cap between stamps (km/h).
  static const double alleycatMaxSpeedKmh = 90.0;

  /// Client fallback radius when a checkpoint row is missing radius_m.
  static const double alleycatCheckpointRadiusMeters = 50.0;

  /// [ALLC-QR-004] GPS jitter allowance added to a checkpoint radius by the
  /// client's proximity gate. Mirrors the server's
  /// `private.alleycat_gps_grace_m()` so both ends agree on "at the station".
  static const double alleycatGpsGraceMeters = 30.0;

  /// How often the AlleyCat map checks the (shared, live) position against
  /// checkpoint radii. Kept as a reference cadence; the live pass-by scanner is
  /// driven directly by the ~1 Hz shared position stream.
  static const int alleycatScanIntervalSeconds = 2;

  /// How often a rejected stamp is retried (seconds).
  static const int alleycatRetryDelaySeconds = 8;

  // [LIVE-001] App-wide live position — the single shared GPS source that the
  // home map and the AlleyCat event map both consume (one geolocator stream
  // for the whole app; mock providers like Waydroid can starve extra streams).
  /// Distance filter (m) for the shared live-position stream. 0 = paint every
  /// provider fix as it arrives (no displacement gating), like navigation apps.
  static const int livePositionDistanceFilterMeters = 0;

  /// Bounded timeout for the seed one-shot fix (seconds).
  static const int livePositionFixTimeoutSeconds = 6;

  /// Minimum rider movement (m) before the AlleyCat follow camera pans.
  static const double alleycatFollowMinMoveMeters = 2.0;

  // [ALLC-031] AlleyCat camera framing. Every camera mode frames its content
  // inside the map area that stays visible BETWEEN the HUD (top) and the
  // station panel/carousel (bottom). The top inset is the measured HUD bottom
  // + `alleycatMapPaddingTop`; the bottom inset is the measured panel top +
  // `alleycatMapPaddingBottom`. Left/right are fixed gutters. These are the
  // ADDITIONAL gutters only — HUD/panel insets are measured separately.
  static const double alleycatMapPaddingLeft = 68.0;
  static const double alleycatMapPaddingRight = 68.0;
  static const double alleycatMapPaddingTop = 32.0;
  static const double alleycatMapPaddingBottom = 32.0;

  /// Goal mode ("position + selected station") re-fits on a throttled live fix
  /// only after the rider has moved at least this far (m)...
  static const double alleycatGoalRefitMinMoveMeters = 15.0;

  /// ...or this much time has elapsed since the last re-fit (seconds).
  static const int alleycatGoalRefitMinIntervalSeconds = 2;

  /// Selection frame max zoom.
  static const double topHalfHUDMapFitMaxZoom = 18.0;

  // [CONST-006] Prisma economy — shard values are deterministically generated
  // by PrismaGenerator from the daily seed. Ranges: bronce 40-60, plata 100-120,
  // oro 180-200. These constants are retained as reference floor values only.
  static const int prismaShardsBronce = 40;
  static const int prismaShardsPlata = 100;
  static const int prismaShardsOro = 200;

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

  // [CONST-008] Map — zoom & center
  static const double defaultMapZoom = 15.0;
  static const double trackingMapZoom = 17.0;

  /// Default map center
  static const double defaultLatitude = -16.3988;
  static const double defaultLongitude = -71.5369;

  // [CONST-009] Privacy
  /// Default time obfuscation window in minutes
  static const int defaultTimeObfuscationMinutes = 30;

  // [S-TRK-007] Elevation gain smoothing
  /// Moving average window size for barometric altitude smoothing.
  /// 5 samples at 1Hz = 5-second rolling average, effectively
  /// attenuating frequencies above 0.1 Hz while preserving real climbs.
  static const int altitudeSmoothingWindow = 5;

  /// Hysteresis deadband (meters) for elevation gain accumulation.
  /// Sub-threshold altitude changes are treated as sensor noise and
  /// do not contribute to total gain. Industry standard: Strava uses ~2m.
  static const double altitudeHysteresisMeters = 2.0;

  /// Maximum climb rate (m/s) for elevation gain validation.
  /// Changes exceeding this rate are treated as sensor pressure spikes
  /// (e.g. entering a tunnel, weather front) and rejected.
  /// Realistic max: elite cyclists on steep climbs ~3 m/s, buffer at 5 m/s.
  static const double maxClimbRateMs = 5.0;

  /// Maximum radius (meters) for user-defined privacy zones.
  /// Industry standard: 1000m-2000m for fog-of-war zones.
  /// 5000m is extremely generous — beyond this the public trails
  /// feature is rendered useless and spatial query performance degrades.
  static const double maxPrivacyZoneRadiusMeters = 5000.0;

  // [S-TRK-011] iOS native position chunking
  /// Number of positions to process per microtask yield.
  /// At ~1ms per position, 15 points = ~15ms chunk = well within 16ms frame budget.
  /// Yielding between chunks via `await Future.delayed(Duration.zero)` lets the
  /// platform thread paint, preventing ~6 dropped frames per 100-point drain.
  static const int iosNativeChunkSize = 15;

  // [S-TRK-012] Trail simplification (Douglas-Peucker)
  /// Tolerance (meters) for Douglas-Peucker line simplification.
  /// Points closer than this to the line between their neighbors are discarded.
  /// 3m is the sweet spot for cycling GPS data (1Hz):
  ///   - Eliminates ~80% of points on straight roads
  ///   - Preserves all significant corners and switchbacks
  ///   - Maximum position error < 3m — invisible at map zoom ≤ 18
  /// Strava uses ~5m for their global heatmap tiles.
  static const double trailSimplifyEpsilonMeters = 3.0;

  // [CONST-010] Teams (V1.5 future)
  static const int maxTeamMembers = 16;
  static const int totalNations = 4;
}
