import 'dart:math' as math;

import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import 'package:uuid/uuid.dart';

import '../../../shared/models/prisma_item.dart';
import '../../../shared/utils/fnv1a.dart';
import '../../../shared/utils/projection.dart';

/// Deterministic client-side prisma generation.
///
/// [S-CQ-013] All per-prisma randomness derives from the seed hashed with
/// [fnv1a32] — a canonical FNV-1a 32-bit hash that is SDK- and
/// platform-independent (unlike [String.hashCode], which is not stable
/// across Dart SDK versions or platform bitness). The same seed therefore
/// always yields the same prisma positions, ids, rarities, shapes and shard
/// values on every client and every build.
class PrismaGenerator {
  PrismaGenerator._();

  static const double cellSize = 500.0;
  static const int prismasPerCell = 2;

  static const _shapes = [
    'cube', 'sphere', 'diamond', 'star', 'crown', 'pyramid', 'hexagon',
  ];

  static final _idNamespace = '6ba7b811-9dad-11d1-80b4-00c04fd430c8';

  static final _uuid = Uuid();

  static List<PrismaItem> generate({
    required String seed,
    required LatLng center,
    required double radiusM,
  }) {
    final centerM = latLngToMeters(center);

    final minCellX = (centerM.x - radiusM) ~/ cellSize;
    final maxCellX = ((centerM.x + radiusM) / cellSize).ceil();
    final minCellY = (centerM.y - radiusM) ~/ cellSize;
    final maxCellY = ((centerM.y + radiusM) / cellSize).ceil();

    final results = <PrismaItem>[];

    for (int cx = minCellX; cx < maxCellX; cx++) {
      for (int cy = minCellY; cy < maxCellY; cy++) {
        for (int i = 0; i < prismasPerCell; i++) {
          final combinedSeed = _hashCombine(fnv1a32(seed), cx, cy, i);
          final prng = math.Random(combinedSeed);

          final px = (cx * cellSize) + prng.nextDouble() * cellSize;
          final py = (cy * cellSize) + prng.nextDouble() * cellSize;
          final pos = metersToLatLng(px, py);

          final dist = Geolocator.distanceBetween(
            center.latitude, center.longitude,
            pos.latitude, pos.longitude,
          );
          if (dist > radiusM) continue;

          final r = prng.nextDouble();
          final String rarity;
          final int shardValue;
          final int respawnHours;

          if (r < 0.50) {
            rarity = 'bronce';
            shardValue = (prng.nextDouble() * 21).floor() + 40;
            respawnHours = 6;
          } else if (r < 0.85) {
            rarity = 'plata';
            shardValue = (prng.nextDouble() * 21).floor() + 100;
            respawnHours = 12;
          } else {
            rarity = 'oro';
            shardValue = (prng.nextDouble() * 21).floor() + 180;
            respawnHours = 24;
          }

          final shapeIdx = prng.nextInt(_shapes.length);

          final id = _uuid.v5(
            _idNamespace,
            'hakuy:$seed:$cx:$cy:$i',
          );

          results.add(PrismaItem(
            id: id,
            location: pos,
            rarity: rarity,
            shape: _shapes[shapeIdx],
            shardValue: shardValue,
            respawnHours: respawnHours,
          ));
        }
      }
    }

    return results;
  }

  static int _hashCombine(int seed, int a, int b, int c) {
    var h = seed;
    h ^= a * 0x9E3779B9 + (h << 6) + (h >> 2);
    h ^= b * 0x9E3779B9 + (h << 6) + (h >> 2);
    h ^= c * 0x9E3779B9 + (h << 6) + (h >> 2);
    return h & 0x7FFFFFFF;
  }
}
