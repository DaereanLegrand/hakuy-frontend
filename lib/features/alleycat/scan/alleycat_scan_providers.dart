import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';

import '../../../generated/l10n/app_localizations.dart';
import '../../../shared/services/geolocator_settings.dart';

/// Typed outcome of an `alleycat_scan_checkpoint` call. The backend vocabulary
/// is `confirmed | already_confirmed | not_arrived | invalid_code | not_staff |
/// event_closed`; `not_in_window` is the code-±1-window rejection and `error`
/// is the client-side fallback for a missing/unknown status or a transport
/// failure.
enum AlleyCatScanResult {
  confirmed,
  alreadyConfirmed,
  notArrived,
  invalidCode,
  notStaff,
  ownRun,
  eventClosed,
  notInWindow,
  error,
}

/// Maps the RPC payload (`status` field) to the typed outcome the scanner UI
/// switches on. Unknown/missing statuses fall back to [AlleyCatScanResult.error]
/// so a server change surfaces loudly rather than silently confirming.
AlleyCatScanResult alleycatScanResultFromMap(Map<String, dynamic>? data) {
  final status = data?['status'] as String?;
  return switch (status) {
    'confirmed' => AlleyCatScanResult.confirmed,
    'already_confirmed' => AlleyCatScanResult.alreadyConfirmed,
    'not_arrived' => AlleyCatScanResult.notArrived,
    'invalid_code' => AlleyCatScanResult.invalidCode,
    'not_staff' => AlleyCatScanResult.notStaff,
    'own_run' => AlleyCatScanResult.ownRun,
    'event_closed' => AlleyCatScanResult.eventClosed,
    'not_in_window' => AlleyCatScanResult.notInWindow,
    _ => AlleyCatScanResult.error,
  };
}

/// Banner copy for each outcome, resolved from the supplied [l10n].
String alleycatScanResultText(
  AlleyCatScanResult result,
  AppLocalizations l10n,
) {
  return switch (result) {
    AlleyCatScanResult.confirmed => l10n.alleycatCheckInConfirmed,
    AlleyCatScanResult.alreadyConfirmed => l10n.alleycatScanAlreadyConfirmed,
    AlleyCatScanResult.notArrived => l10n.alleycatScanNotArrived,
    AlleyCatScanResult.invalidCode => l10n.alleycatScanInvalidCode,
    AlleyCatScanResult.notStaff => l10n.alleycatScanNotStaff,
    AlleyCatScanResult.ownRun => l10n.alleycatScanOwnRun,
    AlleyCatScanResult.eventClosed => l10n.alleycatScanEventClosed,
    AlleyCatScanResult.notInWindow => l10n.alleycatScanNotInWindow,
    AlleyCatScanResult.error => l10n.alleycatScanNetworkError,
  };
}

/// A one-shot GPS fix supplied to `alleycat_scan_checkpoint`.
@immutable
class AlleyCatFix {
  const AlleyCatFix({
    required this.lat,
    required this.lng,
    required this.accuracyM,
  });

  final double lat;
  final double lng;
  final double accuracyM;
}

/// Injection seam for the staff device's location. Returns null when no fix
/// could be obtained (permission denied, timeout, plugin unavailable); the
/// scanner then surfaces a retryable error instead of calling the RPC with
/// fabricated coordinates.
typedef AlleyCatFixResolver = Future<AlleyCatFix?> Function();

/// Default resolver: one bounded high-accuracy fix, never throwing.
Future<AlleyCatFix?> defaultAlleyCatFixResolver() async {
  try {
    final pos = await Geolocator.getCurrentPosition(
      locationSettings: mapLocationSettings(
        accuracy: LocationAccuracy.high,
        timeLimit: const Duration(seconds: 10),
      ),
    );
    return AlleyCatFix(
      lat: pos.latitude,
      lng: pos.longitude,
      accuracyM: pos.accuracy,
    );
  } catch (_) {
    return null;
  }
}

/// The app-wide fix resolver. Overridden in widget tests with a fixed value so
/// the geolocator plugin is never touched.
final alleycatFixResolverProvider = Provider<AlleyCatFixResolver>(
  (ref) => defaultAlleyCatFixResolver,
);
