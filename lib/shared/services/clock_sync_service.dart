import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/supabase_schema.dart';
import '../../core/utils/app_logger.dart';
import 'supabase_config.dart';

final _log = AppLogger('ClockSync');

// [ALLC-SEC-005] Server-anchored clock state.
//
// `offset` is `server_now - device_now` (round-trip corrected). A device whose
// wall clock is wrong still shows the correct elapsed rally time because the
// timer is computed in server time. `tampered` latches when the measured offset
// jumps beyond [ClockSyncService.tamperTolerance] — i.e. the device clock was
// edited rather than merely desynced (which would keep a stable offset).
class ClockSyncState {
  final Duration offset;
  final Duration roundTrip;
  final int sampleCount;
  final bool synced;
  final bool tampered;
  final DateTime? sampledAt;

  const ClockSyncState({
    this.offset = Duration.zero,
    this.roundTrip = Duration.zero,
    this.sampleCount = 0,
    this.synced = false,
    this.tampered = false,
    this.sampledAt,
  });

  /// Wall-clock now mapped onto the server timeline. Use this for any timing
  /// that must agree with server-authored timestamps (e.g. the run timer).
  DateTime serverNow() => DateTime.now().toUtc().add(offset);

  ClockSyncState copyWith({
    Duration? offset,
    Duration? roundTrip,
    int? sampleCount,
    bool? synced,
    bool? tampered,
    DateTime? sampledAt,
  }) =>
      ClockSyncState(
        offset: offset ?? this.offset,
        roundTrip: roundTrip ?? this.roundTrip,
        sampleCount: sampleCount ?? this.sampleCount,
        synced: synced ?? this.synced,
        tampered: tampered ?? this.tampered,
        sampledAt: sampledAt ?? this.sampledAt,
      );
}

// [ALLC-SEC-005] Pure clock-offset math (kept static so it is unit-testable
// without a Supabase client).
class ClockSyncService {
  ClockSyncService._();

  /// A change of more than this between two offset samples cannot be explained
  /// by network jitter or clock drift, so the device clock was edited.
  static const Duration tamperTolerance = Duration(seconds: 60);

  /// Offset = server_now - device_now, using the round-trip midpoint to cancel
  /// the one-way network delay (NTP-style).
  static Duration estimateOffset({
    required DateTime deviceSentAt,
    required DateTime deviceReceivedAt,
    required DateTime serverNow,
  }) {
    final rtt = deviceReceivedAt.difference(deviceSentAt);
    final midpoint = deviceSentAt.add(rtt ~/ 2);
    return serverNow.difference(midpoint);
  }

  /// True when the move from [previous] to [next] offset means the device
  /// clock changed (not merely desynced, which is a stable offset).
  static bool isTampered(Duration previous, Duration next) =>
      (next - previous).abs() > tamperTolerance;
}

class _ClockSample {
  final Duration offset;
  final Duration rtt;
  const _ClockSample(this.offset, this.rtt);
}

// [ALLC-SEC-005] Calibrates the device↔server offset from `server_time` plus
// any RPC response that carries `server_now` (start/check-in/finish). Keeps a
// small sample window and reports the offset of the lowest-lag sample, which is
// the most accurate estimate.
class ClockSyncNotifier extends Notifier<ClockSyncState> {
  static const int _maxSamples = 8;

  final List<_ClockSample> _samples = [];
  bool _inFlight = false;

  @override
  ClockSyncState build() => const ClockSyncState();

  /// Explicit NTP-style round trip against [`server_time`].
  Future<void> syncNow() async {
    if (_inFlight) return;
    _inFlight = true;
    final sentAt = DateTime.now().toUtc();
    try {
      final res = await SupabaseConfig.client.rpc(SupabaseSchema.serverTime);
      final receivedAt = DateTime.now().toUtc();
      final serverNow =
          res is Map ? _parseServerNow(res.cast<String, dynamic>()) : null;
      if (serverNow != null) {
        _record(serverNow: serverNow, sentAt: sentAt, receivedAt: receivedAt);
      }
    } catch (e) {
      _log.warn('server_time sync failed', e);
    } finally {
      _inFlight = false;
    }
  }

  /// Feed a `server_now` stamped response from any AlleyCat RPC, without a
  /// second network round trip.
  void sampleFromServer({
    required dynamic serverNowRaw,
    required DateTime deviceSentAt,
    DateTime? deviceReceivedAt,
  }) {
    final serverNow = _parseServerNow({'server_now': serverNowRaw});
    if (serverNow == null) return;
    _record(
      serverNow: serverNow,
      sentAt: deviceSentAt,
      receivedAt: deviceReceivedAt ?? DateTime.now().toUtc(),
    );
  }

  void _record({
    required DateTime serverNow,
    required DateTime sentAt,
    required DateTime receivedAt,
  }) {
    final offset = ClockSyncService.estimateOffset(
      deviceSentAt: sentAt,
      deviceReceivedAt: receivedAt,
      serverNow: serverNow,
    );
    final rtt = receivedAt.difference(sentAt);

    final prev = state;
    final moved =
        prev.sampleCount > 0 && ClockSyncService.isTampered(prev.offset, offset);

    _samples.add(_ClockSample(offset, rtt));
    if (_samples.length > _maxSamples) _samples.removeAt(0);
    final best = _samples.reduce((a, b) => a.rtt <= b.rtt ? a : b);

    state = ClockSyncState(
      offset: best.offset,
      roundTrip: best.rtt,
      sampleCount: prev.sampleCount + 1,
      synced: true,
      tampered: prev.tampered || moved,
      sampledAt: DateTime.now().toUtc(),
    );

    if (moved) {
      _log.warn('device clock moved: offset ${prev.offset.inMilliseconds}ms → '
          '${offset.inMilliseconds}ms');
    } else {
      _log.info('clock synced offset=${best.offset.inMilliseconds}ms '
          'rtt=${best.rtt.inMilliseconds}ms samples=${_samples.length}');
    }
  }

  static DateTime? _parseServerNow(Map<String, dynamic> res) {
    final raw = res['server_now'];
    final text = raw is String ? raw : null;
    if (text == null) return null;
    return DateTime.tryParse(text)?.toUtc();
  }
}

final clockSyncProvider =
    NotifierProvider<ClockSyncNotifier, ClockSyncState>(ClockSyncNotifier.new);
