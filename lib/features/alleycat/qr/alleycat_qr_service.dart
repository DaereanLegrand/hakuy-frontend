import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/supabase_schema.dart';
import '../../../shared/services/supabase_config.dart';

/// Injection seam for the two AlleyCat QR RPCs. The concrete class wraps
/// [SupabaseConfig.client]; tests override [alleycatQrServiceProvider] with a
/// fake so no platform/network channel is needed (same thin-wrapper pattern as
/// the the reference app `EventService`).
///
/// Both methods return the raw jsonb payload (`Map`) or null; status handling
/// is the caller's job (see `AlleyCatCodeFetch.fromRpc` /
/// `alleycatScanResultFromMap`).
class AlleyCatQrService {
  const AlleyCatQrService();

  /// Participant-side fetch of the rotating per-(run, checkpoint) code
  /// (`alleycat_get_checkpoint_code`). Returns the jsonb payload whose keys map
  /// onto [AlleyCatCodeSession.fromJson] plus the RPC `status`.
  ///
  /// [ALLC-QR-004] The RPC is location-gated: the server requires the rider's
  /// CURRENT fix and refuses (`outside_radius`/`accuracy_low`) unless it is
  /// inside the checkpoint radius. A null fix is sent as such and the server
  /// answers `outside_radius` (`reason: no_fix`); the sheet keeps polling.
  Future<Map<String, dynamic>?> getCheckpointCode({
    required String runId,
    required String checkpointId,
    double? lat,
    double? lng,
    double? accuracyM,
  }) async {
    final res = await SupabaseConfig.client.rpc(
      SupabaseSchema.alleycatGetCheckpointCode,
      params: {
        'p_run_id': runId,
        'p_checkpoint_id': checkpointId,
        'p_lat': lat,
        'p_lng': lng,
        'p_accuracy_m': accuracyM,
      },
    );
    return res is Map<String, dynamic> ? res : null;
  }

  /// Staff-side validation of a scanned code (`alleycat_scan_checkpoint`).
  /// The server resolves the run/staff identity from the code + caller; the
  /// client only supplies the scanned checkpoint and its current fix.
  Future<Map<String, dynamic>?> scanCheckpoint({
    required String checkpointId,
    required String code,
    required double lat,
    required double lng,
    required double accuracyM,
    required String phase,
  }) async {
    final res = await SupabaseConfig.client.rpc(
      SupabaseSchema.alleycatScanCheckpoint,
      params: {
        'p_checkpoint_id': checkpointId,
        'p_code': code,
        'p_lat': lat,
        'p_lng': lng,
        'p_accuracy_m': accuracyM,
        'p_phase': phase,
      },
    );
    return res is Map<String, dynamic> ? res : null;
  }
}

/// The app-wide QR service. Overridable in tests/widget tests.
final alleycatQrServiceProvider = Provider<AlleyCatQrService>(
  (ref) => const AlleyCatQrService(),
);
