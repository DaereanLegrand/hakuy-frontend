import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/theme/theme_provider.dart';
import '../../tracking/engine/tracking_engine.dart';
import '../painters/trail_painter.dart';

class MapScreen extends ConsumerStatefulWidget {
  const MapScreen({super.key});

  @override
  ConsumerState<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends ConsumerState<MapScreen> {
  final _mapController = MapController();
  bool _followUser = true;

  @override
  void dispose() {
    _mapController.dispose();
    super.dispose();
  }

  void _onMapEvent(MapEvent event) {
    // If user drags map, stop following
    if (event is MapEventMove && event.source != MapEventSource.mapController) {
      setState(() => _followUser = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final trackingState = ref.watch(trackingProvider);
    final themeState    = ref.watch(themeProvider);
    final themeData     = Theme.of(context);
    final ext           = themeData.extension<JuegaThemeExtension>()!;
    final isDark        = themeData.brightness == Brightness.dark;
    final isBeast       = ext.isBeastMode;

    // Auto-follow user position when tracking
    if (_followUser && trackingState.points.isNotEmpty) {
      final last = trackingState.points.last;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _mapController.move(
          LatLng(last.latitude, last.longitude),
          AppConstants.trackingMapZoom,
        );
      });
    }

    // OSM tile URL — dark/beast requires a CUSTOM Mapbox style to achieve 
    // the "black map with red blood blocks" aesthetic exactly as requested.
    // Replace 'YOUR_MAPBOX_USERNAME' and 'YOUR_STYLE_ID' once you create it.
    // For Light we use generic CartoDB light which is cream/beige/white.
    
    // Fallback CartoDB dark if token is missing
    const fallbackDarkUrl = 'https://{s}.basemaps.cartocdn.com/dark_nolabels/{z}/{x}/{y}{r}.png';
    const fallbackLightUrl = 'https://{s}.basemaps.cartocdn.com/light_all/{z}/{x}/{y}{r}.png';
    
    // To achieve the perfect Dracula map, use your Mapbox style:
    const mapboxToken = 'YOUR_MAPBOX_TOKEN'; // TODO: Set mapbox access token
    const mapboxDraculaUrl = 'https://api.mapbox.com/styles/v1/YOUR_USERNAME/YOUR_DRACULA_STYLE_ID/tiles/256/{z}/{x}/{y}@2x?access_token=$mapboxToken';

    final tileUrl = isDark ? (mapboxToken.contains('YOUR') ? fallbackDarkUrl : mapboxDraculaUrl) : fallbackLightUrl;

    final tileSubdomains = ['a', 'b', 'c', 'd'];

    final userLatLng = trackingState.points.isNotEmpty
        ? LatLng(
            trackingState.points.last.latitude,
            trackingState.points.last.longitude,
          )
        : const LatLng(
            AppConstants.defaultLatitude,
            AppConstants.defaultLongitude,
          );

    return Scaffold(
      body: Stack(
        children: [
          // ── Base Map ───────────────────────────────────────
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: const LatLng(
                AppConstants.defaultLatitude,
                AppConstants.defaultLongitude,
              ),
              initialZoom: AppConstants.defaultMapZoom,
              onMapEvent: _onMapEvent,
              interactionOptions: const InteractionOptions(
                flags: InteractiveFlag.all,
              ),
            ),
            children: [
              TileLayer(
                urlTemplate: tileUrl,
                subdomains: tileSubdomains,
                userAgentPackageName: 'com.juega',
                retinaMode: true,
              ),

              // ── Trail Layer ──────────────────────────────
              if (trackingState.points.isNotEmpty)
                _TrailLayer(
                  points: trackingState.points,
                  userLatLng: userLatLng,
                  trailColorLow: ext.trailColorLow,
                  trailColorHigh: ext.trailColorHigh,
                  isBeastMode: isBeast,
                ),

              // ── User Location Dot ────────────────────────
              MarkerLayer(
                markers: [
                  Marker(
                    point: userLatLng,
                    width: 24,
                    height: 24,
                    child: _UserDot(
                      color: isDark
                          ? JuegaColors.darkAccentBright
                          : JuegaColors.lightAccent,
                      isBeast: isBeast,
                    ),
                  ),
                ],
              ),
            ],
          ),

          // ── Top HUD ────────────────────────────────────────
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Logo
                  Text(
                    'Juega!',
                    style: AppTypography.headlineLarge(
                      isBeast ? JuegaColors.beastAccent
                          : isDark ? JuegaColors.darkAccentBright
                          : JuegaColors.lightAccent,
                    ),
                  ),
                  // Theme toggle
                  _MapIconButton(
                    icon: Icons.palette_outlined,
                    isDark: isDark,
                    isBeast: isBeast,
                    onTap: () => ref.read(themeProvider.notifier).togglePreference(),
                  ),
                ],
              ),
            ),
          ),

          // ── Beast Mode edge glow ───────────────────────────
          if (isBeast)
            IgnorePointer(
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(
                    color: JuegaColors.beastEdge.withValues(alpha: 0.5),
                    width: 4,
                  ),
                ),
              ),
            ),

          // ── Start Tracking FAB ─────────────────────────────
          Positioned(
            bottom: 24,
            right: 20,
            child: _StartTrackingButton(
              status: trackingState.status,
              onTap: () => context.push(Routes.tracking),
            ),
          ),

          // ── Re-center button ───────────────────────────────
          if (!_followUser)
            Positioned(
              bottom: 96,
              right: 20,
              child: _MapIconButton(
                icon: Icons.my_location,
                isDark: isDark,
                isBeast: isBeast,
                onTap: () {
                  setState(() => _followUser = true);
                  _mapController.move(userLatLng, AppConstants.trackingMapZoom);
                },
              ),
            ),
        ],
      ),
    );
  }
}

// ── Trail Layer Widget ────────────────────────────────────────────────────────
class _TrailLayer extends StatelessWidget {
  final List<dynamic> points;
  final LatLng userLatLng;
  final Color trailColorLow;
  final Color trailColorHigh;
  final bool isBeastMode;

  const _TrailLayer({
    required this.points,
    required this.userLatLng,
    required this.trailColorLow,
    required this.trailColorHigh,
    required this.isBeastMode,
  });

  @override
  Widget build(BuildContext context) {
    // flutter_map MobileLayerTransformer gives us the coordinate projector
    return MobileLayerTransformer(
      child: CustomPaint(
        painter: ThanosaTrailPainter(
          points: List.from(points),
          userPosition: userLatLng,
          trailColorLow: trailColorLow,
          trailColorHigh: trailColorHigh,
          isBeastMode: isBeastMode,
          pixelToLatLng: (_) => userLatLng,  // placeholder — wired via MapController
          latLngToPixel: (_) => Offset.zero, // placeholder — wired via MapController
        ),
        size: MediaQuery.of(context).size,
      ),
    );
  }
}

// ── User Dot ──────────────────────────────────────────────────────────────────
class _UserDot extends StatefulWidget {
  final Color color;
  final bool isBeast;
  const _UserDot({required this.color, required this.isBeast});

  @override
  State<_UserDot> createState() => _UserDotState();
}

class _UserDotState extends State<_UserDot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _pulse;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
    _pulse = Tween<double>(begin: 0.85, end: 1.15).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _pulse,
      builder: (_, __) => Transform.scale(
        scale: widget.isBeast ? _pulse.value : 1.0,
        child: Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: widget.color,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 2.5),
            boxShadow: [
              BoxShadow(
                color: widget.color.withValues(alpha: 0.5),
                blurRadius: widget.isBeast ? 12 : 6,
                spreadRadius: widget.isBeast ? 4 : 1,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Map Icon Button ───────────────────────────────────────────────────────────
class _MapIconButton extends StatelessWidget {
  final IconData icon;
  final bool isDark;
  final bool isBeast;
  final VoidCallback onTap;

  const _MapIconButton({
    required this.icon,
    required this.isDark,
    required this.isBeast,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bg     = isDark ? JuegaColors.darkSurface   : JuegaColors.lightSurface;
    final border = isDark ? JuegaColors.darkBorder     : JuegaColors.lightBorder;
    final fg     = isBeast ? JuegaColors.beastAccent
        : isDark ? JuegaColors.darkPrimary
        : JuegaColors.lightPrimary;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: bg.withValues(alpha: 0.92),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: border),
          boxShadow: [
            BoxShadow(color: Colors.black.withValues(alpha: 0.15), blurRadius: 8),
          ],
        ),
        child: Icon(icon, color: fg, size: 20),
      ),
    );
  }
}

// ── Start Tracking Button ─────────────────────────────────────────────────────
class _StartTrackingButton extends StatelessWidget {
  final TrackingStatus status;
  final VoidCallback onTap;

  const _StartTrackingButton({required this.status, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isDark  = Theme.of(context).brightness == Brightness.dark;
    final isActive = status == TrackingStatus.active;
    final color   = isDark ? JuegaColors.darkAccentBright : JuegaColors.lightAccent;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: 64,
        height: 64,
        decoration: BoxDecoration(
          color: isActive ? JuegaColors.error : color,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: (isActive ? JuegaColors.error : color).withValues(alpha: 0.4),
              blurRadius: 16,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Icon(
          isActive ? Icons.stop_rounded : Icons.play_arrow_rounded,
          color: Colors.white,
          size: 32,
        ),
      ),
    );
  }
}
