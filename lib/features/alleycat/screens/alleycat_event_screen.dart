import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vector_map_tiles/vector_map_tiles.dart';
import 'package:vector_map_tiles_pmtiles/vector_map_tiles_pmtiles.dart';

import 'package:hakuy/generated/l10n/app_localizations.dart';
import 'package:hakuy/core/constants/app_constants.dart';
import 'package:hakuy/core/constants/shared_prefs_keys.dart';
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
import '../../../shared/services/location_permission_service.dart';
import '../../../shared/services/retry_vector_tile_provider.dart';
import '../../../shared/widgets/premium_card.dart';
import '../providers/alleycat_providers.dart';
import '../providers/alleycat_run_provider.dart';
import '../widgets/alleycat_bolt.dart';
import 'alleycat_run_screen.dart';

// [ALLC-020] AlleyCat event screen — a live map of the checkpoints over a
// hideable bottom panel. Collapsed it is a slim bar (handle + summary +
// Registrarme/Continuar). Tapping the handle slides it up to cover the bottom
// half of the screen, leaving the map visible on top and turning the panel
// into a horizontal carousel of station cards (placeholder image, name, live
// distance from the rider).
class AlleyCatEventScreen extends ConsumerStatefulWidget {
  final AlleyCatEvent event;
  const AlleyCatEventScreen({super.key, required this.event});

  @override
  ConsumerState<AlleyCatEventScreen> createState() =>
      _AlleyCatEventScreenState();
}

class _AlleyCatEventScreenState extends ConsumerState<AlleyCatEventScreen> {
  final _log = AppLogger('AlleyCatEvent');
  final _mapController = MapController();
  final _pageController = PageController(viewportFraction: 0.86);

  StreamSubscription<Position>? _posSub;
  LatLng? _userPos;
  double _userAccuracyM = -1;
  bool _locating = false;

  bool _expanded = false;
  int _selected = 0;
  bool _fitDone = false;
  bool _starting = false;

  // Panel height at layout time — used to fit the selected checkpoint + the
  // rider's dot into the map area that stays visible ABOVE the carousel.
  double _panelHeightPx = 0;

  Set<String> _visitedIds = {};
  String? _visitedForRunId;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _restoreCachedPosition();
      _initLocationStream();
    });
  }

  @override
  void dispose() {
    _posSub?.cancel();
    _pageController.dispose();
    _mapController.dispose();
    super.dispose();
  }

  // ── Location ────────────────────────────────────────────────────────────────

  Future<void> _restoreCachedPosition() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final lat = prefs.getDouble(SharedPrefsKeys.cachedLat);
      final lng = prefs.getDouble(SharedPrefsKeys.cachedLng);
      if (lat != null && lng != null && mounted) {
        setState(() => _userPos = LatLng(lat, lng));
      }
    } catch (_) {}
  }

  Future<void> _initLocationStream() async {
    try {
      final granted =
          await LocationPermissionService.ensureForegroundPermission();
      if (!mounted) return;
      if (!granted) return;
      _posSub?.cancel();
      _posSub = Geolocator.getPositionStream(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          distanceFilter: 3,
        ),
      ).listen(
        (pos) {
          if (!mounted) return;
          setState(() {
            _userPos = LatLng(pos.latitude, pos.longitude);
            _userAccuracyM = pos.accuracy;
          });
        },
        onError: (Object e) {
          _log.warn('event map position stream error', e);
        },
      );
    } catch (e) {
      // No location service in this environment (tests, missing plugin) — the
      // map still renders; distances just stay unknown until a fix arrives.
      _log.warn('event map location init failed', e);
    }
  }

  // One bounded one-shot GPS fix (fallback for the Register action when the
  // stream has not produced a position yet — emulators without a location set
  // will hit the 10 s timeout and we show a friendly message instead of
  // spinning forever).
  Future<Position?> _oneShotFix() async {
    if (_locating) return null;
    _locating = true;
    try {
      return await Geolocator.getCurrentPosition().timeout(
        const Duration(seconds: 10),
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
          .select(SupabaseSchema.colCheckpointId)
          .eq(SupabaseSchema.colRunId, runId)) as List<dynamic>?;
      final ids = <String>{
        for (final r in rows ?? [])
          if (r is Map<String, dynamic> &&
              r[SupabaseSchema.colCheckpointId] is String)
            r[SupabaseSchema.colCheckpointId] as String,
      };
      if (mounted) {
        setState(() {
          _visitedIds = ids;
          _visitedForRunId = runId;
        });
      }
    } catch (e, st) {
      _log.warn('load visits failed run=$runId', e, st);
    }
  }

  // ── Camera ──────────────────────────────────────────────────────────────────

  void _fitToEvent(List<AlleyCatCheckpoint> checkpoints) {
    if (_fitDone || checkpoints.isEmpty) return;
    final points = <LatLng>[
      for (final cp in checkpoints)
        if (cp.location != null) cp.location!,
    ];
    if (_userPos != null) points.add(_userPos!);
    if (points.isEmpty) return;
    _fitDone = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _mapController.fitCamera(
        CameraFit.bounds(
          bounds: LatLngBounds.fromPoints(points),
          // Clear the top HUD and leave room for the collapsed panel.
          padding:
              const EdgeInsets.fromLTRB(AppSpacing.lg, 150, AppSpacing.lg, 150),
        ),
      );
    });
  }

  // [ALLC-027] When a station card is selected (carousel swipe / tap / map
  // marker), reframe the camera so BOTH the rider's dot and the checkpoint are
  // visible, fitted inside the map area that stays above the expanded carousel
  // panel. The bottom padding equals the panel height, so CameraFit only has
  // the top visible half to work with.
  void _recenterSelected(AlleyCatCheckpoint cp) {
    final loc = cp.location;
    if (loc == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _panelHeightPx <= 0) return;
      final points = <LatLng>[
        if (_userPos != null) _userPos!,
        loc,
      ];
      try {
        _mapController.fitCamera(
          CameraFit.bounds(
            bounds: LatLngBounds.fromPoints(points),
            // Leave clear air above the top HUD ("AlleyCat… / En vivo") and a
            // comfortable gap above the carousel so markers never touch either.
            // Leave clear air above the top HUD ("AlleyCat… / En vivo") and a
            // comfortable gap above the carousel so markers never touch either.
            padding: EdgeInsets.fromLTRB(
                AppConstants.topHalfHUDMapFitHorizontal,
                AppConstants.topHalfHUDMapFitTop,
                AppConstants.topHalfHUDMapFitHorizontal,
                _panelHeightPx + AppConstants.topHalfHUDMapFitBottomExtra),
            maxZoom: AppConstants.topHalfHUDMapFitMaxZoom,
          ),
        );
      } catch (e) {
        _log.warn('reframe failed — falling back to plain center', e);
        _mapController.move(loc, 16);
      }
    });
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
            visited: _visitedIds,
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

    // Live-update the visited set when an active run loads/refreshes.
    ref.listen<AsyncValue<AlleyCatRun?>>(alleycatMyRunProvider(e.id),
        (prev, next) {
      final run = next.whenOrNull(data: (r) => r);
      if (run != null && run.isActive && run.runId != _visitedForRunId) {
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
                    width: 44,
                    height: 52,
                    child: _CheckpointMapMarker(
                      number: cp.isStart ? 0 : i,
                      isStart: cp.isStart,
                      isVisited: _visitedIds.contains(cp.id),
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
        // Rider position dot + accuracy halo.
        if (_userPos != null)
          MarkerLayer(
            markers: [
              Marker(
                point: _userPos!,
                width: _userAccuracyM > 0 ? _userAccuracyM * 2 : 64,
                height: _userAccuracyM > 0 ? _userAccuracyM * 2 : 64,
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: colors.accent.withValues(alpha: 0.15),
                    border:
                        Border.all(color: colors.accent.withValues(alpha: 0.4)),
                  ),
                  child: Center(
                    child: Container(
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: colors.accent,
                        border: Border.all(
                            color: HakuyColors.darkPrimary, width: 2),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
      ],
    );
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
                    '${l10n.alleycatStationsShort} ${_visitedIds.length}/${checkpoints.length}',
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
                    index: i,
                    total: checkpoints.length,
                    distanceM: _distanceTo(cp),
                    insideRadius: _insideRadius(cp),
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

class _StationCard extends StatelessWidget {
  final AlleyCatCheckpoint checkpoint;
  final int index;
  final int total;
  final double? distanceM;
  final bool insideRadius;
  final AppLocalizations l10n;
  final HakuyColorScheme colors;

  const _StationCard({
    required this.checkpoint,
    required this.index,
    required this.total,
    required this.distanceM,
    required this.insideRadius,
    required this.l10n,
    required this.colors,
  });

  @override
  Widget build(BuildContext context) {
    final cp = checkpoint;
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
              // Placeholder image area.
              Expanded(
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            colors.accent.withValues(alpha: 0.25),
                            colors.accent.withValues(alpha: 0.05),
                          ],
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.center,
                      child: Text(
                        cp.isStart ? '⚑' : '${index + 1}',
                        style: TextStyle(
                          fontSize: 64,
                          height: 1.0,
                          fontWeight: FontWeight.w800,
                          color: colors.surface.withValues(alpha: 0.5),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                    AppSpacing.md, AppSpacing.sm, AppSpacing.md, AppSpacing.sm),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(cp.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTypography.bodyMedium(colors.primary)),
                        ),
                        if (cp.isStart)
                          Text(l10n.alleycatInicioMeta,
                              style:
                                  AppTypography.labelSmall(colors.textMuted)),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    _DistanceRow(
                      distanceM: distanceM,
                      insideRadius: insideRadius,
                      colors: colors,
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
  final HakuyColorScheme colors;

  const _DistanceRow({
    required this.distanceM,
    required this.insideRadius,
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
    return Row(
      children: [
        Icon(Icons.near_me,
            size: 14, color: insideRadius ? colors.accent : colors.textMuted),
        const SizedBox(width: AppSpacing.xs),
        Text(text,
            style: AppTypography.labelMedium(
                insideRadius ? colors.accent : colors.textMuted)),
      ],
    );
  }
}

// ── Map checkpoint marker ─────────────────────────────────────────────────────

class _CheckpointMapMarker extends StatelessWidget {
  final int number; // 0 means start.
  final bool isStart;
  final bool isVisited;
  final bool isSelected;
  final VoidCallback onTap;

  const _CheckpointMapMarker({
    required this.number,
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
    final label = isStart
        ? 'S'
        : isVisited
            ? '✓'
            : '$number';

    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            width: isSelected ? 34 : 28,
            height: isSelected ? 34 : 28,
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
                          spreadRadius: 2)
                    ]
                  : null,
            ),
            child: Center(
              child: Text(label,
                  style: TextStyle(
                    color: HakuyColors.darkPrimary,
                    fontWeight: FontWeight.bold,
                    fontSize: isSelected ? 14 : 12,
                    height: 1,
                  )),
            ),
          ),
          Container(
            width: 7,
            height: 7,
            decoration: BoxDecoration(
              color: bg,
              shape: BoxShape.circle,
            ),
          ),
        ],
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
