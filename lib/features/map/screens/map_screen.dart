import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart' show Ticker;
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vector_map_tiles/vector_map_tiles.dart';
import 'package:vector_map_tiles_pmtiles/vector_map_tiles_pmtiles.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'package:hakuy/generated/l10n/app_localizations.dart';
import '../../../shared/models/pit_stop.dart';
import '../../../shared/models/prisma_item.dart';
import '../../../shared/models/prisma_cooldown.dart';
import '../../../shared/models/public_trail_segment.dart';
import '../../../shared/models/track_point.dart';
import '../../../shared/services/tracking_secure_store.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/router/app_router.dart';
import '../../../core/extensions/hakuy_theme_context.dart';
import '../../../core/design_tokens/app_spacing.dart';
import '../../../core/design_tokens/app_radius.dart';
import '../../../core/design_tokens/app_durations.dart';
import '../../../core/design_tokens/app_icons.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme_extension.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../core/utils/app_logger.dart';
import '../../tracking/engine/tracking_engine.dart';
import '../../tracking/providers/recovery_provider.dart';
import '../../profile/providers/profile_provider.dart';
import '../../../shared/models/app_role.dart';
import '../../alleycat/map/alleycat_map_mode.dart';
import '../../alleycat/providers/alleycat_mode_provider.dart';
import '../../alleycat/providers/alleycat_providers.dart';
import '../../alleycat/providers/alleycat_run_provider.dart';
import '../../alleycat/providers/alleycat_staff_providers.dart';
import '../../alleycat/providers/roles_provider.dart';
import '../../alleycat/widgets/alleycat_entry.dart';
import '../tail/tail_painter.dart';
import '../tail/trail_style.dart';
import '../../settings/providers/tail_style_provider.dart';
import '../providers/map_data_provider.dart';
import '../../../shared/models/privacy_zone.dart';
import '../utils/privacy_zone_evaluator.dart';
import '../../settings/providers/privacy_zone_provider.dart';
import '../providers/seed_provider.dart';
import '../../../shared/services/location_permission_service.dart';
import '../../../shared/services/live_position_provider.dart';
import '../../../shared/services/location_integrity_service.dart';
import '../../../shared/services/qallariy_tiles.dart';
import '../../../shared/services/retry_vector_tile_provider.dart';
import '../../../shared/utils/map_camera_animator.dart';
import '../../../shared/widgets/premium_card.dart';
import '../../../shared/widgets/hakuy_alert_dialog.dart';
import '../../../shared/widgets/hakuy_bottom_sheet.dart';
import '../../../shared/widgets/hakuy_loading_overlay.dart';

final _log = AppLogger('MapScreen');

// [ALLC-SHELL] Mode-transition motion for the map chrome (carousel, HUD,
// controls). Matched to the shell's NavBar choreography: 300 ms motions with a
// 50 ms overlap, so the carousel leads and the NavBar trails.
const _eventMotion = Duration(milliseconds: 300);

// [MAPS-001] MapScreen — main interactive map with prisma/pit-stop markers, trail overlay, cooldowns, and shard counter.
class MapScreen extends ConsumerStatefulWidget {
  const MapScreen({super.key});

  @override
  ConsumerState<MapScreen> createState() => _MapScreenState();
}

// [MAPS-002] _MapScreenState — manages GPS position, proximity checks, prisma collection, and map follow mode.
class _MapScreenState extends ConsumerState<MapScreen>
    with TickerProviderStateMixin, EventMapMode<MapScreen> {
  final _mapController = MapController();
  MapCameraAnimator? _cameraAnimInstance;

  MapCameraAnimator get _cameraAnim =>
      _cameraAnimInstance ??=
          MapCameraAnimator(vsync: this, controller: _mapController);

  // [ALLC-SHELL] Host contract for the AlleyCat rally surface.
  @override
  MapController get alleyCatMapController => _mapController;

  @override
  MapCameraAnimator get alleyCatCameraAnim => _cameraAnim;
  bool _followUser = true;
  LatLng? _gpsPosition;
  LatLng? _lastMovedToPosition;

  // Tracks prisma IDs currently playing the coin-flip collect animation
  final Set<String> _collectingPrismaIds = {};
  bool _shownSeedError = false;

  // [MAPS-DEBUG] Instance identity + a single, reused tile provider. Rebuilding
  // the provider every build made flutter_map discard and re-fetch every tile.
  late final String _mapInstanceId;
  RetryVectorTileProvider? _tileProvider;
  String? _lastLoggedTheme;
  bool? _lastLoggedMode;

  // [ALLC-SHELL] True for one transition window after AlleyCat mode starts, so
  // the rally chrome can wait for the NavBar to finish leaving before it rises.
  bool _modeEntering = false;
  Timer? _modeEnterTimer;
  ProviderSubscription<EventModeState>? _eventModeSub;

  // [ALLC-024] Entry-decision inputs. `userRolesProvider` and
  // `myStaffEventsProvider` are autoDispose, so the map holds listeners to keep
  // them warm — tapping the cat must not cold-fetch the count. The overlay only
  // appears when a cold tap actually has to await.
  ProviderSubscription<AsyncValue<Set<AppRole>>>? _rolesSub;
  ProviderSubscription<AsyncValue<List<AlleyCatStaffEventEntry>>>? _staffSub;
  bool _alleyCatEntryResolving = false;

  // [TAIL-001] Animation clock for the self-animating tail styles (pulse). The
  // elapsed time is fed to TailPainter; the free fire and saber styles are
  // static and need no ticker, so it is only started when pulse is selected.
  Ticker? _tailTicker;
  double _tailSeconds = 0;

  @override
  void initState() {
    super.initState();
    _mapInstanceId = identityHashCode(this).toRadixString(16);
    _log.info('MapScreen[$_mapInstanceId] initState — a new map instance exists');
    alleyCatInit();
    _syncTailTicker();
    // [ALLC-SHELL] Sequencing: on entry the NavBar leaves over the first
    // motion, so the rally chrome holds one motion before rising; on exit the
    // chrome leaves immediately and the NavBar follows after.
    _eventModeSub = ref.listenManual<EventModeState>(eventModeProvider, (prev, next) {
      final was = prev?.active ?? false;
      final now = next.active;
      if (!was && now) {
        _modeEnterTimer?.cancel();
        _modeEntering = true;
        // Keep the flag for the whole two-motion window (NavBar out, chrome in)
        // so the chrome's timing config never changes mid-animation.
        _modeEnterTimer = Timer(_eventMotion * 2, () {
          if (mounted) setState(() => _modeEntering = false);
        });
      } else if (was && !now) {
        _modeEnterTimer?.cancel();
        _modeEntering = false;
      }
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _log.info('MapScreen[$_mapInstanceId] postFrameCallback: refreshing cooldowns');
      ref.read(mapDataProvider.notifier).fetchCooldowns();
      ref.invalidate(profileProvider);
      _checkRecovery();
      // [ALLC-024] Warm the AlleyCat entry decision inputs: events (keep-alive)
      // plus roles/staff (autoDispose) so a lone event can be entered directly
      // without a cold fetch on the tap.
      ref.read(alleycatEventsProvider.future).ignore();
      _rolesSub = ref.listenManual(userRolesProvider, (_, _) {});
      _staffSub = ref.listenManual(myStaffEventsProvider, (_, _) {});
    });
  }

  // [LIVE-001] React to the shared live position: run the prisma/trail/
  // proximity side effects the old per-screen GPS stream used to run. The
  // camera follow uses the (cheap) build-time mirror instead.
  void _handleLiveFix(LatLng latLng) {
    final seed = ref.read(dailySeedProvider).whenOrNull(data: (s) => s);
    if (seed != null) {
      ref.read(mapDataProvider.notifier).refreshPrismasIfNeeded(latLng, seed);
    } else {
      _log.info('live position: seed not loaded yet, skipping prisma refresh');
    }
    ref.read(mapDataProvider.notifier).refreshPublicTrailsIfNeeded();
    _checkProximity(latLng);
  }

  // Current camera zoom (fallback when the map isn't laid out yet) — used so
  // follow pans without resetting the zoom the user chose.
  double _mapCurrentZoom() {
    try {
      final z = _mapController.camera.zoom;
      if (z >= 3 && z <= AppConstants.topHalfHUDMapFitMaxZoom) return z;
    } catch (_) {}
    return AppConstants.defaultMapZoom;
  }

  void _showSeedErrorDialog() {
    final l10n = AppLocalizations.of(context);
    HakuyAlertDialog.show(
      context,
      title: l10n.seedErrorTitle,
      message: l10n.seedErrorMessage,
      confirmText: l10n.understood,
    );
  }

  // [MAPS-022] _checkRecovery — on mount, prompts the user to continue or discard a tracking session that was in progress when the app was last closed.
  void _checkRecovery() {
    final recoveryId = ref.read(pendingRecoveryRideIdProvider);
    if (recoveryId == null) return;

    // [ALLC-036] An open rally run always auto-continues: no Continue/Discard
    // prompt, and the rider stays on the home map (the rally surface is opened
    // manually). The engine hydrates the persisted points, like Continue does.
    if (recoveryId == 'recovery_event') {
      ref.read(pendingRecoveryRideIdProvider.notifier).clear();
      _autoResumeEventRide();
      return;
    }

    final bool wasPaused = recoveryId == 'recovery_paused';
    ref.read(pendingRecoveryRideIdProvider.notifier).clear();

    final l10n = AppLocalizations.of(context);

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        backgroundColor: context.hakuyColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.xl)),
        title: Text(wasPaused ? l10n.recoveryPaused : l10n.recoveryInProgress,
          style: AppTypography.headlineSmall(context.hakuyColors.primary)),
        content: Text(wasPaused
            ? l10n.recoveryPausedMsg
            : l10n.recoveryInProgressMsg,
          style: AppTypography.bodyMedium(context.hakuyColors.textMuted)),
        actions: [
          TextButton(
            onPressed: () async {
              Navigator.of(ctx).pop();
              ref.read(pendingRecoveryRideIdProvider.notifier).clear();
              await TrackingSecureStore.clearAll();
              await TrackingPointStore.clearPoints();
            },
            child: Text(l10n.discard,
              style: AppTypography.labelMedium(HakuyColors.error)),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              if (mounted) context.push(Routes.tracking);
            },
            child: Text(l10n.continueAction,
              style: AppTypography.labelMedium(context.hakuyColors.accent)),
          ),
        ],
      ),
    );
  }

  // [ALLC-036] Resume a recovered rally ride silently. Mirrors the dialog's
  // Continue action (which relies on TrackingScreen.initState calling
  // startTracking) without navigating away from the map.
  void _autoResumeEventRide() {
    final status = ref.read(trackingProvider).whenOrNull(data: (s) => s.status);
    if (status != TrackingStatus.idle) return;
    _log.info('recovery_event — auto-resuming tracking');
    ref.read(trackingProvider.notifier).startTracking();
  }

  // [MAPS-004] _handleStartTracking — gates navigation to tracking behind background permission check.
  Future<void> _handleStartTracking() async {
    final perm = await Geolocator.checkPermission();

    if (perm == LocationPermission.always) {
      if (mounted) context.push(Routes.tracking);
      return;
    }

    if (perm == LocationPermission.denied ||
        perm == LocationPermission.deniedForever) {
      if (mounted) _showLocationDeniedDialog();
      return;
    }

    final upgraded =
        await LocationPermissionService.ensureBackgroundPermission();
    if (!mounted) return;

    if (upgraded) {
      context.push(Routes.tracking);
    } else {
      _showBackgroundUpgradeDialog();
    }
  }

  void _showLocationDeniedDialog() {
    final l10n = AppLocalizations.of(context);
    HakuyAlertDialog.show(
      context,
      title: l10n.locationRequiredTitle,
      message: l10n.locationRequiredMsg,
      cancelText: l10n.cancel,
      confirmText: l10n.openSettings,
      onConfirmAction: () => Geolocator.openLocationSettings(),
    );
  }

  void _showBackgroundUpgradeDialog() {
    final l10n = AppLocalizations.of(context);
    HakuyAlertDialog.show(
      context,
      title: l10n.backgroundLocationTitle,
      message: l10n.backgroundLocationMsg,
      cancelText: l10n.cancel,
      confirmText: l10n.openSettings,
      onConfirmAction: () => Geolocator.openLocationSettings(),
    );
  }

  // [ALLC-SHELL] Entry to the rally from the home map. A plain tracking ride
  // (not an AlleyCat run) must be wound down first — the rider is told to
  // finish, trash, or cancel it.
  Future<void> _handleAlleyCatEntry(AsyncValue<TrackingState> trackingState) async {
    final status = trackingState.whenOrNull(data: (s) => s.status) ??
        TrackingStatus.idle;
    final alleyRun = ref.read(alleycatRunProvider);
    if (status == TrackingStatus.active && alleyRun == null) {
      final l10n = AppLocalizations.of(context);
      await HakuyAlertDialog.show(
        context,
        title: l10n.alleycatRideActiveTitle,
        message: l10n.alleycatRideActiveMessage,
        confirmText: l10n.understood,
      );
      return;
    }
    if (!mounted) return;
    await openEventShell(
      context,
      ref,
      onResolving: (resolving) {
        if (!mounted) return;
        setState(() => _alleyCatEntryResolving = resolving);
      },
    );
  }

  // [MAPS-007] _checkProximity — iterates all prismas; triggers collection if within 50m and not on cooldown.
  void _checkProximity(LatLng userPos) {
    final data = ref.read(mapDataProvider).asData?.value;
    if (data == null) return;
    if (data.prismas.isNotEmpty) {
      _log.debug('_checkProximity — ${data.prismas.length} prismas, ${data.prismaCooldowns.length} cooldowns loaded');
      for (final p in data.prismas) {
        final cd = data.prismaCooldowns[p.id];
        final onCd = cd != null ? 'cooldown(expired=${cd.isExpired}, remaining=${cd.remaining.inMinutes}m)' : 'none';
        _log.debug('  prisma ${p.id.substring(0,8)} ${p.rarity} respawn=${p.respawnHours}h cooldown=$onCd');
      }
    }
    for (final prisma in data.prismas) {
      if (data.isPrismaOnCooldown(prisma.id)) {
        _log.debug('  ⏭ skip ${prisma.rarity}: on cooldown');
        continue;
      }
      if (_collectingPrismaIds.contains(prisma.id)) {
        _log.debug('  ⏭ skip ${prisma.rarity}: already collecting');
        continue;
      }
      final location = prisma.location;
      if (location == null) {
        // [S-CQ-007] Never fabricate (0,0) — a null-location prisma cannot be
        // collected and must not fake a distance from the user.
        _log.warn('  ⏭ skip ${prisma.rarity} ${prisma.id.substring(0, 8)}: null location');
        continue;
      }
      final dist = Geolocator.distanceBetween(
        userPos.latitude,
        userPos.longitude,
        location.latitude,
        location.longitude,
      );
      _log.debug('  ${prisma.rarity} dist=${dist.toStringAsFixed(1)}m');
      if (dist <= AppConstants.prismaCollectRadiusMeters) {
        _triggerPrismaCollect(prisma.id, prisma.shardValue, prisma.respawnHours, rarity: prisma.rarity);
      }
    }
  }

  // [MAPS-008] _triggerPrismaCollect — persists collection immediately, plays coin-flip animation independently.
  void _triggerPrismaCollect(String prismaId, int shardValue, int respawnHours, {String rarity = 'bronce'}) {
    if (_collectingPrismaIds.contains(prismaId)) return;
    // Redundant guard: provider cooldown may already be registered
    final mapData = ref.read(mapDataProvider).asData?.value;
    if (mapData == null || mapData.isPrismaOnCooldown(prismaId)) {
      _log.warn('⚠️ _triggerPrismaCollect BLOCKED: cooldown guard');
      return;
    }
    _log.info('🔄 _triggerPrismaCollect $prismaId ($shardValue shards, ${respawnHours}h respawn)');
    setState(() => _collectingPrismaIds.add(prismaId));

    // Persist immediately — do not couple to animation
    ref.read(mapDataProvider.notifier).collectPrisma(prismaId, shardValue, respawnHours, rarity: rarity)
        .then((newTotal) {
      // [S-CQ-009] The RPC's new_total is authoritative — the DB already
      // committed the increment, so apply it directly instead of re-incrementing.
      if (newTotal != null) {
        ref.read(profileProvider.notifier).applyShardTotal(newTotal);
      }
    });

    // Coin-flip animation runs independently for ~1.2s
    Future.delayed(const Duration(milliseconds: 1200), () {
      if (mounted) {
        _log.info('🏁 collection animation done, clearing _collectingPrismaIds for $prismaId');
        setState(() => _collectingPrismaIds.remove(prismaId));
      }
    });
  }

  // [MAPS-009] _prismaDisplayName — maps rarity code to Spanish display name.
  String _prismaDisplayName(String rarity, AppLocalizations l10n) {
    switch (rarity) {
      case 'oro':    return l10n.prismaGold;
      case 'plata':  return l10n.prismaSilver;
      case 'bronce': return l10n.prismaBronze;
      default:       return rarity.toUpperCase();
    }
  }

  // [MAPS-010] _showPrismaSheet — shows a bottom sheet with prisma details, distance, and cooldown status.
  void _showPrismaSheet(PrismaItem prisma, {PrismaCooldown? cooldown, required double distanceM}) {
    final colors = context.hakuyColors;
    final text   = colors.primary;
    final muted  = colors.textMuted;
    final isLocked = cooldown != null && !cooldown.isExpired;
    final l10n = AppLocalizations.of(context);

    HakuyBottomSheet.show(
      context,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _PrismaMarker(rarity: prisma.rarity, isGhosted: isLocked),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Prisma ${_prismaDisplayName(prisma.rarity, l10n)}', style: AppTypography.headlineSmall(text)),
                      Text(
                        isLocked ? l10n.prismaCollected : l10n.prismaAvailable,
                        style: AppTypography.bodySmall(muted),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Text(l10n.distanceLabel, style: AppTypography.labelLarge(muted)),
            const SizedBox(height: AppSpacing.xs),
            Text(
              distanceM >= 1000
                  ? '${(distanceM / 1000).toStringAsFixed(2)} km'
                  : '${distanceM.toStringAsFixed(0)} m',
              style: AppTypography.headlineLarge(text),
            ),
            if (isLocked) ...[
              const SizedBox(height: AppSpacing.md),
              Text(l10n.availableIn, style: AppTypography.labelLarge(muted)),
              const SizedBox(height: AppSpacing.xs),
              Text(
                () {
                  final hrs = cooldown.remaining.inHours;
                  final mins = cooldown.remaining.inMinutes.remainder(60);
                  return hrs > 0 ? '${hrs}h ${mins}m' : '${mins}m';
                }(),
                style: AppTypography.headlineLarge(text),
              ),
            ],
            const SizedBox(height: AppSpacing.sm),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _log.info('MapScreen[$_mapInstanceId] dispose');
    _modeEnterTimer?.cancel();
    _eventModeSub?.close();
    _rolesSub?.close();
    _staffSub?.close();
    _tailTicker?.dispose();
    alleyCatDispose();
    _cameraAnimInstance?.dispose();
    _mapController.dispose();
    super.dispose();
  }

  // [TAIL-001] Start the tail clock only for a self-animating style; stop it
  // otherwise so a static style costs no frames. Idempotent per style.
  void _syncTailTicker() {
    final animates = TailMath.isAnimated(ref.read(effectiveTailStyleProvider));
    if (animates && _tailTicker == null) {
      _tailTicker = createTicker((elapsed) {
        if (!mounted) return;
        setState(() {
          _tailSeconds = elapsed.inMilliseconds / 1000.0;
        });
      })
        ..start();
    } else if (!animates && _tailTicker != null) {
      _tailTicker!.dispose();
      _tailTicker = null;
      _tailSeconds = 0;
    }
  }

  // [MAPS-011] _onMapEvent — disables follow-user mode on manual pan.
  void _onMapEvent(MapEvent event) {
    // [ALLC-SHELL] In AlleyCat mode the rally camera modes own panning.
    alleyCatOnMapEvent(event);
    if (alleyCatActive) return;
    if (event is MapEventMove && event.source != MapEventSource.mapController) {
      setState(() => _followUser = false);
    }
  }

  // [MAPS-012] _showPitStopSheet — shows pit-stop details in a bottom sheet.
  void _showPitStopSheet(PitStop pit) {
    final colors = context.hakuyColors;
    final text   = colors.primary;
    final muted  = colors.textMuted;
    final accent = colors.accent;
    final l10n = AppLocalizations.of(context);

    HakuyBottomSheet.show(
      context,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    pit.type == 'ranked' ? Icons.emoji_events : Icons.local_cafe,
                    color: accent,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(pit.name, style: AppTypography.headlineSmall(text)),
                      Text(
                        pit.type == 'ranked' ? l10n.pitStopCompetitive : l10n.pitStopCasual,
                        style: AppTypography.bodySmall(muted),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            if (pit.challengeDescription != null) ...[
              Text(l10n.challengeLabel, style: AppTypography.labelLarge(accent)),
              const SizedBox(height: AppSpacing.xs),
              Text(pit.challengeDescription!, style: AppTypography.bodyMedium(text)),
              const SizedBox(height: AppSpacing.md),
            ],
            Text(l10n.radiusLabel('${pit.radiusM.toInt()}'), style: AppTypography.bodySmall(muted)),
            const SizedBox(height: AppSpacing.sm),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(dailySeedProvider, (prev, next) {
      if (next is AsyncData && next.value != null && _gpsPosition != null && mounted) {
        ref.read(mapDataProvider.notifier).refreshPrismasIfNeeded(_gpsPosition!, next.value!);
      } else if (next is AsyncData && next.value != null && _gpsPosition == null) {
        // Seed resolved before position was available — _generatePrismasIfReady
        // or the GPS stream will catch it.
      }
      if (next is AsyncError && mounted && !_shownSeedError) {
        _shownSeedError = true;
        _showSeedErrorDialog();
      }
    });

    // [ALLC-SHELL] Mirror the AlleyCat rally surface (checkpoint layers, camera
    // modes, run lifecycle) when a rally is active. The map owns the only
    // FlutterMap; the mode mixin contributes layers and chrome.
    try {
      alleyCatBuild(context);
    } catch (e, st) {
      // Never let the rally overlay take down the home map.
      _log.error('MapScreen[$_mapInstanceId] alleyCatBuild failed', e, st);
    }
    final alleyCatState = ref.watch(eventModeProvider);
    final alleyCatOn = alleyCatState.active;
    // Resolve-only gate: keep the cat entry hidden until the event list is
    // known. Reading `.value` alone treated the loading state as "not empty",
    // so the button flashed for a frame on accounts with zero AlleyCats.
    // Loading and error both stay hidden.
    final alleyCatEvents = ref.watch(alleycatEventsProvider);
    final showAlleyCatEntry =
        alleyCatEvents.hasValue && (alleyCatEvents.value?.isNotEmpty ?? false);
    final alleyCatEvent = alleyCatState.event;

    // [ALLC-SHELL] Strictly sequential hand-off: on entry the NavBar clears
    // the bottom edge first and the rally chrome then rises from it (held back
    // one motion via [_modeEntering]); on exit the chrome leaves first and the
    // NavBar follows. The two never animate at the same time.
    final reduceMotion = MediaQuery.of(context).disableAnimations;
    final transitionMotion = reduceMotion
        ? Duration.zero
        : (_modeEntering ? _eventMotion * 2 : _eventMotion);
    final transitionCurve = (_modeEntering && !reduceMotion)
        ? const Interval(0.5, 1.0, curve: Curves.easeOutCubic)
        : Curves.easeOutCubic;
    final transitionFade = reduceMotion ? Duration.zero : _eventMotion;
    final transitionFadeDelay =
        (_modeEntering && !reduceMotion) ? _eventMotion : Duration.zero;

    final themeAsync    = ref.watch(themeProvider);
    final trackingState = ref.watch(trackingProvider);
    final mapDataState  = ref.watch(mapDataProvider);
    final themeData     = Theme.of(context);
    final ext           = themeData.extension<HakuyThemeExtension>()!;
    final isDark        = themeData.brightness == Brightness.dark;
    final isBeast       = ext.isBeastMode;
    final tailStyle     = ref.watch(effectiveTailStyleProvider);
    final colors        = context.hakuyColors;
    final l10n = AppLocalizations.of(context);

    // Keep the tail clock in step with the selected style (pulse animates).
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _syncTailTicker();
    });

    // [LIVE-001] Mirror the app-wide live position (single shared GPS stream —
    // this screen no longer opens its own). Side effects run after the frame.
    final liveFix = ref.watch(livePositionProvider);

    // [ALLC-SEC-001] Keep the device-integrity probe warm app-wide so mock GPS
    // is detected (and latched) even before the rider opens an AlleyCat event.
    ref.watch(locationIntegrityProvider);
    if (liveFix != null) {
      final liveLatLng = LatLng(liveFix.latitude, liveFix.longitude);
      final current = _gpsPosition;
      final moved = current == null ||
          Geolocator.distanceBetween(
            current.latitude,
            current.longitude,
            liveLatLng.latitude,
            liveLatLng.longitude,
          ) >= 1.0;
      if (moved) {
        _gpsPosition = liveLatLng;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) _handleLiveFix(liveLatLng);
        });
      }
    }

    // Real user coordinates only — null when no GPS permission or no fix.
    final trackingPoints = trackingState.whenOrNull(data: (s) => s.points) ?? <dynamic>[];
    final LatLng? realUserLatLng = trackingPoints.isNotEmpty
        ? LatLng(trackingPoints.last.latitude, trackingPoints.last.longitude)
        : _gpsPosition;

    final profileAsync = ref.watch(profileProvider);
    final prismaShards = profileAsync.whenOrNull(data: (d) => d.profile.prismaShards) ?? 0;

    if (!alleyCatOn && _followUser && realUserLatLng != null) {
      // Only move map if position changed by meaningful threshold to avoid
      // registering post-frame callbacks on every rebuild
      final lastMoved = _lastMovedToPosition;
      if (lastMoved == null ||
          Geolocator.distanceBetween(
            lastMoved.latitude, lastMoved.longitude,
            realUserLatLng.latitude, realUserLatLng.longitude,
          ) >= 5.0) {
        _lastMovedToPosition = realUserLatLng;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          // Follow pans to the rider but keeps the user's current zoom —
          // position updates never reset the zoom.
          _cameraAnim.animateTo(
            realUserLatLng,
            _mapCurrentZoom(),
            duration: const Duration(milliseconds: 400),
          );
        });
      }
    }

    final mapTheme = isDark ? ProtomapsThemes.darkV4() : ProtomapsThemes.lightV4();
    final resolvedTheme = mapTheme.copyWith(id: isDark ? 'dark_v4' : 'light_v4');
    // [MAPS-DEBUG] One provider per map instance — recreating it every build
    // made flutter_map throw away every loaded tile and re-fetch the world.
    final tileProvider = _tileProvider ??= qallariyTileProvider();
    final themeName = themeAsync.whenOrNull(data: (t) => t.effectiveTheme.name) ?? 'light';
    if (_lastLoggedTheme != themeName) {
      _log.info('MapScreen[$_mapInstanceId] theme -> $themeName (layer key reset)');
      _lastLoggedTheme = themeName;
    }
    if (_lastLoggedMode != alleyCatOn) {
      _lastLoggedMode = alleyCatOn;
      _log.info('MapScreen[$_mapInstanceId] event-mode -> $alleyCatOn event=${alleyCatEvent?.id} provider=${identityHashCode(tileProvider)}');
    }

    final mapCenter = realUserLatLng ?? const LatLng(AppConstants.defaultLatitude, AppConstants.defaultLongitude);

    // Concentric radius circle colors — white/golden light, black/red dark
    final radiusFillOuter = colors.surface.withValues(alpha: 0.22);
    final radiusStrokeOuter = colors.accent.withValues(alpha: 0.55);
    final radiusFillInner = colors.surface.withValues(alpha: 0.28);
    final radiusStrokeInner = colors.accent.withValues(alpha: 0.75);

    // [E2EE-D4] Privacy zones are evaluated on device — the server never learns
    // a zone's location/radius. Filter the viewer's own active zones out of the
    // public trail polylines before drawing.
    final privacyZones = ref.watch(privacyZoneProvider).asData?.value ?? const <PrivacyZone>[];
    final zoneEvaluator = PrivacyZoneEvaluator(zones: privacyZones);

    // Build public trail polylines (group by ride_id)
    final publicTrailPolylines = _buildPublicTrailPolylines(
      mapDataState.whenOrNull(data: (d) => d.publicTrails) ?? [], ext, zoneEvaluator);

    // Build pit stop markers — [S-CQ-007] skip pit stops with null locations.
    final pitStopMarkers = (mapDataState.whenOrNull(data: (d) => d.pitStops) ?? [])
        .where((p) => p.location != null)
        .map((p) => Marker(
      point: p.location!,
      width: 40,
      height: 48,
      rotate: true,
      child: _PitStopMarker(
        type: p.type,
        name: p.name,
        onTap: () => _showPitStopSheet(p),
      ),
    )).toList();

    // Build prisma markers (normal + ghosted/cooldown) — [S-CQ-007] skip null locations.
    final prismaMarkers = (mapDataState.whenOrNull(data: (d) => d.prismas) ?? [])
        .where((p) => p.location != null)
        .map((p) {
      final location = p.location!;
      final isOnCooldown = mapDataState.whenOrNull(data: (d) => d.isPrismaOnCooldown(p.id)) ?? false;
      final isCollecting = _collectingPrismaIds.contains(p.id);
      final dist = realUserLatLng != null
          ? Geolocator.distanceBetween(
              realUserLatLng.latitude,
              realUserLatLng.longitude,
              location.latitude,
              location.longitude,
            )
          : 0.0;
      return Marker(
        point: location,
        width: alleyCatOn ? 18 : 36,
        height: alleyCatOn ? 18 : 36,
        rotate: true,
        child: _PrismaMarker(
          rarity: p.rarity,
          isGhosted: isOnCooldown && !isCollecting,
          isCollecting: isCollecting,
          // [ALLC-SHELL] Shard markers halve while a rally is active so the
          // checkpoint stations stay dominant.
          compact: alleyCatOn,
          onTap: () {
            final cd = mapDataState.whenOrNull(data: (d) => d.getPrismaCooldown(p.id));
            _showPrismaSheet(p, cooldown: cd, distanceM: dist);
          },
        ),
      );
    }).toList();

    return Scaffold(
      body: Stack(
        children: [
          // ── Base Map ───────────────────────────────────────
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: mapCenter,
              initialZoom: AppConstants.defaultMapZoom,
              maxZoom: 19,
              onMapEvent: _onMapEvent,
              onMapReady: () {
                final c = _mapController.camera;
                _log.info('MapScreen[$_mapInstanceId] onMapReady '
                    'center=${c.center} zoom=${c.zoom.toStringAsFixed(3)} '
                    'size=${c.nonRotatedSize}');
              },
            ),
            children: [
              VectorTileLayer(
                key: ValueKey(themeName),
                tileProviders: TileProviders({'protomaps': tileProvider}),
                theme: resolvedTheme,
                maximumZoom: 19,
              ),
              // Outer radius: 50m — prisma collection range
              if (realUserLatLng != null)
                CircleLayer(
                  circles: [
                    CircleMarker(
                      point: realUserLatLng,
                      radius: 50,
                      useRadiusInMeter: true,
                      color: radiusFillOuter,
                      borderColor: radiusStrokeOuter,
                      borderStrokeWidth: 1.5,
                    ),
                  ],
                ),
              // Inner radius: 30m — pit-stop proximity range
              if (realUserLatLng != null)
                CircleLayer(
                  circles: [
                    CircleMarker(
                      point: realUserLatLng,
                      radius: 30,
                      useRadiusInMeter: true,
                      color: radiusFillInner,
                      borderColor: radiusStrokeInner,
                      borderStrokeWidth: 2,
                    ),
                  ],
                ),
              // Public trails from other riders
              if (publicTrailPolylines.isNotEmpty)
                PolylineLayer(
                  polylines: publicTrailPolylines,
                ),
              // User's own live trail
              if ((trackingState.whenOrNull(data: (s) => s.points) ?? []).isNotEmpty)
                _TrailLayer(
                  points: trackingState.whenOrNull(data: (s) => s.points) ?? [],
                  userLatLng: realUserLatLng!,
                  style: tailStyle,
                  timeSeconds: _tailSeconds,
                ),
              // Pit stops
              if (pitStopMarkers.isNotEmpty)
                MarkerLayer(markers: pitStopMarkers),
              // Prismas
              if (prismaMarkers.isNotEmpty)
                MarkerLayer(markers: prismaMarkers),
              // [ALLC-SHELL] Rally checkpoint layers (radius + stations + rider)
              ...alleyCatMapLayers(),
              // User location dot — only when we have real coordinates
              if (realUserLatLng != null)
                MarkerLayer(
                  markers: [
                    Marker(
                      point: realUserLatLng,
                      width: 32,
                      height: 32,
                      child: _UserDot(
                        color: isBeast ? HakuyColors.beastAccent : colors.accent,
                        isBeast: isBeast,
                      ),
                    ),
                  ],
                ),
            ],
          ),

          // ── Premium Top HUD ───────────────────────────────
          SafeArea(
            child: Padding(
              key: alleyCatHudKey,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
              // [MAPS-DEBUG] Must wrap its content: as a loose Stack child a
              // max-size Column fills the whole screen, which made the rally's
              // measured HUD bottom equal the screen height (top inset ≈ H →
              // camera offset by km and a degenerate fit).
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Align(
                          alignment: Alignment.centerLeft,
                          heightFactor: 1,
                          child: AnimatedSize(
                            duration: transitionMotion,
                            curve: transitionCurve,
                            alignment: Alignment.topLeft,
                            // [ALLC-SHELL] The card grows taller to make room
                            // for the rally name while a mode is active.
                            child: PremiumCard(
                              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
                              borderRadius: AppRadius.card,
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Flexible(
                                        child: Text(
                                          l10n.mapHudTitle,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: AppTypography.headlineLarge(
                                            isBeast ? HakuyColors.beastAccent : colors.accent,
                                          ),
                                        ),
                                      ),
                                      if (isBeast) ...[
                                        const SizedBox(width: AppSpacing.sm),
                                        Text(l10n.beastBadge, style: TextStyle(color: HakuyColors.beastAccent, fontWeight: FontWeight.bold, fontSize: 10)),
                                      ],
                                    ],
                                  ),
                                  // [ALLC-SHELL] The selected rally name sits
                                  // smaller under the app name while a mode is
                                  // active; it fades/slides in as the card grows.
                                  if (alleyCatOn && alleyCatEvent != null)
                                    Text(
                                      alleyCatEvent.name,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: AppTypography.labelSmall(colors.textMuted),
                                    )
                                        .animate(delay: transitionFadeDelay)
                                        .fadeIn(
                                            duration: transitionFade,
                                            curve: Curves.easeOut)
                                        .slideY(
                                            begin: 0.25,
                                            duration: transitionFade),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      // Equal gap title↔shards↔theme, even when the rally name
                      // grows the title card to the full available width.
                      const SizedBox(width: AppSpacing.sm),
                      // Shard counter — bounces on change
                      _ShardCounter(
                        count: prismaShards,
                        colors: colors,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      // [ALLC-SHELL] The pill widens as the status chip eases
                      // in; the shard counter and later icons slide to make room.
                      AnimatedSize(
                        duration: transitionMotion,
                        curve: transitionCurve,
                        alignment: Alignment.centerRight,
                        child: _MapControlPill(
                          isDark: isDark,
                          isBeast: isBeast,
                          colors: colors,
                          onToggleTheme: () => ref.read(themeProvider.notifier).togglePreference(),
                          // [ALLC-SHELL] In rally mode the AlleyCat status takes
                          // the slot the satellite/layers button used to occupy,
                          // with the `X` to its right on the same line.
                          status: alleyCatOn ? alleyCatStatusWidget() : null,
                        ),
                      ),
                      // [ALLC-SHELL] The `X` sits at the right of the status
                      // chip, vertically centered with it. It expands into place
                      // (fading/scaling) and exits the rally view without
                      // stopping the run.
                      AnimatedSize(
                        duration: transitionMotion,
                        curve: transitionCurve,
                        alignment: Alignment.centerRight,
                        child: alleyCatOn
                            ? Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const SizedBox(width: AppSpacing.sm),
                                  _AlleyCatExitButton(onTap: alleyCatExit)
                                      .animate(delay: transitionFadeDelay)
                                      .fadeIn(
                                          duration: transitionFade,
                                          curve: Curves.easeOut)
                                      .scale(
                                          begin: const Offset(0.6, 0.6),
                                          duration: transitionFade),
                                ],
                              )
                            : const SizedBox.shrink(),
                      ),
                    ],
                  ),
                  // [ALLC-024] AlleyCat entry point lives on the main map,
                  // top-right with the same edge spacing as the Start/Stop
                  // circle. It is the cat entry button in the default map mode
                  // only; while a rally is active the `X` takes over beside the
                  // status chip instead, and this row collapses away.
                  AnimatedSize(
                    duration: transitionMotion,
                    curve: transitionCurve,
                    alignment: Alignment.topRight,
                    child: alleyCatOn || !showAlleyCatEntry
                        ? const SizedBox.shrink()
                        : Padding(
                            padding: const EdgeInsets.only(top: AppSpacing.md),
                            child: Align(
                              alignment: Alignment.centerRight,
                              child: Padding(
                                padding: const EdgeInsets.only(right: AppSpacing.xs),
                                child: EventEntryButton(
                                  onTap: () => _handleAlleyCatEntry(trackingState),
                                ),
                              ),
                            ),
                          ),
                  ),
                ],
              ),
            ),
          ),

          // ── Beast Mode edge glow ───────────────────────────
          if (isBeast)
            Positioned.fill(
              child: IgnorePointer(
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: HakuyColors.beastEdge.withValues(alpha: 0.3),
                      width: 4,
                    ),
                  ),
                ).animate(onPlay: (c) => c.repeat(reverse: true))
                 .boxShadow(begin: BoxShadow(color: HakuyColors.beastAccent.withValues(alpha: 0.05), blurRadius: 10), 
                            end: BoxShadow(color: HakuyColors.beastAccent.withValues(alpha: 0.2), blurRadius: 30)),
              ),
            ),

          // ── Bottom Floating Controls ──────────────────────
          // [ALLC-SHELL] The station carousel rises from the bottom edge (the
          // NavBar's slot) on enter and slides back down on exit.
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: AnimatedSwitcher(
              duration: transitionMotion,
              switchInCurve: transitionCurve,
              switchOutCurve: transitionCurve,
              transitionBuilder: (child, animation) => SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, 1),
                  end: Offset.zero,
                ).animate(animation),
                child: FadeTransition(opacity: animation, child: child),
              ),
              layoutBuilder: (currentChild, previousChildren) => Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  ...previousChildren,
                  ?currentChild,
                ],
              ),
              child: alleyCatOn
                  ? KeyedSubtree(
                      key: const ValueKey('alleycat-panel'),
                      child: alleyCatPanel(
                        MediaQuery.sizeOf(context).height,
                        motion: transitionMotion,
                      ),
                    )
                  : const SizedBox.shrink(
                      key: ValueKey('alleycat-panel-none')),
            ),
          ),
          // [ALLC-SEC-004] Anti-cheat banner sits just above the carousel and
          // eases in/out with it (and whenever the integrity gate flips).
          AnimatedPositioned(
            duration: transitionMotion,
            curve: transitionCurve,
            left: AppSpacing.md,
            right: AppSpacing.md,
            bottom: alleyCatPanelHeightPx + AppSpacing.sm,
            child: AnimatedSwitcher(
              duration: transitionMotion,
              switchInCurve: transitionCurve,
              switchOutCurve: transitionCurve,
              transitionBuilder: (child, animation) => FadeTransition(
                opacity: animation,
                child: SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(0, 0.25),
                    end: Offset.zero,
                  ).animate(animation),
                  child: child,
                ),
              ),
              child: alleyCatOn
                  ? alleyCatIntegrityBanner()
                  : const SizedBox.shrink(key: ValueKey('integrity-none')),
            ),
          ),
          // [ALLC-SHELL] The floating controls ride up as the carousel arrives
          // (and as it expands), easing between the home and rally anchors.
          AnimatedPositioned(
            duration: transitionMotion,
            curve: transitionCurve,
            bottom: alleyCatOn
                ? alleyCatPanelHeightPx + AppSpacing.lg
                : MediaQuery.of(context).padding.bottom + AppSpacing.lg - 4,
            left: AppSpacing.lg - 4,
            right: AppSpacing.lg - 4,
            child: Row(
              children: [
                // [ALLC-SHELL] ONE location control. Home: exact recenter.
                // AlleyCat: the "Current location" camera view (exact when the
                // carousel is collapsed, parked above it when expanded). No
                // second my_location widget exists.
                AnimatedSwitcher(
                  duration: transitionMotion,
                  switchInCurve: transitionCurve,
                  switchOutCurve: transitionCurve,
                  transitionBuilder: (child, animation) => FadeTransition(
                    opacity: animation,
                    child: ScaleTransition(scale: animation, child: child),
                  ),
                  child: realUserLatLng != null &&
                          (alleyCatOn ? !alleyCatFollowing : !_followUser)
                      ? _FloatingMapButton(
                          icon: Icons.my_location,
                          onTap: () {
                            if (alleyCatActive) {
                              alleyCatCenterOnUser();
                            } else {
                              setState(() => _followUser = true);
                              _mapController.move(realUserLatLng, AppConstants.trackingMapZoom);
                            }
                          },
                        )
                      : const SizedBox.shrink(key: ValueKey('recenter-none')),
                ),
                const Spacer(),
                // [ALLC-SHELL] The start/stop ride button is hidden while a
                // rally is active; the carousel owns the run lifecycle. It
                // returns when the default (non-rally) map mode is restored.
                AnimatedSwitcher(
                  duration: transitionMotion,
                  switchInCurve: transitionCurve,
                  switchOutCurve: transitionCurve,
                  transitionBuilder: (child, animation) => FadeTransition(
                    opacity: animation,
                    child: ScaleTransition(scale: animation, child: child),
                  ),
                  child: alleyCatOn
                      ? const SizedBox.shrink(key: ValueKey('startstop-none'))
                      : _StartStopButton(
                          status: trackingState.whenOrNull(data: (s) => s.status) ?? TrackingStatus.idle,
                          isBeast: isBeast,
                          onTap: () => _handleStartTracking(),
                        ),
                ),
              ],
            ),
          ),
          if (alleyCatStarting)
            Positioned.fill(
              child: IgnorePointer(
                child: Container(
                  color: Colors.black26,
                  alignment: Alignment.center,
                  child: CircularProgressIndicator(color: colors.accentForeground),
                ),
              ),
            ),
          // [ALLC-024] A cold entry tap resolves events/roles/staff before it can
          // decide lone-event vs hub; block further taps until it settles.
          if (_alleyCatEntryResolving)
            const Positioned.fill(
              child: AbsorbPointer(
                child: HakuyLoadingOverlay(isLoading: true),
              ),
            ),
        ],
      ),
    );
  }

  // [MAPS-013] _buildPublicTrailPolylines — groups trail segments by ride_id into Polyline layers.
  // Memoized using list identity (Riverpod creates new references only on state changes).
  List<PublicTrailSegment>? _cachedPublicTrailSegments;
  List<Polyline>? _cachedPublicTrailPolylines;

  PrivacyZoneEvaluator? _cachedZoneEvaluator;

  List<Polyline> _buildPublicTrailPolylines(
      List<PublicTrailSegment> segments, HakuyThemeExtension ext,
      [PrivacyZoneEvaluator? zones]) {
    if (identical(segments, _cachedPublicTrailSegments) &&
        _cachedPublicTrailPolylines != null &&
        identical(zones, _cachedZoneEvaluator)) {
      return _cachedPublicTrailPolylines!;
    }
    final byRide = <String, List<PublicTrailSegment>>{};
    for (final s in segments) {
      byRide.putIfAbsent(s.rideId, () => []).add(s);
    }

    final polylines = <Polyline>[];
    for (final entry in byRide.entries) {
      // [S-CQ-007] Drop null-location segments instead of fabricating (0,0).
      var points = entry.value.map((s) => s.point).whereType<LatLng>().toList();
      // [E2EE-D4] Remove points inside any of the viewer's active privacy zones.
      if (zones != null && zones.zones.isNotEmpty) {
        points = points
            .where((p) => !zones.isHidden(p.latitude, p.longitude))
            .toList();
      }
      if (points.length < 2) continue;

      polylines.add(Polyline(
        points: points,
        color: ext.trailColorLow.withValues(alpha: 0.4),
        strokeWidth: 3,
        borderColor: ext.trailColorHigh.withValues(alpha: 0.2),
        borderStrokeWidth: 1,
      ));
    }
    _cachedPublicTrailSegments = segments;
    _cachedZoneEvaluator = zones;
    _cachedPublicTrailPolylines = polylines;
    return polylines;
  }
}

// [MAPS-014] _ShardCounter — premium card showing prisma_shards with spring-bounce animation on increase.
class _ShardCounter extends StatefulWidget {
  final int count;
  final HakuyColorScheme colors;
  const _ShardCounter({required this.count, required this.colors});

  @override
  State<_ShardCounter> createState() => _ShardCounterState();
}

class _ShardCounterState extends State<_ShardCounter> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: AppDurations.slow + 100.ms);
    _scale = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.50), weight: 22),
      TweenSequenceItem(tween: Tween(begin: 1.50, end: 0.82), weight: 18),
      TweenSequenceItem(tween: Tween(begin: 0.82, end: 1.10), weight: 28),
      TweenSequenceItem(tween: Tween(begin: 1.10, end: 1.0), weight: 32),
    ]).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
  }

  @override
  void didUpdateWidget(covariant _ShardCounter oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.count > oldWidget.count) {
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isBouncing = _controller.isAnimating;
    final iconColor = isBouncing ? HakuyColors.prismaLegendary : widget.colors.accent;
    final textColor = widget.colors.primary;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) => Transform.scale(scale: _scale.value, child: child),
      child: PremiumCard(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm + 4, vertical: AppSpacing.sm),
        borderRadius: AppRadius.card,
        child: Row(
          children: [
            Icon(Icons.diamond, size: AppIconSizes.sm, color: iconColor),
            const SizedBox(width: AppSpacing.xs + 2),
            Text('${widget.count}', style: AppTypography.labelLarge(textColor)),
          ],
        ),
      ),
    );
  }
}

// [ALLC-SHELL] _AlleyCatExitButton — the `X` beside the AlleyCat status chip
// that reverts the home map to its default view. The rally run (if any) keeps
// recording.
class _AlleyCatExitButton extends StatelessWidget {
  final VoidCallback onTap;
  const _AlleyCatExitButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = context.hakuyColors;
    return Tooltip(
      message: MaterialLocalizations.of(context).closeButtonTooltip,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: colors.surface.withValues(alpha: 0.9),
            shape: BoxShape.circle,
            border: Border.all(
                color: colors.textMuted.withValues(alpha: 0.35), width: 1.5),
          ),
          child: Icon(Icons.close, color: colors.primary, size: 20),
        ),
      ),
    );
  }
}

// [MAPS-015] _MapControlPill — theme toggle in the top-right HUD. The old
// satellite/layers button was removed; in AlleyCat mode its slot carries the
// rally status instead.
class _MapControlPill extends StatelessWidget {
  final bool isDark;
  final bool isBeast;
  final HakuyColorScheme colors;
  final VoidCallback onToggleTheme;
  final Widget? status;

  const _MapControlPill({
    required this.isDark,
    required this.isBeast,
    required this.colors,
    required this.onToggleTheme,
    this.status,
  });

  @override
  Widget build(BuildContext context) {
    final primary = colors.primary;
    return PremiumCard(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs, vertical: AppSpacing.xs),
      borderRadius: AppRadius.xl,
      child: Row(
        children: [
          IconButton(
            icon: Icon(isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined, size: AppIconSizes.md),
            onPressed: onToggleTheme,
            color: primary,
          ),
          if (status != null) ...[
            Container(width: 1, height: AppIconSizes.md, color: primary.withValues(alpha: 0.1)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
              child: status!,
            ),
          ],
        ],
      ),
    );
  }
}

// [MAPS-016] _FloatingMapButton — recenter button that restores follow-user mode.
class _FloatingMapButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _FloatingMapButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = context.hakuyColors;
    return GestureDetector(
      onTap: onTap,
      child: PremiumCard(
        padding: const EdgeInsets.all(AppSpacing.sm + 4),
        borderRadius: AppRadius.card,
        child: Icon(icon, color: colors.primary, size: AppIconSizes.lg),
      ),
    );
  }
}

// [MAPS-017] _StartStopButton — large circular button that navigates to the tracking screen.
class _StartStopButton extends StatelessWidget {
  final TrackingStatus status;
  final bool isBeast;
  final VoidCallback onTap;

  const _StartStopButton({required this.status, required this.isBeast, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isActive = status == TrackingStatus.active;
    final color = isBeast ? HakuyColors.beastAccent : (isActive ? HakuyColors.error : HakuyColors.lightAccent);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 72,
        height: 72,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(color: color.withValues(alpha: 0.4), blurRadius: 20, spreadRadius: 4),
          ],
        ),
        child: Icon(
          isActive ? Icons.stop_rounded : Icons.play_arrow_rounded,
          color: HakuyColors.darkPrimary,
          size: 40,
        ),
      ).animate(onPlay: (c) => c.repeat(reverse: true))
       .scale(begin: const Offset(1, 1), end: const Offset(1.05, 1.05), duration: 1.seconds),
    );
  }
}

// [MAPS-018] _UserDot — pulsing user location marker on the map.
class _UserDot extends StatelessWidget {
  final Color color;
  final bool isBeast;
  const _UserDot({required this.color, required this.isBeast});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: HakuyColors.darkPrimary, width: 3),
        boxShadow: [
          BoxShadow(color: color.withValues(alpha: 0.5), blurRadius: 10, spreadRadius: 2),
        ],
      ),
    ).animate(onPlay: (c) => c.repeat(reverse: true))
     .scale(begin: const Offset(0.8, 0.8), end: const Offset(1.2, 1.2), duration: 1.seconds);
  }
}

// [MAPS-019] _PitStopMarker — map marker for casual/ranked pit stops.
class _PitStopMarker extends StatelessWidget {
  final String type;
  final String name;
  final VoidCallback onTap;
  const _PitStopMarker({required this.type, required this.name, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isRanked = type == 'ranked';
    final color = isRanked ? HakuyColors.prismaLegendary : HakuyColors.lightAccent;
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              border: Border.all(color: HakuyColors.darkPrimary, width: 2),
              boxShadow: [
                BoxShadow(color: color.withValues(alpha: 0.5), blurRadius: 8),
              ],
            ),
            child: Icon(
              isRanked ? Icons.emoji_events : Icons.local_cafe,
              color: HakuyColors.darkPrimary,
              size: AppIconSizes.sm + 2,
            ),
          ),
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
        ],
      ),
    );
  }
}

// [MAPS-020] _PrismaMarker — map marker for prismas with pulse animation, coin-flip collect animation, and ghosted cooldown state.
class _PrismaMarker extends StatefulWidget {
  final String rarity;
  final bool isGhosted;
  final bool isCollecting;
  // [ALLC-SHELL] Halved circle + icon while an AlleyCat mode is active.
  final bool compact;
  final VoidCallback? onTap;

  const _PrismaMarker({
    required this.rarity,
    this.isGhosted = false,
    this.isCollecting = false,
    this.compact = false,
    this.onTap,
  });

  @override
  State<_PrismaMarker> createState() => _PrismaMarkerState();
}

class _PrismaMarkerState extends State<_PrismaMarker> with SingleTickerProviderStateMixin {
  late AnimationController _flipController;
  late Animation<double> _flipAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _flipController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _flipAnimation = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.0), weight: 25),
      TweenSequenceItem(tween: Tween(begin: 0.0, end: -1.0), weight: 25),
      TweenSequenceItem(tween: Tween(begin: -1.0, end: 0.0), weight: 25),
      TweenSequenceItem(tween: Tween(begin: 0.0, end: 1.0), weight: 25),
    ]).animate(CurvedAnimation(parent: _flipController, curve: Curves.easeInOut));
    _fadeAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(parent: _flipController, curve: const Interval(0.6, 1.0, curve: Curves.easeOut)),
    );
    if (widget.isCollecting) {
      _flipController.forward();
    }
  }

  @override
  void didUpdateWidget(covariant _PrismaMarker oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isCollecting && !oldWidget.isCollecting) {
      _flipController.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _flipController.dispose();
    super.dispose();
  }

  Color get _baseColor {
    switch (widget.rarity) {
      case 'bronce': return HakuyColors.prismaBronce;
      case 'plata':  return HakuyColors.prismaPlata;
      case 'oro':    return HakuyColors.prismaOro;
      default:       return HakuyColors.prismaBronce;
    }
  }

  Duration get _pulseDuration {
    switch (widget.rarity) {
      case 'bronce': return const Duration(seconds: 3);
      case 'plata':  return const Duration(seconds: 2);
      case 'oro':    return const Duration(seconds: 1);
      default:       return const Duration(seconds: 3);
    }
  }

  Widget _buildMarkerContent() {
    final color = _baseColor;
    final base = Container(
      decoration: BoxDecoration(
        color: color.withValues(alpha: widget.isGhosted ? 0.15 : 0.2),
        shape: BoxShape.circle,
        border: Border.all(
          color: color.withValues(alpha: widget.isGhosted ? 0.40 : 1.0),
          width: widget.isGhosted ? 1 : (widget.compact ? 1 : 2),
        ),
        boxShadow: widget.isGhosted
            ? null
            : [BoxShadow(color: color.withValues(alpha: 0.6), blurRadius: widget.compact ? 6 : 12, spreadRadius: widget.compact ? 1 : 2)],
      ),
      child: Center(
        child: Icon(
          Icons.diamond,
          color: color.withValues(alpha: widget.isGhosted ? 0.45 : 1.0),
          size: widget.compact ? 8 : 16,
        ),
      ),
    );

    if (widget.isGhosted || widget.isCollecting) return base;

    return base
        .animate(onPlay: (c) => c.repeat(reverse: true))
        .scale(
          begin: const Offset(0.85, 0.85),
          end: const Offset(1.15, 1.15),
          duration: _pulseDuration,
        );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.isCollecting) {
      return AnimatedBuilder(
        animation: _flipController,
        builder: (context, child) {
          return Opacity(
            opacity: _fadeAnimation.value,
              child: Transform(
              alignment: Alignment.center,
              transform: Matrix4.identity()..setEntry(0, 0, _flipAnimation.value),
              child: child,
            ),
          );
        },
        child: _buildMarkerContent(),
      );
    }

    if (widget.onTap != null) {
      return GestureDetector(
        onTap: widget.onTap,
        child: _buildMarkerContent(),
      );
    }

    return _buildMarkerContent();
  }
}

// [TAIL-001] _TrailLayer — wraps the cosmetic tail painter for the live trail.
// The style (fire/saber/pulse) is chosen in settings; the painter only draws.
class _TrailLayer extends StatelessWidget {
  final List<TrackPoint> points;
  final LatLng userLatLng;
  final TrailStyle style;
  final double timeSeconds;

  const _TrailLayer({
    required this.points,
    required this.userLatLng,
    required this.style,
    required this.timeSeconds,
  });

  @override
  Widget build(BuildContext context) {
    final camera = MapCamera.of(context);
    return MobileLayerTransformer(
      child: CustomPaint(
        painter: TailPainter(
          points: points,
          userPosition: userLatLng,
          style: style,
          timeSeconds: timeSeconds,
          seed: points.length,
          pixelToLatLng: (offset) {
            final pxPoint = camera.pixelOrigin + math.Point<double>(offset.dx, offset.dy);
            return camera.unproject(pxPoint);
          },
          latLngToPixel: (latLng) {
            final pxPoint = camera.project(latLng);
            final pos = pxPoint - camera.pixelOrigin;
            return Offset(pos.x, pos.y);
          },
        ),
        size: MediaQuery.of(context).size,
      ),
    );
  }
}
