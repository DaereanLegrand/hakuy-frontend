import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import 'package:vector_map_tiles/vector_map_tiles.dart';
import 'package:vector_map_tiles_pmtiles/vector_map_tiles_pmtiles.dart';

import 'package:hakuy/generated/l10n/app_localizations.dart';
import 'package:hakuy/core/constants/app_constants.dart';
import 'package:hakuy/core/constants/supabase_schema.dart';
import 'package:hakuy/core/extensions/error_mapper.dart';
import 'package:hakuy/core/utils/app_logger.dart';
import 'package:hakuy/shared/models/alleycat_event.dart';
import 'package:hakuy/shared/models/alleycat_run.dart';
import 'package:hakuy/shared/services/supabase_config.dart';

import '../../../core/design_tokens/app_radius.dart';
import '../../../core/design_tokens/app_spacing.dart';
import '../../../core/design_tokens/app_durations.dart';
import '../../../core/extensions/hakuy_theme_context.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../shared/models/alleycat_checkpoint.dart';
import '../../../shared/services/geolocator_settings.dart';
import '../../../shared/services/live_position_provider.dart';
import '../../../shared/services/location_permission_service.dart';
import '../../../shared/services/retry_vector_tile_provider.dart';
import '../../../shared/utils/map_camera_animator.dart';
import '../../../shared/widgets/premium_card.dart';
import '../providers/alleycat_providers.dart';
import '../providers/alleycat_run_provider.dart';
import '../widgets/alleycat_bolt.dart';
import 'alleycat_run_screen.dart';

// [ALLC-031] Event-map camera behaviours:
//  * free  — the rider marker keeps updating but the camera never follows.
//  * rider — "Player Follow": the bottom-right button centers the rider on
//            screen and keeps it there as they move.
//  * goal  — "Location + player follow": CameraFit frames the selected station
//            (soft goal) together with the rider.
enum _AlleyCatCameraMode { free, rider, goal }

// [ALLC-020] AlleyCat event screen — a live map of the checkpoints over a
// hideable bottom panel. Collapsed it is a slim bar (handle + summary +
// Registrarme/Continuar). Tapping the handle slides it up to cover the bottom
// half of the screen, leaving the map visible on top and turning the panel
// into a horizontal carousel of station cards (lettered A–Z badges + name +
// live distance; visited cards grey out and stamp their check-in time).
class AlleyCatEventScreen extends ConsumerStatefulWidget {
  final AlleyCatEvent event;
  const AlleyCatEventScreen({super.key, required this.event});

  @override
  ConsumerState<AlleyCatEventScreen> createState() =>
      _AlleyCatEventScreenState();
}

class _AlleyCatEventScreenState extends ConsumerState<AlleyCatEventScreen>
    with SingleTickerProviderStateMixin {
  final _log = AppLogger('AlleyCatEvent');
  final _mapController = MapController();
  final _pageController = PageController(viewportFraction: 0.86);
  MapCameraAnimator? _cameraAnimInstance;

  MapCameraAnimator get _cameraAnim => _cameraAnimInstance ??=
      MapCameraAnimator(vsync: this, controller: _mapController);

  // Live rider mirrors — fed by the shared [livePositionProvider] (the same
  // single geolocator stream the home map uses), never by a per-screen stream.
  LatLng? _userPos;
  double _userAccuracyM = -1;
  bool _locating = false;

  // Camera behaviour: default "Location + player follow"; the bottom-right
  // button switches to "Player Follow"; panning switches to Free.
  _AlleyCatCameraMode _cameraMode = _AlleyCatCameraMode.goal;
  LatLng? _lastFollowPos;

  bool _expanded = false;
  int _selected = 0;
  bool _fitDone = false;
  bool _starting = false;

  // Panel height at layout time — used to fit the selected checkpoint + the
  // rider's dot into the map area that stays visible ABOVE the carousel.
  double _panelHeightPx = 0;

  // Checkpoint id → check-in time, loaded from the run's visit stamps.
  Map<String, DateTime> _visitedAt = {};
  String? _visitedForRunId;

  @override
  void dispose() {
    _cameraAnimInstance?.dispose();
    _pageController.dispose();
    _mapController.dispose();
    super.dispose();
  }

  // ── Live position ───────────────────────────────────────────────────────────

  // [ALLC-029] Mirror the app-wide live position into _userPos/_userAccuracyM
  // during build (no per-screen stream — mock providers like Waydroid starve
  // extra geolocator subscriptions, which is why the home map moved while this
  // screen looked frozen). When the rider actually moves, the follow camera
  // reframes so movement is always visible.
  void _syncLivePosition(Position? fix) {
    if (fix == null) return;
    final latLng = LatLng(fix.latitude, fix.longitude);
    final accuracy = fix.accuracy;
    final current = _userPos;
    final moved = current == null ||
        Geolocator.distanceBetween(current.latitude, current.longitude,
                latLng.latitude, latLng.longitude) >=
            1.0;
    if (!moved && _userAccuracyM == accuracy) return;
    _userPos = latLng;
    _userAccuracyM = accuracy;
    _log.debug('event map live fix acc=${accuracy}m '
        '${latLng.latitude.toStringAsFixed(6)},'
        '${latLng.longitude.toStringAsFixed(6)}');
    if (moved) _maybeFollowRider();
  }

  // One bounded one-shot GPS fix (fallback for the Register action when the
  // shared position has not produced a fix yet — emulators without a location
  // set will hit the 10 s timeout and we show a friendly message instead of
  // spinning forever).
  Future<Position?> _oneShotFix() async {
    if (_locating) return null;
    _locating = true;
    try {
      return await Geolocator.getCurrentPosition(
        locationSettings: mapLocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: const Duration(seconds: 10),
        ),
      );
    } catch (e) {
      _log.warn('event map one-shot fix failed', e);
      return null;
    } finally {
      _locating = false;
    }
  }

  // ── Data ────────────────────────────────────────────────────────────────────

  Future<void> _loadVisits(String runId) async {
    try {
      final rows = (await SupabaseConfig.client
          .from(SupabaseSchema.alleycatVisits)
          .select(
              '${SupabaseSchema.colCheckpointId},${SupabaseSchema.colVerifiedAt}')
          .eq(SupabaseSchema.colRunId, runId)
          .eq(SupabaseSchema.colIsFinish, false)) as List<dynamic>?;
      final stamps = <String, DateTime>{};
      for (final r in rows ?? []) {
        if (r is! Map<String, dynamic>) continue;
        final id = r[SupabaseSchema.colCheckpointId];
        final raw = r[SupabaseSchema.colVerifiedAt];
        final at = DateTime.tryParse(raw is String ? raw : '');
        if (id is String && at != null) stamps[id] = at;
      }
      if (mounted) {
        setState(() {
          _visitedAt = stamps;
          _visitedForRunId = runId;
        });
      }
    } catch (e, st) {
      _log.warn('load visits failed run=$runId', e, st);
    }
  }

  // ── Camera ──────────────────────────────────────────────────────────────────

  // Padding for CameraFit frames. Uses the same HUD constants in every layout:
  // the bottom inset equals the current panel height (collapsed slim bar =
  // full map; expanded = carousel half-map), so markers never slide under it.
  EdgeInsets _framePadding() {
    return EdgeInsets.fromLTRB(
      AppConstants.topHalfHUDMapFitHorizontal,
      AppConstants.topHalfHUDMapFitTop,
      AppConstants.topHalfHUDMapFitHorizontal,
      _panelHeightPx + AppConstants.topHalfHUDMapFitBottomExtra,
    );
  }

  void _fitToEvent(List<AlleyCatCheckpoint> checkpoints) {
    if (_fitDone || checkpoints.isEmpty) return;
    final points = <LatLng>[
      for (final cp in checkpoints)
        if (cp.location != null) cp.location!,
    ];
    if (_userPos != null) points.add(_userPos!);
    if (points.isEmpty) return;
    _fitDone = true;
    _lastFollowPos = _userPos;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _cameraAnim.animateFit(
        CameraFit.bounds(
          bounds: LatLngBounds.fromPoints(points),
          // Clear the top HUD and leave room for the (collapsed) panel.
          padding: _framePadding(),
          maxZoom: AppConstants.topHalfHUDMapFitMaxZoom,
        ),
        duration: const Duration(milliseconds: 600),
      );
    });
  }

  // [ALLC-031] After the rider moves past a small threshold, follow by PAN
  // ONLY — zoom is never touched by position updates:
  //  * rider → keep the rider centred on screen (Player Follow)
  //  * goal  → "Location + player follow": pan keeps the soft station goal and
  //            the rider together in view; once the goal drifts far it centres
  //            the rider instead.
  //  * free  → never follow.
  void _maybeFollowRider() {
    final mode = _cameraMode;
    if (mode == _AlleyCatCameraMode.free) return;
    final pos = _userPos;
    if (pos == null) return;
    final last = _lastFollowPos;
    if (last != null &&
        Geolocator.distanceBetween(
                last.latitude, last.longitude, pos.latitude, pos.longitude) <
            AppConstants.alleycatFollowMinMoveMeters) {
      return;
    }

    if (mode == _AlleyCatCameraMode.rider) {
      if (last == null) {
        _panToCenter(pos);
      } else {
        _panTranslate(pos, last);
      }
      _lastFollowPos = pos;
      return;
    }

    // goal mode — "Location + player follow"
    final checkpoints =
        ref.read(alleycatCheckpointsProvider(widget.event.id)).asData?.value ??
            const <AlleyCatCheckpoint>[];
    LatLng? goal;
    if (checkpoints.isNotEmpty) {
      goal = checkpoints[_selected.clamp(0, checkpoints.length - 1)].location;
    }
    LatLng? goalInReach;
    if (goal != null &&
        distFrom(pos, goal) <= AppConstants.alleycatSoftGoalMaxDistanceMeters) {
      goalInReach = goal;
    }
    if (last == null) {
      if (goalInReach != null) {
        _framePoints([pos, goalInReach]);
      } else {
        _panToCenter(pos);
      }
    } else if (goalInReach != null) {
      _panTranslate(pos, last);
    } else {
      _panToCenter(pos);
    }
    _lastFollowPos = pos;
  }

  double distFrom(LatLng a, LatLng b) => Geolocator.distanceBetween(
      a.latitude, a.longitude, b.latitude, b.longitude);

  // Player Follow — glide the rider to the screen centre, keeping the current
  // zoom level.
  void _panToCenter(LatLng pos) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _cameraAnim.animateTo(
        pos,
        _currentSafeZoom(),
        duration: const Duration(milliseconds: 350),
      );
    });
  }

  // Pan by the exact geo-delta the rider moved so their on-screen position
  // (and zoom) is preserved while following.
  void _panTranslate(LatLng pos, LatLng prev) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final cam = _tryCamera();
      if (cam == null) {
        _cameraAnim.animateTo(
          pos,
          _currentSafeZoom(),
          duration: const Duration(milliseconds: 350),
        );
        return;
      }
      final target = LatLng(
        cam.center.latitude + (pos.latitude - prev.latitude),
        cam.center.longitude + (pos.longitude - prev.longitude),
      );
      _cameraAnim.animateTo(
        target,
        cam.zoom.clamp(3.0, AppConstants.topHalfHUDMapFitMaxZoom),
        duration: const Duration(milliseconds: 300),
      );
    });
  }

  MapCamera? _tryCamera() {
    try {
      return _mapController.camera;
    } catch (_) {
      return null;
    }
  }

  double _currentSafeZoom() {
    try {
      final z = _mapController.camera.zoom;
      if (z >= 3 && z <= AppConstants.topHalfHUDMapFitMaxZoom) return z;
    } catch (_) {}
    return AppConstants.defaultMapZoom;
  }

  void _framePoints(List<LatLng> points) {
    if (points.isEmpty) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _panelHeightPx <= 0) return;
      _cameraAnim.animateFit(
        CameraFit.bounds(
          bounds: LatLngBounds.fromPoints(points),
          padding: _framePadding(),
          maxZoom: AppConstants.topHalfHUDMapFitMaxZoom,
        ),
        duration: const Duration(milliseconds: 450),
      );
    });
  }

  // [ALLC-027] Station selected (carousel swipe/tap or map marker): switch to
  // "Location + player follow" and frame the rider + that station.
  void _recenterSelected(AlleyCatCheckpoint cp) {
    final loc = cp.location;
    if (loc == null) return;
    setState(() => _cameraMode = _AlleyCatCameraMode.goal);
    _lastFollowPos = _userPos;
    final points = <LatLng>[
      if (_userPos != null) _userPos!,
      loc,
    ];
    _framePoints(points);
  }

  // Manual pan/zoom switches the camera to Free. Programmatic camera moves
  // (mapController source — follow glides and CameraFit animations) do not.
  void _onMapEvent(MapEvent event) {
    if (event is MapEventMove &&
        event.source != MapEventSource.mapController &&
        _cameraMode != _AlleyCatCameraMode.free) {
      setState(() => _cameraMode = _AlleyCatCameraMode.free);
    }
  }

  // Bottom-right camera button — switches to Player Follow and centers the
  // rider on screen.
  void _onCenterButton() {
    final pos = _userPos;
    if (pos == null) return;
    setState(() => _cameraMode = _AlleyCatCameraMode.rider);
    _lastFollowPos = pos;
    _panToCenter(pos);
  }

  // ── Actions ─────────────────────────────────────────────────────────────────

  Future<void> _handleJoin() async {
    final l10n = AppLocalizations.of(context);
    if (_starting) return;
    setState(() => _starting = true);
    try {
      if (!await LocationPermissionService.ensureForegroundPermission()) {
        if (mounted) _snack(l10n.alleycatLocationDenied);
        return;
      }
      Position? fix;
      if (_userPos != null) {
        fix = Position(
          latitude: _userPos!.latitude,
          longitude: _userPos!.longitude,
          timestamp: DateTime.now(),
          accuracy: _userAccuracyM > 0 ? _userAccuracyM : 0,
          altitude: 0,
          altitudeAccuracy: 0,
          heading: 0,
          headingAccuracy: 0,
          speed: 0,
          speedAccuracy: 0,
        );
      } else {
        fix = await _oneShotFix();
      }
      if (fix == null || !mounted) {
        // Edge case only (e.g. an emulator with no location set) — never leave
        // the button spinning.
        _snack(l10n.alleycatLocationUnavailable);
        return;
      }

      final cps =
          await ref.read(alleycatCheckpointsProvider(widget.event.id).future);
      if (!mounted) return;
      if (cps.isEmpty) {
        _snack(l10n.alleycatLoadError);
        return;
      }
      final startCp = cps.firstWhere((c) => c.isStart);
      final startLoc = startCp.location;
      if (startLoc == null) return;
      final dist = Geolocator.distanceBetween(
          fix.latitude, fix.longitude, startLoc.latitude, startLoc.longitude);
      if (dist > startCp.radiusM) {
        _snack(l10n.alleycatNotNearStart((dist / 1000).toStringAsFixed(2)));
        return;
      }

      final res = await SupabaseConfig.client.rpc(
        SupabaseSchema.alleycatStart,
        params: {
          'p_event_id': widget.event.id,
          'p_lat': fix.latitude,
          'p_lng': fix.longitude,
          'p_accuracy_m': fix.accuracy,
        },
      ) as Map<String, dynamic>;

      final runId = res['run_id'] as String;
      final startedAt = DateTime.tryParse(res['started_at'] as String? ?? '') ??
          DateTime.now().toUtc();
      if (!mounted) return;

      ref.read(alleycatRunProvider.notifier).init(
            runId: runId,
            eventId: widget.event.id,
            eventName: widget.event.name,
            checkpoints: cps,
            startedAtUtc: startedAt.toUtc(),
          );
      _log.info('run started: $runId');

      await Navigator.of(context).push(
        MaterialPageRoute<void>(
            builder: (_) => AlleyCatRunScreen(event: widget.event)),
      );
      _refreshAfterReturn();
    } catch (e, st) {
      _log.error('start run failed', e, st);
      if (mounted) _snack(l10n.alleycatStartFailed(e.toAppError().message));
    } finally {
      if (mounted) setState(() => _starting = false);
    }
  }

  Future<void> _handleResume(AlleyCatRun myRun) async {
    try {
      final cps =
          await ref.read(alleycatCheckpointsProvider(widget.event.id).future);
      await _loadVisits(myRun.runId);
      if (!mounted) return;

      ref.read(alleycatRunProvider.notifier).init(
            runId: myRun.runId,
            eventId: widget.event.id,
            eventName: widget.event.name,
            checkpoints: cps,
            startedAtUtc: myRun.startedAt?.toUtc() ?? DateTime.now().toUtc(),
            visited: _visitedAt.keys.toSet(),
          );

      await Navigator.of(context).push(
        MaterialPageRoute<void>(
            builder: (_) => AlleyCatRunScreen(event: widget.event)),
      );
      _refreshAfterReturn();
    } catch (e, st) {
      _log.error('resume run failed', e, st);
      if (mounted) _snack(e.toAppError().message);
    }
  }

  void _refreshAfterReturn() {
    ref.invalidate(alleycatMyRunProvider(widget.event.id));
    ref.invalidate(alleycatEventsProvider);
    final runId = _visitedForRunId;
    if (runId != null) {
      // Re-fetch stamps/times — the run just produced new visits.
      _loadVisits(runId);
    }
  }

  void _snack(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  // ── Build ───────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final colors = context.hakuyColors;
    final l10n = AppLocalizations.of(context);
    final e = widget.event;

    final cpsAsync = ref.watch(alleycatCheckpointsProvider(e.id));
    final myRunAsync = ref.watch(alleycatMyRunProvider(e.id));
    final myRun = myRunAsync.whenOrNull(data: (r) => r);

    // [ALLC-029] Mirror the app-wide live position (same single geolocator
    // stream as the home map — no per-screen stream). The follow camera then
    // reframes when the rider moves so the dot is never frozen off-frame.
    _syncLivePosition(ref.watch(livePositionProvider));

    // Live-update the visited set when an active run loads/refreshes.
    ref.listen<AsyncValue<AlleyCatRun?>>(alleycatMyRunProvider(e.id),
        (prev, next) {
      final run = next.whenOrNull(data: (r) => r);
      if (run != null && run.runId != _visitedForRunId) {
        _loadVisits(run.runId);
      }
    });

    final checkpoints =
        cpsAsync.whenOrNull(data: (c) => c) ?? const <AlleyCatCheckpoint>[];
    if (cpsAsync.isLoading == false && !_fitDone) {
      _fitToEvent(checkpoints);
    }

    final selectedCp = checkpoints.isEmpty
        ? null
        : checkpoints[_selected.clamp(0, checkpoints.length - 1)];

    return Scaffold(
      backgroundColor: colors.background,
      body: LayoutBuilder(
        builder: (context, constraints) {
          return Stack(
            children: [
              // ── Map ───────────────────────────────────────────
              Positioned.fill(child: _buildMap(checkpoints, selectedCp)),
              // ── Top header ────────────────────────────────────
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                      AppSpacing.sm, AppSpacing.xs, AppSpacing.sm, 0),
                  child: Row(
                    children: [
                      _RoundHeaderButton(
                        icon: Icons.arrow_back,
                        onTap: () => Navigator.of(context).pop(),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: PremiumCard(
                          padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.md,
                              vertical: AppSpacing.sm),
                          borderRadius: AppRadius.xl,
                          blur: 14,
                          opacity: 0.12,
                          child: Row(
                            children: [
                              const AlleyCatBolt(size: 18),
                              const SizedBox(width: AppSpacing.sm),
                              Expanded(
                                child: Text(e.name,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: AppTypography.bodyMedium(
                                        colors.primary)),
                              ),
                              const SizedBox(width: AppSpacing.sm),
                              _StatusChip(event: e),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // ── Bottom panel ──────────────────────────────────
              Align(
                alignment: Alignment.bottomCenter,
                child: _buildPanel(
                    constraints.maxHeight, checkpoints, myRun, l10n, colors),
              ),
              // [ALLC-031] Camera control (bottom-right). Tap = Player Follow:
              // centers the rider on screen. Selecting a station switches to
              // "Location + player follow"; panning frees the camera.
              if (_userPos != null)
                Positioned(
                  right: AppSpacing.md,
                  bottom: _panelHeightPx + AppSpacing.lg,
                  child: GestureDetector(
                    onTap: _onCenterButton,
                    child: Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        color: _cameraMode == _AlleyCatCameraMode.rider
                            ? colors.accent
                            : colors.surface.withValues(alpha: 0.95),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: _cameraMode == _AlleyCatCameraMode.rider
                              ? colors.surface
                              : colors.textMuted.withValues(alpha: 0.2),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.18),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Icon(
                        Icons.my_location,
                        color: _cameraMode == _AlleyCatCameraMode.rider
                            ? HakuyColors.darkPrimary
                            : colors.accent,
                      ),
                    ),
                  ),
                ),
              if (_starting)
                Positioned(
                  left: 0,
                  right: 0,
                  top: 0,
                  bottom: 0,
                  child: IgnorePointer(
                    child: Container(
                      color: Colors.black26,
                      alignment: Alignment.center,
                      child: CircularProgressIndicator(color: colors.accent),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildMap(
      List<AlleyCatCheckpoint> checkpoints, AlleyCatCheckpoint? selectedCp) {
    final colors = context.hakuyColors;
    final themeAsync = ref.watch(themeProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final mapTheme =
        isDark ? ProtomapsThemes.darkV4() : ProtomapsThemes.lightV4();
    final resolvedTheme =
        mapTheme.copyWith(id: isDark ? 'dark_v4' : 'light_v4');
    final tileProvider = RetryVectorTileProvider(
      delegate: NetworkVectorTileProvider(
        urlTemplate: 'https://tiles.qallariy.lat/20260603/{z}/{x}/{y}.mvt',
        maximumZoom: 15,
      ),
    );

    final center = _userPos ??
        (checkpoints.isNotEmpty && checkpoints.first.location != null
            ? checkpoints.first.location!
            : const LatLng(
                AppConstants.defaultLatitude, AppConstants.defaultLongitude));

    return FlutterMap(
      mapController: _mapController,
      options: MapOptions(
        initialCenter: center,
        initialZoom: AppConstants.defaultMapZoom,
        maxZoom: 19,
        onMapEvent: _onMapEvent,
      ),
      children: [
        VectorTileLayer(
          key: ValueKey(
              themeAsync.whenOrNull(data: (t) => t.effectiveTheme.name) ??
                  'light'),
          tileProviders: TileProviders({'protomaps': tileProvider}),
          theme: resolvedTheme,
          maximumZoom: 19,
        ),
        // Selected checkpoint radius (in meters).
        if (selectedCp?.location != null)
          CircleLayer(
            circles: [
              CircleMarker(
                point: selectedCp!.location!,
                radius: selectedCp.radiusM,
                useRadiusInMeter: true,
                color: colors.accent.withValues(alpha: 0.12),
                borderColor: colors.accent.withValues(alpha: 0.55),
                borderStrokeWidth: 1.5,
              ),
            ],
          ),
        if (checkpoints.isNotEmpty)
          MarkerLayer(
            markers: [
              for (final (i, cp) in checkpoints.indexed)
                if (cp.location != null)
                  Marker(
                    point: cp.location!,
                    width: 56,
                    height: 56,
                    child: _CheckpointMapMarker(
                      letter: _stationBadge(checkpoints, i),
                      isStart: cp.isStart,
                      isVisited: _visitedAt.containsKey(cp.id),
                      isSelected: i == _selected,
                      onTap: () {
                        setState(() {
                          _selected = i;
                          _expanded = true;
                        });
                        _recenterSelected(cp);
                        if (_pageController.hasClients) {
                          _pageController.animateToPage(
                            i,
                            duration: AppDurations.normal,
                            curve: Curves.easeOut,
                          );
                        }
                      },
                    ),
                  ),
            ],
          ),
        // Rider position — bike marker + accuracy halo (capped so a bad mock
        // accuracy can never scale the marker off the map).
        if (_userPos != null)
          MarkerLayer(
            markers: [
              Marker(
                point: _userPos!,
                width: _riderMarkerSize,
                height: _riderMarkerSize,
                child: _RiderMarker(colors: colors),
              ),
            ],
          ),
      ],
    );
  }

  double get _riderMarkerSize {
    if (_userAccuracyM <= 0) return 64;
    return (_userAccuracyM * 2).clamp(64.0, 160.0);
  }

  // [ALLC-028] Expanded panel must always leave enough room for the carousel
  // cards (image + name + distance). 52% of the map height on short devices
  // squeezes the cards and causes RenderFlex overflows — never go below a
  // comfortable minimum, and never cover more than the map can spare.
  // Expanded panel height: ~half the map, always leaving map on top.
  double _expandedPanelHeight(double h) {
    final upper = max(h * 0.8, 260.0);
    return (h * 0.5).clamp(260.0, upper);
  }

  Widget _buildPanel(
    double maxHeight,
    List<AlleyCatCheckpoint> checkpoints,
    AlleyCatRun? myRun,
    AppLocalizations l10n,
    HakuyColorScheme colors,
  ) {
    const collapsedH = 86.0;
    final height = _expanded ? _expandedPanelHeight(maxHeight) : collapsedH;
    _panelHeightPx = height;

    // No height animation: laying the expanded Column out at intermediate
    // heights (86 → full) overflowed its fixed header/CTA chrome. Content and
    // height switch in the same frame instead.
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: colors.surface.withValues(alpha: 0.96),
        borderRadius:
            const BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.18),
            blurRadius: 24,
            offset: const Offset(0, -6),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: _expanded
            ? _buildExpandedPanel(checkpoints, myRun, l10n, colors)
            : _buildCollapsedBar(checkpoints, myRun, l10n, colors),
      ),
    );
  }

  Widget _buildCollapsedBar(
    List<AlleyCatCheckpoint> checkpoints,
    AlleyCatRun? myRun,
    AppLocalizations l10n,
    HakuyColorScheme colors,
  ) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => _setExpanded(true),
      child: Padding(
        padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg, vertical: AppSpacing.sm),
        child: Row(
          children: [
            _DragHandle(colors: colors),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.alleycatStationsListTitle,
                      style: AppTypography.labelMedium(colors.primary)),
                  Text(l10n.alleycatStations(checkpoints.length),
                      style: AppTypography.labelSmall(colors.textMuted)),
                ],
              ),
            ),
            _PrimaryCta(
                myRun: myRun,
                event: widget.event,
                onJoin: _handleJoin,
                onResume: _handleResume,
                l10n: l10n,
                colors: colors),
          ],
        ),
      ),
    );
  }

  Widget _buildExpandedPanel(
    List<AlleyCatCheckpoint> checkpoints,
    AlleyCatRun? myRun,
    AppLocalizations l10n,
    HakuyColorScheme colors,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => _setExpanded(false),
          child: Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg, vertical: AppSpacing.sm),
            child: Row(
              children: [
                const Spacer(),
                Icon(Icons.keyboard_arrow_down, color: colors.textMuted),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          child: Row(
            children: [
              Expanded(
                child: Text(l10n.alleycatStationsListTitle,
                    style: AppTypography.headlineSmall(colors.primary)),
              ),
              if (myRun != null && myRun.isActive)
                Text(
                    '${l10n.alleycatStationsShort} ${_visitedAt.length}/${checkpoints.length}',
                    style: AppTypography.labelMedium(colors.accent)),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        if (checkpoints.isEmpty)
          Expanded(
            child: Center(
              child: Text(l10n.alleycatLoadError,
                  style: AppTypography.bodySmall(colors.textMuted)),
            ),
          )
        else
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: checkpoints.length,
              onPageChanged: (i) {
                setState(() => _selected = i);
                if (checkpoints[i].location != null) {
                  _recenterSelected(checkpoints[i]);
                }
              },
              itemBuilder: (context, i) {
                final cp = checkpoints[i];
                return GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () {
                    setState(() => _selected = i);
                    _recenterSelected(cp);
                    if (_pageController.hasClients) {
                      _pageController.animateToPage(
                        i,
                        duration: AppDurations.normal,
                        curve: Curves.easeOutCubic,
                      );
                    }
                  },
                  child: _StationCard(
                    checkpoint: cp,
                    letter: _stationBadge(checkpoints, i),
                    distanceM: _distanceTo(cp),
                    insideRadius: _insideRadius(cp),
                    isVisited: _visitedAt.containsKey(cp.id),
                    visitedAt: _visitedAt[cp.id],
                    l10n: l10n,
                    colors: colors,
                  ),
                );
              },
            ),
          ),
        Padding(
          padding: EdgeInsets.fromLTRB(
              AppSpacing.lg, AppSpacing.sm, AppSpacing.lg, AppSpacing.md),
          child: Row(
            children: [
              Expanded(
                child: Text('${_selected + 1} / ${checkpoints.length}',
                    style: AppTypography.labelMedium(colors.textMuted)),
              ),
              _PrimaryCta(
                myRun: myRun,
                event: widget.event,
                onJoin: _handleJoin,
                onResume: _handleResume,
                l10n: l10n,
                colors: colors,
                expanded: true,
              ),
            ],
          ),
        ),
      ],
    );
  }

  // [ALLC-027] Expand/collapse the station panel. On expand the selected point
  // is re-centered into the now-visible top half of the map.
  void _setExpanded(bool value) {
    if (_expanded == value) return;
    setState(() => _expanded = value);
    if (!value) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final cps =
          ref.read(alleycatCheckpointsProvider(widget.event.id)).asData?.value;
      if (cps == null || cps.isEmpty) return;
      _recenterSelected(cps[_selected.clamp(0, cps.length - 1)]);
    });
  }

  double? _distanceTo(AlleyCatCheckpoint cp) {
    final pos = _userPos;
    final loc = cp.location;
    if (pos == null || loc == null) return null;
    return Geolocator.distanceBetween(
        pos.latitude, pos.longitude, loc.latitude, loc.longitude);
  }

  bool _insideRadius(AlleyCatCheckpoint cp) {
    final d = _distanceTo(cp);
    return d != null && d <= cp.radiusM;
  }
}

// ── Primary CTA (Registrarme / Continuar / Volver) ───────────────────────────

class _PrimaryCta extends StatelessWidget {
  final AlleyCatRun? myRun;
  final AlleyCatEvent event;
  final Future<void> Function() onJoin;
  final Future<void> Function(AlleyCatRun) onResume;
  final AppLocalizations l10n;
  final HakuyColorScheme colors;
  final bool expanded;

  const _PrimaryCta({
    required this.myRun,
    required this.event,
    required this.onJoin,
    required this.onResume,
    required this.l10n,
    required this.colors,
    this.expanded = false,
  });

  @override
  Widget build(BuildContext context) {
    final run = myRun; // local alias — fields don't promote.
    final enabled = run != null || event.isLive;

    String label;
    VoidCallback? onTap;
    if (run != null && run.isActive && !event.isLive) {
      // [ALLC-026] The window closed mid-run — the rally is over; the rider
      // can only leave (their route is handled from the run screen).
      label = l10n.alleycatGoHome;
      onTap = () => Navigator.of(context).pop();
    } else if (run != null && run.isActive) {
      label = l10n.alleycatContinue;
      onTap = () => onResume(run);
    } else if (run != null) {
      label = l10n.alleycatGoHome;
      onTap = () => Navigator.of(context).pop();
    } else if (event.isLive) {
      label = l10n.alleycatJoin;
      onTap = onJoin;
    } else {
      label = event.status == 'finished'
          ? l10n.alleycatFinished
          : l10n.alleycatNotOpen;
    }

    final content = Container(
      padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md, vertical: AppSpacing.sm),
      decoration: BoxDecoration(
        color:
            enabled ? colors.accent : colors.textMuted.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      child: Text(
        label,
        maxLines: 1,
        style: AppTypography.labelMedium(
            enabled ? HakuyColors.darkPrimary : colors.surface),
      ),
    );

    if (!enabled) return content;

    return GestureDetector(onTap: onTap, child: content);
  }
}

// ── Station carousel card ────────────────────────────────────────────────────
// [ALLC-020] Card layout: top placeholder image area (real photo later) and a
// footer with the name + live distance on the left and the checkpoint's letter
// (start/finish: flag only) big and right-aligned. A visited card greys out and
// stamps its check-in over the image area with the time below the check.

class _StationCard extends StatelessWidget {
  final AlleyCatCheckpoint checkpoint;
  final String letter;
  final double? distanceM;
  final bool insideRadius;
  final bool isVisited;
  final DateTime? visitedAt;
  final AppLocalizations l10n;
  final HakuyColorScheme colors;

  const _StationCard({
    required this.checkpoint,
    required this.letter,
    required this.distanceM,
    required this.insideRadius,
    required this.isVisited,
    required this.visitedAt,
    required this.l10n,
    required this.colors,
  });

  @override
  Widget build(BuildContext context) {
    final cp = checkpoint;
    final visited = isVisited;
    final muted = colors.textMuted;
    final primary = colors.primary;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs + 2),
      child: PremiumCard(
        padding: EdgeInsets.zero,
        borderRadius: AppRadius.xl,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.xl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Placeholder image area (real image comes later).
              Expanded(
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: visited
                              ? [
                                  muted.withValues(alpha: 0.22),
                                  muted.withValues(alpha: 0.05),
                                ]
                              : [
                                  colors.accent.withValues(alpha: 0.25),
                                  colors.accent.withValues(alpha: 0.05),
                                ],
                        ),
                      ),
                    ),
                    // Visited stamp: check + check-in time over the image.
                    if (visited && visitedAt != null)
                      Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: colors.accent,
                                border: Border.all(
                                    color: HakuyColors.darkPrimary, width: 2),
                              ),
                              child: Icon(Icons.check,
                                  size: 24, color: HakuyColors.darkPrimary),
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            Text(_formatStampTime(visitedAt!),
                                style: AppTypography.labelSmall(primary)),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                    AppSpacing.md, AppSpacing.sm, AppSpacing.md, AppSpacing.sm),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(cp.name,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: AppTypography.bodyMedium(
                                        visited ? muted : primary)),
                              ),
                              if (cp.isStart)
                                Text(l10n.alleycatInicioMeta,
                                    style: AppTypography.labelSmall(muted)),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          _DistanceRow(
                            distanceM: distanceM,
                            insideRadius: insideRadius,
                            isVisited: visited,
                            colors: colors,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    // Big letter (or the start flag) — matches the map marker.
                    if (cp.isStart || letter.isNotEmpty)
                      Text(
                        cp.isStart ? '⚑' : letter,
                        style: TextStyle(
                          fontSize: 36,
                          height: 1.0,
                          fontWeight: FontWeight.w800,
                          color: visited
                              ? muted.withValues(alpha: 0.7)
                              : primary.withValues(alpha: 0.7),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DistanceRow extends StatelessWidget {
  final double? distanceM;
  final bool insideRadius;
  final bool isVisited;
  final HakuyColorScheme colors;

  const _DistanceRow({
    required this.distanceM,
    required this.insideRadius,
    required this.isVisited,
    required this.colors,
  });

  @override
  Widget build(BuildContext context) {
    final String text;
    if (distanceM == null) {
      text = '—';
    } else if (insideRadius) {
      text = '★';
    } else if (distanceM! < 1000) {
      text = '${distanceM!.round()} m';
    } else {
      text = '${(distanceM! / 1000).toStringAsFixed(2)} km';
    }
    final color = insideRadius && !isVisited ? colors.accent : colors.textMuted;
    return Row(
      children: [
        Icon(Icons.near_me, size: 14, color: color),
        const SizedBox(width: AppSpacing.xs),
        Text(text, style: AppTypography.labelMedium(color)),
      ],
    );
  }
}

// ── Rider (current location) marker ───────────────────────────────────────────

class _RiderMarker extends StatelessWidget {
  final HakuyColorScheme colors;
  const _RiderMarker({required this.colors});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: colors.accent.withValues(alpha: 0.18),
        border: Border.all(color: colors.accent.withValues(alpha: 0.45)),
      ),
      child: Center(
        child: Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: colors.accent,
            border: Border.all(color: HakuyColors.darkPrimary, width: 2.5),
            boxShadow: [
              BoxShadow(
                color: colors.accent.withValues(alpha: 0.5),
                blurRadius: 10,
                spreadRadius: 1,
              ),
            ],
          ),
          child: const Icon(Icons.directions_bike,
              size: 24, color: HakuyColors.darkPrimary),
        ),
      ),
    );
  }
}

// ── Map checkpoint marker ─────────────────────────────────────────────────────

class _CheckpointMapMarker extends StatelessWidget {
  final String letter; // '' means the start/finish (no letter).
  final bool isStart;
  final bool isVisited;
  final bool isSelected;
  final VoidCallback onTap;

  const _CheckpointMapMarker({
    required this.letter,
    required this.isStart,
    required this.isVisited,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.hakuyColors;
    final bg = isVisited
        ? colors.accent
        : isStart
            ? HakuyColors.prismaLegendary
            : colors.primary;
    final label = isVisited
        ? '✓'
        : isStart
            ? '⚑'
            : letter;
    // Only the letter (or flag) is drawn, centered exactly on the point.
    // Unvisited stations match the bike-marker badge size; visited stations
    // shrink to the compact size.
    final size = isVisited ? 34.0 : 42.0;
    final fontSize = isVisited ? 16.0 : 19.0;

    return GestureDetector(
      onTap: onTap,
      child: Center(
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: bg.withValues(alpha: isVisited ? 1 : 0.9),
            shape: BoxShape.circle,
            border: Border.all(
              color: HakuyColors.darkPrimary,
              width: isSelected ? 3 : 2,
            ),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: bg.withValues(alpha: 0.6),
                      blurRadius: 12,
                      spreadRadius: 2,
                    ),
                  ]
                : null,
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: HakuyColors.darkPrimary,
                fontWeight: FontWeight.bold,
                fontSize: fontSize,
                height: 1,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ── Small chrome ─────────────────────────────────────────────────────────────

class _RoundHeaderButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _RoundHeaderButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = context.hakuyColors;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: colors.surface.withValues(alpha: 0.9),
          shape: BoxShape.circle,
          border: Border.all(color: colors.textMuted.withValues(alpha: 0.2)),
        ),
        child: Icon(icon, color: colors.primary, size: 22),
      ),
    );
  }
}

class _DragHandle extends StatelessWidget {
  final HakuyColorScheme colors;
  const _DragHandle({required this.colors});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 5,
      decoration: BoxDecoration(
        color: colors.textMuted.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(AppRadius.sm),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  final AlleyCatEvent event;
  const _StatusChip({required this.event});

  @override
  Widget build(BuildContext context) {
    final colors = context.hakuyColors;
    final l10n = AppLocalizations.of(context);
    final live = event.isLive;
    final label = live
        ? l10n.alleycatLive
        : event.status == 'draft'
            ? l10n.alleycatNotOpen
            : l10n.alleycatFinished;
    final color = live ? colors.accent : colors.textMuted;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(AppRadius.sm),
      ),
      child: Text(label, style: AppTypography.labelSmall(color)),
    );
  }
}

// ── Shared helpers ───────────────────────────────────────────────────────────

// [ALLC-020] Rally letter for the checkpoint at [index] of the (ordered)
// manifest [checkpoints]. Timed stations are lettered A, B, C… in route order;
// the start/finish checkpoint has no letter (it is flagged only).
String _stationBadge(List<AlleyCatCheckpoint> checkpoints, int index) {
  if (index < 0 || index >= checkpoints.length) return '';
  if (checkpoints[index].isStart) return '';
  var stationsBefore = 0;
  for (var k = 0; k < index; k++) {
    if (!checkpoints[k].isStart) stationsBefore++;
  }
  return stationsBefore >= 26 ? '' : String.fromCharCode(0x41 + stationsBefore);
}

// Compact local "MM/dd HH:mm" — same style the home cards use for windows.
String _formatStampTime(DateTime dt) {
  final l = dt.toLocal();
  String p(int v) => v.toString().padLeft(2, '0');
  return '${p(l.month)}/${p(l.day)} ${p(l.hour)}:${p(l.minute)}';
}
