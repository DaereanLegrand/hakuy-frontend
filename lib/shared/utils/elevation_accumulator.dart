import '../../core/constants/app_constants.dart';

class ElevationAccumulator {
  ElevationAccumulator();

  double totalGain = 0;
  bool seeded = false;
  double lastRef = 0;
  DateTime? lastUpdateTime;

  void reset() {
    totalGain = 0;
    seeded = false;
    lastRef = 0;
    lastUpdateTime = null;
  }

  double process(double altitude, {DateTime? now}) {
    if (altitude == 0) return 0;
    final timestamp = now ?? DateTime.now();

    if (!seeded) {
      lastRef = altitude;
      lastUpdateTime = timestamp;
      seeded = true;
      return 0;
    }

    final dh = altitude - lastRef;
    if (dh > AppConstants.altitudeHysteresisMeters) {
      final dt = lastUpdateTime != null
          ? timestamp.difference(lastUpdateTime!).inMilliseconds / 1000.0
          : 1.0;
      if (dt > 0 && (dh / dt) <= AppConstants.maxClimbRateMs) {
        totalGain += dh;
        lastRef = altitude;
        lastUpdateTime = timestamp;
        return dh;
      } else if (dt > 0) {
        lastRef = altitude;
        lastUpdateTime = timestamp;
        return 0;
      }
    } else if (dh < -AppConstants.altitudeHysteresisMeters) {
      lastRef = altitude;
      lastUpdateTime = timestamp;
      return 0;
    }

    return 0;
  }

  double computeFromPoints(List<double> altitudes) {
    reset();
    double gain = 0;
    for (final alt in altitudes) {
      gain += process(alt);
    }
    return gain;
  }
}
