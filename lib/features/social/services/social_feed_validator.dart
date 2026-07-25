import '../../../core/errors/app_error.dart';

/// [S-SOC-003] Pre-insert validation for social feed events.
///
/// Validates that the payload JSONB structure matches the expected schema
/// for each feed type. This is Layer 2 of the defense-in-depth strategy
/// (Layer 1 is the DB CHECK constraint, Layer 3 is the JsonbPayloadConverter).
class SocialFeedValidator {
  SocialFeedValidator._();

  /// Validates [payload] structure matches the expected schema for [type].
  /// Throws [ValidationError] with a descriptive message if invalid.
  static void validatePayload(String type, Map<String, dynamic> payload) {
    switch (type) {
      case 'ride_complete':
        if (!payload.containsKey('ride_id') || payload['ride_id'] is! String) {
          throw ValidationError('payload.ride_id', 'Must be a non-empty string for ride_complete events');
        }
        if (!payload.containsKey('distance_m') || (payload['distance_m'] is! num)) {
          throw ValidationError('payload.distance_m', 'Must be a number for ride_complete events');
        }
        if (!payload.containsKey('duration_s') || (payload['duration_s'] is! num)) {
          throw ValidationError('payload.duration_s', 'Must be a number for ride_complete events');
        }
      case 'prisma_earned':
        if (!payload.containsKey('rarity') || payload['rarity'] is! String) {
          throw ValidationError('payload.rarity', 'Must be a string for prisma_earned events');
        }
    }
  }
}
