import 'dart:async';
import 'dart:io' show Platform;

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';

import '../../core/utils/app_logger.dart';
import '../../core/constants/build_config.dart';
import 'live_position_provider.dart';

final _log = AppLogger('LocationIntegrity');

// [ALLC-SEC-001] Immutable snapshot of the device-integrity signals. Split into
// HARD blocks (mock/emulator/root — cannot be trusted for scoring) and SOFT
// signals (developer options / ADB / sideload / debug build — recorded for
// audit but not a lockout, to avoid false positives on legitimate users).
class LocationIntegrityState {
  /// A real GPS fix reported `isMocked` (Android `Location.isMock`, iOS
  /// `isSimulatedBySoftware`). Sticky once seen.
  final bool mockFixSeen;

  /// A known mock-location / fake-GPS app is installed.
  final bool mockAppInstalled;
  final List<String> mockApps;

  /// A mock provider is configured in system settings.
  final bool mockLocationAllowed;

  /// Running on an emulator (Android) / simulator (iOS).
  final bool isEmulator;

  /// Device appears rooted / jailbroken.
  final bool isRooted;

  // ── Soft signals (audit only) ──────────────────────────────
  final bool developerOptionsEnabled;
  final bool adbEnabled;
  final bool debuggable;
  final bool fromStore;

  final bool nativeAvailable;
  final DateTime? checkedAt;

  const LocationIntegrityState({
    this.mockFixSeen = false,
    this.mockAppInstalled = false,
    this.mockApps = const [],
    this.mockLocationAllowed = false,
    this.isEmulator = false,
    this.isRooted = false,
    this.developerOptionsEnabled = false,
    this.adbEnabled = false,
    this.debuggable = false,
    this.fromStore = false,
    this.nativeAvailable = false,
    this.checkedAt,
  });

  /// Hard anti-cheat block: any of these forbids AlleyCat participation in PROD.
  bool get isCompromised =>
      mockFixSeen ||
      mockAppInstalled ||
      mockLocationAllowed ||
      isEmulator ||
      isRooted;

  /// Human-readable reasons (for logs / the blocked dialog).
  List<String> get reasons => [
        if (mockFixSeen) 'mock_gps_fix',
        if (mockAppInstalled) 'mock_app_installed',
        if (mockLocationAllowed) 'mock_location_enabled',
        if (isEmulator) 'emulator',
        if (isRooted) 'rooted',
      ];

  /// Soft signals, recorded but never blocking.
  List<String> get auditReasons => [
        if (developerOptionsEnabled) 'developer_options',
        if (adbEnabled) 'adb_enabled',
        if (debuggable) 'debuggable_build',
        if (!fromStore && nativeAvailable) 'not_store_install',
      ];

  LocationIntegrityState copyWith({
    bool? mockFixSeen,
    bool? mockAppInstalled,
    List<String>? mockApps,
    bool? mockLocationAllowed,
    bool? isEmulator,
    bool? isRooted,
    bool? developerOptionsEnabled,
    bool? adbEnabled,
    bool? debuggable,
    bool? fromStore,
    bool? nativeAvailable,
    DateTime? checkedAt,
  }) =>
      LocationIntegrityState(
        mockFixSeen: mockFixSeen ?? this.mockFixSeen,
        mockAppInstalled: mockAppInstalled ?? this.mockAppInstalled,
        mockApps: mockApps ?? this.mockApps,
        mockLocationAllowed: mockLocationAllowed ?? this.mockLocationAllowed,
        isEmulator: isEmulator ?? this.isEmulator,
        isRooted: isRooted ?? this.isRooted,
        developerOptionsEnabled:
            developerOptionsEnabled ?? this.developerOptionsEnabled,
        adbEnabled: adbEnabled ?? this.adbEnabled,
        debuggable: debuggable ?? this.debuggable,
        fromStore: fromStore ?? this.fromStore,
        nativeAvailable: nativeAvailable ?? this.nativeAvailable,
        checkedAt: checkedAt ?? this.checkedAt,
      );
}

// [ALLC-SEC-002] Aggregates native device-integrity probes with the per-fix
// `Position.isMocked` flag. Layered defense-in-depth (see ALLC-SEC-001):
// client signals are a floor — the AlleyCat RPCs remain the authority with
// server-side kinematic checks. Cached with a TTL so we don't hammer the
// platform on every frame.
class LocationIntegrityService {
  LocationIntegrityService._();

  static const _channel = MethodChannel('com.qallariy.hakuy/integrity');

  static Future<Map<String, dynamic>?> fetchNativeReport() async {
    if (!Platform.isAndroid && !Platform.isIOS) return null;
    try {
      final raw = await _channel
          .invokeMethod<Map<dynamic, dynamic>>('getIntegrityReport')
          .timeout(const Duration(seconds: 4));
      if (raw == null) return null;
      return raw.map((k, v) => MapEntry(k.toString(), v));
    } catch (e) {
      _log.warn('native integrity probe failed', e);
      return null;
    }
  }

  static LocationIntegrityState fromNative(
    Map<String, dynamic> report, {
    bool mockFixSeen = false,
    LocationIntegrityState? previous,
  }) {
    List<String> apps = const [];
    final rawApps = report['mockLocationApps'];
    if (rawApps is List) {
      apps = rawApps.map((e) => e.toString()).toList();
    }
    return (previous ?? const LocationIntegrityState()).copyWith(
      nativeAvailable: true,
      mockFixSeen: mockFixSeen || (previous?.mockFixSeen ?? false),
      mockAppInstalled: ((report['mockLocationApps'] is List) &&
              (report['mockLocationApps'] as List).isNotEmpty) ||
          (previous?.mockAppInstalled ?? false),
      mockApps: apps,
      mockLocationAllowed: report['isMockLocationAllowed'] == true,
      isEmulator: report['isEmulator'] == true,
      isRooted: report['isRooted'] == true,
      developerOptionsEnabled: report['isDeveloperOptionsEnabled'] == true,
      adbEnabled: report['isAdbEnabled'] == true,
      debuggable: report['isDebuggable'] == true,
      fromStore: report['isFromPlayStore'] == true,
      checkedAt: DateTime.now(),
    );
  }
}

// [ALLC-SEC-003] App-wide integrity state. The native probe is refreshed every
// [refreshInterval]; the mock-fix flag latches on the first flagged live fix.
class LocationIntegrityNotifier extends Notifier<LocationIntegrityState> {
  Timer? _timer;
  bool _refreshing = false;

  static const refreshInterval = Duration(seconds: 30);

  @override
  LocationIntegrityState build() {
    _timer = Timer.periodic(refreshInterval, (_) => refresh());
    ref.onDispose(() => _timer?.cancel());
    // Latch the sticky mock flag from every live fix immediately.
    ref.listen<Position?>(livePositionProvider, (prev, next) {
      _observePosition(next);
    });
    // Kick an initial probe after the first frame; never block build().
    Future.microtask(refresh);
    return const LocationIntegrityState();
  }

  Future<void> refresh() async {
    if (_refreshing) return;
    _refreshing = true;
    try {
      final report = await LocationIntegrityService.fetchNativeReport();
      if (report == null) return;
      final next = LocationIntegrityService.fromNative(
        report,
        mockFixSeen: state.mockFixSeen,
        previous: state,
      );
      if (next.isCompromised != state.isCompromised ||
          next.checkedAt != state.checkedAt) {
        _log.info('integrity: compromised=${next.isCompromised} '
            'hard=${next.reasons} audit=${next.auditReasons}');
      }
      state = next;
    } finally {
      _refreshing = false;
    }
  }

  // Called for every position consumed by the app (live or engine) so a mock
  // fix latches immediately, without waiting for the native poll.
  void _observePosition(Position? pos) {
    if (pos == null || !pos.isMocked || state.mockFixSeen) return;
    _log.warn(
        'mock GPS fix detected — lat=${pos.latitude} lng=${pos.longitude}');
    state = state.copyWith(mockFixSeen: true, checkedAt: DateTime.now());
  }
}

final locationIntegrityProvider =
    NotifierProvider<LocationIntegrityNotifier, LocationIntegrityState>(
  LocationIntegrityNotifier.new,
);

// [ALLC-SEC-004] Central gate. When the build is PROD (signed store build),
// a compromised device is forbidden from AlleyCat entirely. Dev/QA builds keep
// working with mock providers (Waydroid) — the flag is opt-in per build.
class AlleyCatIntegrityGate {
  AlleyCatIntegrityGate._();

  static bool get enforced => BuildConfig.enforceNoMockLocation;

  static bool blocks(LocationIntegrityState integrity) =>
      enforced && integrity.isCompromised;
}
