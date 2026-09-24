import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/extensions/error_mapper.dart';
import '../../../core/utils/app_logger.dart';
import '../../../shared/services/live_position_provider.dart';
import 'alleycat_qr_code.dart';
import 'alleycat_qr_service.dart';

final _log = AppLogger('AlleyCatQr');

/// Cache key for one (run, checkpoint) code session. `@immutable` with value
/// equality so the Riverpod family caches one notifier per pair and rebuilds
/// cleanly when either id changes.
@immutable
class AlleyCatCheckpointKey {
  const AlleyCatCheckpointKey(this.runId, this.checkpointId);

  final String runId;
  final String checkpointId;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AlleyCatCheckpointKey &&
          runtimeType == other.runtimeType &&
          runId == other.runId &&
          checkpointId == other.checkpointId;

  @override
  int get hashCode => Object.hash(runId, checkpointId);

  @override
  String toString() => 'AlleyCatCheckpointKey($runId, $checkpointId)';
}

/// `alleycat_get_checkpoint_code` for one (run, checkpoint).
///
/// The fetch measures the device wall clock around the RPC and stores
/// `serverNowMs - deviceMidpoint` on the [AlleyCatCodeFetch], so the QR sheet
/// can rotate on the SERVER's lattice even when the device clock is skewed.
/// `autoDispose` so every sheet open re-anchors on the server's current time.
///
/// [poll] re-invokes the RPC without tearing the state down (used by the sheet
/// every ~3s and on app resume to detect a staff confirmation). A poll failure
/// keeps the last good state — the QR must not disappear because one heartbeat
/// dropped.
class AlleyCatCheckpointCodeNotifier extends AsyncNotifier<AlleyCatCodeFetch> {
  AlleyCatCheckpointCodeNotifier(this.key);

  final AlleyCatCheckpointKey key;

  @override
  Future<AlleyCatCodeFetch> build() => _fetch();

  Future<AlleyCatCodeFetch> _fetch() async {
    final service = ref.read(alleycatQrServiceProvider);
    // [ALLC-QR-004] The code is location-gated: send the current shared fix on
    // every fetch AND poll, so a rider who walks away stops minting and the
    // sheet converges the moment they return.
    final fix = ref.read(livePositionProvider);
    final t0 = DateTime.now().millisecondsSinceEpoch;
    try {
      final res = await service.getCheckpointCode(
        runId: key.runId,
        checkpointId: key.checkpointId,
        lat: fix?.latitude,
        lng: fix?.longitude,
        accuracyM: fix?.accuracy,
      );
      final t1 = DateTime.now().millisecondsSinceEpoch;
      // `serverNowMs` travels inside the session payload; read it before the
      // typed parse so the offset can be attached even to non-ok statuses.
      final serverNow = res?['serverNowMs'];
      final offsetMs =
          serverNow is num ? serverNow.toInt() - ((t0 + t1) ~/ 2) : 0;
      return AlleyCatCodeFetch.fromRpc(res, offsetMs);
    } catch (e, st) {
      _log.error('get_checkpoint_code failed', e, st);
      throw e.toAppError();
    }
  }

  /// Silent re-fetch for the confirmation poll. Never throws: on failure the
  /// previous state is kept so a transient network blip cannot blank the QR.
  Future<void> poll() async {
    try {
      final fetch = await _fetch();
      state = AsyncData(fetch);
    } catch (e, st) {
      _log.warn('get_checkpoint_code poll failed', e, st);
    }
  }
}

/// The rotating code session for one (run, checkpoint).
final alleycatCheckpointCodeProvider = AsyncNotifierProvider.autoDispose.family<
    AlleyCatCheckpointCodeNotifier, AlleyCatCodeFetch, AlleyCatCheckpointKey>(
  AlleyCatCheckpointCodeNotifier.new,
);
