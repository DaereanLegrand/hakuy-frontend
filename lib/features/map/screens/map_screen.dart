import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/theme/theme_provider.dart';
import '../../tracking/engine/tracking_engine.dart';
import '../painters/trail_painter.dart';
import '../../../shared/widgets/premium_card.dart';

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
    final themeData     = Theme.of(context);
    final ext           = themeData.extension<JuegaThemeExtension>()!;
    final isDark        = themeData.brightness == Brightness.dark;
    final isBeast       = ext.isBeastMode;

    if (_followUser && trackingState.points.isNotEmpty) {
      final last = trackingState.points.last;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _mapController.move(
          LatLng(last.latitude, last.longitude),
          AppConstants.trackingMapZoom,
        );
      });
    }

    const fallbackDarkUrl = 'https://{s}.basemaps.cartocdn.com/dark_nolabels/{z}/{x}/{y}{r}.png';
    const fallbackLightUrl = 'https://{s}.basemaps.cartocdn.com/light_all/{z}/{x}/{y}{r}.png';
    final tileUrl = isDark ? fallbackDarkUrl : fallbackLightUrl;
    final tileSubdomains = ['a', 'b', 'c', 'd'];

    final userLatLng = trackingState.points.isNotEmpty
        ? LatLng(trackingState.points.last.latitude, trackingState.points.last.longitude)
        : const LatLng(AppConstants.defaultLatitude, AppConstants.defaultLongitude);

    return Scaffold(
      body: Stack(
        children: [
          // ── Base Map ───────────────────────────────────────
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: userLatLng,
              initialZoom: AppConstants.defaultMapZoom,
              onMapEvent: _onMapEvent,
            ),
            children: [
              TileLayer(
                urlTemplate: tileUrl,
                subdomains: tileSubdomains,
                userAgentPackageName: 'com.juega',
              ),
              if (trackingState.points.isNotEmpty)
                _TrailLayer(
                  points: trackingState.points,
                  userLatLng: userLatLng,
                  trailColorLow: ext.trailColorLow,
                  trailColorHigh: ext.trailColorHigh,
                  isBeastMode: isBeast,
                ),
              MarkerLayer(
                markers: [
                  Marker(
                    point: userLatLng,
                    width: 32,
                    height: 32,
                    child: _UserDot(
                      color: isBeast ? JuegaColors.beastAccent : (isDark ? JuegaColors.darkAccentBright : JuegaColors.lightAccent),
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
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  PremiumCard(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    borderRadius: 16,
                    child: Row(
                      children: [
                        Text(
                          'Juega!',
                          style: AppTypography.headlineLarge(
                            isBeast ? JuegaColors.beastAccent : (isDark ? JuegaColors.darkAccentBright : JuegaColors.lightAccent),
                          ),
                        ),
                        if (isBeast) ...[
                          const SizedBox(width: 8),
                          const Text('⚡ BEAST', style: TextStyle(color: JuegaColors.beastAccent, fontWeight: FontWeight.bold, fontSize: 10)),
                        ],
                      ],
                    ),
                  ),
                  const Spacer(),
                  _MapControlPill(
                    isDark: isDark,
                    isBeast: isBeast,
                    onToggleTheme: () => ref.read(themeProvider.notifier).togglePreference(),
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
                      color: JuegaColors.beastEdge.withValues(alpha: 0.3),
                      width: 4,
                    ),
                  ),
                ).animate(onPlay: (c) => c.repeat(reverse: true))
                 .boxShadow(begin: BoxShadow(color: JuegaColors.beastAccent.withValues(alpha: 0.05), blurRadius: 10), 
                            end: BoxShadow(color: JuegaColors.beastAccent.withValues(alpha: 0.2), blurRadius: 30)),
              ),
            ),

          // ── Bottom Floating Controls ──────────────────────
          Positioned(
            bottom: MediaQuery.of(context).padding.bottom + 20,
            left: 20,
            right: 20,
            child: Row(
              children: [
                if (!_followUser)
                  _FloatingMapButton(
                    icon: Icons.my_location,
                    onTap: () {
                      setState(() => _followUser = true);
                      _mapController.move(userLatLng, AppConstants.trackingMapZoom);
                    },
                  ).animate().scale().fadeIn(),
                const Spacer(),
                _StartStopButton(
                  status: trackingState.status,
                  isBeast: isBeast,
                  onTap: () => context.push(Routes.tracking),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MapControlPill extends StatelessWidget {
  final bool isDark;
  final bool isBeast;
  final VoidCallback onToggleTheme;

  const _MapControlPill({required this.isDark, required this.isBeast, required this.onToggleTheme});

  @override
  Widget build(BuildContext context) {
    return PremiumCard(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
      borderRadius: 20,
      child: Row(
        children: [
          IconButton(
            icon: Icon(isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined, size: 20),
            onPressed: onToggleTheme,
            color: isDark ? Colors.white : Colors.black87,
          ),
          Container(width: 1, height: 20, color: (isDark ? Colors.white : Colors.black).withValues(alpha: 0.1)),
          IconButton(
            icon: const Icon(Icons.layers_outlined, size: 20),
            onPressed: () {},
            color: isDark ? Colors.white : Colors.black87,
          ),
        ],
      ),
    );
  }
}

class _FloatingMapButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _FloatingMapButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: onTap,
      child: PremiumCard(
        padding: const EdgeInsets.all(12),
        borderRadius: 16,
        child: Icon(icon, color: isDark ? Colors.white : Colors.black87, size: 24),
      ),
    );
  }
}

class _StartStopButton extends StatelessWidget {
  final TrackingStatus status;
  final bool isBeast;
  final VoidCallback onTap;

  const _StartStopButton({required this.status, required this.isBeast, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isActive = status == TrackingStatus.active;
    final color = isBeast ? JuegaColors.beastAccent : (isActive ? JuegaColors.error : JuegaColors.lightAccent);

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
          color: Colors.white,
          size: 40,
        ),
      ).animate(onPlay: (c) => c.repeat(reverse: true))
       .scale(begin: const Offset(1, 1), end: const Offset(1.05, 1.05), duration: 1.seconds),
    );
  }
}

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
        border: Border.all(color: Colors.white, width: 3),
        boxShadow: [
          BoxShadow(color: color.withValues(alpha: 0.5), blurRadius: 10, spreadRadius: 2),
        ],
      ),
    ).animate(onPlay: (c) => c.repeat(reverse: true))
     .scale(begin: const Offset(0.8, 0.8), end: const Offset(1.2, 1.2), duration: 1.seconds);
  }
}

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
    return MobileLayerTransformer(
      child: CustomPaint(
        painter: ThanosaTrailPainter(
          points: List.from(points),
          userPosition: userLatLng,
          trailColorLow: trailColorLow,
          trailColorHigh: trailColorHigh,
          isBeastMode: isBeastMode,
          pixelToLatLng: (_) => userLatLng,
          latLngToPixel: (_) => Offset.zero,
        ),
        size: MediaQuery.of(context).size,
      ),
    );
  }
}
