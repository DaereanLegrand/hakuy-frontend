import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vector_map_tiles/vector_map_tiles.dart';
import 'package:vector_map_tiles_pmtiles/vector_map_tiles_pmtiles.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/constants/app_constants.dart';
import '../../../shared/services/geolocator_settings.dart';
import '../../../shared/services/location_permission_service.dart';
import '../../../shared/services/retry_vector_tile_provider.dart';
import '../../../core/extensions/hakuy_theme_context.dart';
import '../../../core/design_tokens/app_spacing.dart';
import '../../../core/design_tokens/app_radius.dart';
import '../../../core/design_tokens/app_icons.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../shared/widgets/premium_card.dart';
import '../providers/planned_route_provider.dart';
import '../../../shared/models/planned_route.dart';
import 'package:hakuy/generated/l10n/app_localizations.dart';
import 'package:hakuy/core/constants/shared_prefs_keys.dart';

class PlannedRouteEditorScreen extends ConsumerStatefulWidget {
  final String? routeId;

  const PlannedRouteEditorScreen({super.key, this.routeId});

  @override
  ConsumerState<PlannedRouteEditorScreen> createState() =>
      _PlannedRouteEditorScreenState();
}

class _PlannedRouteEditorScreenState
    extends ConsumerState<PlannedRouteEditorScreen> {
  final _mapController = MapController();
  final _nameController = TextEditingController();
  final _descController = TextEditingController();

  final List<RoutePoint> _points = [];
  bool _saving = false;
  bool _isEditing = false;
  String? _existingName;
  String? _existingDesc;
  LatLng? _userPosition;
  int _selectedSpeed = 15;

  @override
  void initState() {
    super.initState();
    _loadCachedPosition();
    if (widget.routeId != null) {
      _isEditing = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _loadExisting();
      });
    }
    _initUserPosition();
  }

  void _loadExisting() {
    final routes = ref.read(plannedRouteProvider).maybeWhen(data: (d) => d, orElse: () => <PlannedRoute>[]);
    final route = routes.where((r) => r.id == widget.routeId).firstOrNull;
    if (route != null && mounted) {
      setState(() {
        _points.addAll(route.points);
        _existingName = route.name;
        _existingDesc = route.description;
        _nameController.text = _existingName ?? '';
        _descController.text = _existingDesc ?? '';
        if (_points.isNotEmpty) {
          _mapController.move(
            LatLng(_points.first.latitude, _points.first.longitude),
            14.0,
          );
        }
      });
    }
  }

  Future<void> _loadCachedPosition() async {
    final prefs = await SharedPreferences.getInstance();
    final lat = prefs.getDouble(SharedPrefsKeys.cachedLat);
    final lng = prefs.getDouble(SharedPrefsKeys.cachedLng);
    if (lat != null && lng != null && mounted) {
      final cached = LatLng(lat, lng);
      setState(() => _userPosition = cached);
      if (!_isEditing) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          _mapController.move(cached, AppConstants.defaultMapZoom);
        });
      }
    }
  }

  Future<void> _initUserPosition() async {
    final granted = await LocationPermissionService.ensureForegroundPermission();
    if (!granted || !mounted) return;
    try {
      final pos = await Geolocator.getCurrentPosition(
        locationSettings: mapLocationSettings(
          accuracy: LocationAccuracy.bestForNavigation,
        ),
      );
      if (mounted) {
        final latLng = LatLng(pos.latitude, pos.longitude);
        setState(() => _userPosition = latLng);
        _saveCachedPosition(latLng);
        if (!_isEditing) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            _mapController.move(latLng, AppConstants.defaultMapZoom);
          });
        }
      }
    } catch (_) {}
  }

  Future<void> _saveCachedPosition(LatLng pos) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(SharedPrefsKeys.cachedLat, pos.latitude);
    await prefs.setDouble(SharedPrefsKeys.cachedLng, pos.longitude);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    _mapController.dispose();
    super.dispose();
  }

  void _addPoint(LatLng latLng) {
    setState(() {
      if (_points.isEmpty) {
        _points.add(RoutePoint(
          latitude: latLng.latitude,
          longitude: latLng.longitude,
          label: 'start',
        ));
      } else if (_points.last.label == 'end') {
        _points.insert(_points.length - 1, RoutePoint(
          latitude: latLng.latitude,
          longitude: latLng.longitude,
          label: 'waypoint',
        ));
      } else {
        _points.add(RoutePoint(
          latitude: latLng.latitude,
          longitude: latLng.longitude,
          label: 'waypoint',
        ));
      }
    });
  }

  void _undoLastPoint() {
    if (_points.isEmpty) return;
    setState(() => _points.removeLast());
  }

  void _setEndPoint() {
    if (_points.isEmpty) return;
    setState(() {
      if (_points.last.label == 'end') return;
      _points.last = RoutePoint(
        latitude: _points.last.latitude,
        longitude: _points.last.longitude,
        label: 'end',
      );
    });
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    if (_points.length < 2) {
      _showSnack(l10n.routeNeedsStartEnd);
      return;
    }

    // Re-label: first = start, last = end, everything else = waypoint
    for (int i = 0; i < _points.length; i++) {
      final label = i == 0
          ? 'start'
          : (i == _points.length - 1 ? 'end' : 'waypoint');
      _points[i] = RoutePoint(
        latitude: _points[i].latitude,
        longitude: _points[i].longitude,
        label: label,
      );
    }

    final confirmed = await _showNameDialog();
    if (confirmed != true || !mounted) return;

    setState(() => _saving = true);

    final name = _nameController.text.trim().isEmpty
        ? l10n.unnamedRoute
        : _nameController.text.trim();
    final desc = _descController.text.trim().isEmpty
        ? null
        : _descController.text.trim();

    bool success;
    if (_isEditing && widget.routeId != null) {
      success = await ref.read(plannedRouteProvider.notifier).updateRoute(
            id: widget.routeId!,
            name: name,
            description: desc,
            points: List.from(_points),
          );
    } else {
      success = await ref.read(plannedRouteProvider.notifier).createRoute(
            name: name,
            description: desc,
            points: List.from(_points),
          );
    }

    setState(() => _saving = false);

    if (mounted) {
      _showSnack(success ? l10n.routeSaved : l10n.routeSaveError);
      if (success) context.pop();
    }
  }

  static String _formatTime(double totalMinutes) {
    if (totalMinutes < 1) return '<1 min';
    final hours = totalMinutes ~/ 60;
    final mins = totalMinutes.round() % 60;
    if (hours > 0 && mins > 0) return '${hours}h ${mins}min';
    if (hours > 0) return '${hours}h';
    return '${mins}min';
  }

  Future<bool?> _showNameDialog() async {
    if (_isEditing && _nameController.text.isEmpty) {
      _nameController.text = _existingName ?? '';
      _descController.text = _existingDesc ?? '';
    }

    final colors = context.hakuyColors;
    final l10n = AppLocalizations.of(context);
    final distanceKm = PlannedRoute.calculateTotalDistanceKm(_points);
    final distanceStr = distanceKm.toStringAsFixed(2);

    var localSpeed = _selectedSpeed;

    final screenWidth = MediaQuery.of(context).size.width;
    final dialogWidth = (screenWidth * 0.92).clamp(340.0, 520.0);

    return showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setDialogState) {
          final timeStr = _formatTime(distanceKm / localSpeed * 60);
          return Dialog(
            backgroundColor: colors.surface,
            insetPadding: EdgeInsets.symmetric(
              horizontal: (screenWidth - dialogWidth) / 2,
              vertical: 24,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.xl),
            ),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.lg, AppSpacing.lg, AppSpacing.sm),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    _isEditing ? l10n.editRouteTitle : l10n.saveRoute,
                    style: AppTypography.headlineSmall(colors.primary),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  TextField(
                    controller: _nameController,
                    maxLength: 100,
                    style: AppTypography.bodyLarge(colors.primary),
                    decoration: InputDecoration(
                      hintText: l10n.routeName,
                      hintStyle: AppTypography.bodyMedium(colors.textMuted),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(AppRadius.sm + 6)),
                      contentPadding:
                          const EdgeInsets.symmetric(horizontal: AppSpacing.sm + 4, vertical: AppSpacing.sm + 4),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm + 4),
                  TextField(
                    controller: _descController,
                    maxLines: 3,
                    maxLength: 250,
                    style: AppTypography.bodyMedium(colors.primary),
                    decoration: InputDecoration(
                      hintText: l10n.descriptionOptional,
                      hintStyle: AppTypography.bodyMedium(colors.textMuted),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(AppRadius.sm + 6)),
                      contentPadding:
                          const EdgeInsets.symmetric(horizontal: AppSpacing.sm + 4, vertical: AppSpacing.sm + 4),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Icon(Icons.timer_outlined, size: 16, color: colors.accent),
                      const SizedBox(width: 6),
                      Text(
                        l10n.estimatedTime(timeStr),
                        style: AppTypography.bodyMedium(colors.primary),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.route, size: 16, color: colors.accent),
                      const SizedBox(width: 6),
                      Text(
                        l10n.routeDistance(distanceStr),
                        style: AppTypography.bodyMedium(colors.primary),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Text(
                        l10n.speedLabel,
                        style: AppTypography.labelMedium(colors.textMuted),
                      ),
                      const Spacer(),
                      Text(
                        '${localSpeed} ${l10n.unitKmh}',
                        style: AppTypography.labelLarge(colors.accent),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  SizedBox(
                    height: 60,
                    child: PageView.builder(
                      controller: PageController(
                        initialPage: localSpeed - 1,
                        viewportFraction: 0.18,
                      ),
                      itemCount: 80,
                      onPageChanged: (index) {
                        localSpeed = index + 1;
                        setDialogState(() {});
                      },
                      itemBuilder: (context, index) {
                        final speed = index + 1;
                        final distance = (speed - localSpeed).abs();

                        double opacity;
                        double fontSize;
                        FontWeight fontWeight;
                        if (distance == 0) {
                          opacity = 1.0;
                          fontSize = 24;
                          fontWeight = FontWeight.bold;
                        } else if (distance == 1) {
                          opacity = 0.8;
                          fontSize = 19;
                          fontWeight = FontWeight.w600;
                        } else if (distance == 2) {
                          opacity = 0.6;
                          fontSize = 17;
                          fontWeight = FontWeight.normal;
                        } else {
                          opacity = 0.3;
                          fontSize = 15;
                          fontWeight = FontWeight.normal;
                        }

                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 150),
                          margin: const EdgeInsets.symmetric(horizontal: 2),
                          alignment: Alignment.center,
                          child: Text(
                            '$speed',
                            style: TextStyle(
                              fontSize: fontSize,
                              fontWeight: fontWeight,
                              color: colors.primary.withValues(alpha: opacity),
                              shadows: distance == 0
                                  ? [
                                      const Shadow(
                                        color: HakuyColors.error,
                                        blurRadius: 28,
                                        offset: Offset.zero,
                                      ),
                                      const Shadow(
                                        color: HakuyColors.error,
                                        blurRadius: 56,
                                        offset: Offset.zero,
                                      ),
                                    ]
                                  : null,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () => Navigator.pop(ctx, false),
                        child: Text(
                          l10n.cancel,
                          style: AppTypography.labelMedium(colors.textMuted),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      TextButton(
                        onPressed: () {
                          _selectedSpeed = localSpeed;
                          Navigator.pop(ctx, true);
                        },
                        child: Text(
                          l10n.save,
                          style: AppTypography.labelMedium(colors.accent),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _showSnack(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.md)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeAsync = ref.watch(themeProvider);
    final colors = context.hakuyColors;
    final l10n = AppLocalizations.of(context);
    final bg = colors.background;
    final text = colors.primary;
    final muted = colors.textMuted;
    final accent = colors.accent;
    final isDark = context.isDark;

    final mapTheme = isDark ? ProtomapsThemes.darkV4() : ProtomapsThemes.lightV4();
    final resolvedTheme = mapTheme.copyWith(id: isDark ? 'dark_v4' : 'light_v4');
    final tileProvider = RetryVectorTileProvider(
      delegate: NetworkVectorTileProvider(
        urlTemplate: 'https://tiles.qallariy.lat/20260603/{z}/{x}/{y}.mvt',
        maximumZoom: 15,
      ),
    );

    final center = _points.isNotEmpty
        ? LatLng(_points.first.latitude, _points.first.longitude)
        : _userPosition ?? const LatLng(
            AppConstants.defaultLatitude, AppConstants.defaultLongitude);

    // Build point markers
    final markers = _points.asMap().entries.map((entry) {
      final i = entry.key;
      final p = entry.value;
      final isStart = p.label == 'start';
      final isEnd = p.label == 'end';

      Color color;
      String letter;
      if (isStart) {
        color = HakuyColors.success;
        letter = 'S';
      } else if (isEnd) {
        color = HakuyColors.error;
        letter = 'E';
      } else {
        color = accent;
        letter = '${i + 1}';
      }

      return Marker(
        point: LatLng(p.latitude, p.longitude),
        width: 36,
        height: 44,
        child: Column(
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
                border: Border.all(color: HakuyColors.darkPrimary, width: 2),
                boxShadow: [
                  BoxShadow(
                      color: color.withValues(alpha: 0.4),
                      blurRadius: 8),
                ],
              ),
              child: Center(
                child: Text(
                  letter,
                  style: const TextStyle(
                      color: HakuyColors.darkPrimary,
                      fontWeight: FontWeight.bold,
                      fontSize: 12),
                ),
              ),
            ),
            Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),
          ],
        ),
      );
    }).toList();

    // Build polylines connecting points
    List<Polyline> polylines = [];
    if (_points.length >= 2) {
      final polyPoints =
          _points.map((p) => LatLng(p.latitude, p.longitude)).toList();
      polylines.add(Polyline(
        points: polyPoints,
        color: accent,
        strokeWidth: 4,
        borderColor: accent.withValues(alpha: 0.3),
        borderStrokeWidth: 2,
      ));
    }

    return Scaffold(
      backgroundColor: bg,
      body: Stack(
        children: [
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: center,
              initialZoom:
                  _points.isNotEmpty ? 14.0 : AppConstants.defaultMapZoom,
              maxZoom: 19,
              onTap: (tapPos, latLng) => _addPoint(latLng),
            ),
            children: [
              VectorTileLayer(
                key: ValueKey(themeAsync.maybeWhen(data: (t) => t.effectiveTheme.name, orElse: () => 'light')),
                tileProviders: TileProviders({'protomaps': tileProvider}),
                theme: resolvedTheme,
                maximumZoom: 19,
              ),
              if (polylines.isNotEmpty)
                PolylineLayer(polylines: polylines),
              if (markers.isNotEmpty) MarkerLayer(markers: markers.toList()),
            ],
          ),

          // ── Top Bar ──────────────────────────────────────────
          SafeArea(
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: AppSpacing.sm + 4, vertical: AppSpacing.sm),
              child: PremiumCard(
                padding:
                    const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.xs),
                borderRadius: AppRadius.card,
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => context.pop(),
                      child: Icon(Icons.close, color: text, size: AppSpacing.lg - 2),
                    ),
                    const SizedBox(width: AppSpacing.sm + 4),
                    Expanded(
                      child: Text(
                        _isEditing ? l10n.editRoute : l10n.newRoute,
                        style: AppTypography.headlineSmall(text),
                      ),
                    ),
                    if (_saving)
                      SizedBox(
                        width: AppSpacing.lg - 4,
                        height: AppSpacing.lg - 4,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: accent,
                        ),
                      )
                    else
                      GestureDetector(
                        onTap: _save,
                        child: Text(
                          l10n.save,
                          style: AppTypography.labelLarge(accent),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),

          // ── Instructions (shown when no points) ──────────────
          if (_points.isEmpty)
            Positioned(
              top: MediaQuery.of(context).size.height * 0.15,
              left: 24,
              right: 24,
              child: PremiumCard(
                padding: const EdgeInsets.all(AppSpacing.lg - 4),
                blur: 4,
                opacity: 0.9,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.touch_app, size: 36, color: accent),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      l10n.tapMapToAddPoints,
                      style: AppTypography.headlineMedium(text),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      l10n.routeInstructions,
                      style: AppTypography.bodySmall(muted),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ).animate().fadeIn(),
            ),

          // ── Recenter Button ──────────────────────────────────
          if (_userPosition != null)
            Positioned(
              bottom: _points.isNotEmpty
                  ? MediaQuery.of(context).padding.bottom + 88
                  : MediaQuery.of(context).padding.bottom + 32,
              left: AppSpacing.md,
              child: GestureDetector(
                onTap: () => _mapController.move(
                  _userPosition!, AppConstants.defaultMapZoom,
                ),
                child: PremiumCard(
                  padding: const EdgeInsets.all(AppSpacing.sm + 4),
                  borderRadius: AppRadius.card,
                  child: Icon(Icons.my_location, color: text, size: AppIconSizes.lg),
                ),
              ).animate().scale().fadeIn(),
            ),

          // ── Bottom Controls ──────────────────────────────────
          if (_points.isNotEmpty)
            Positioned(
              bottom: MediaQuery.of(context).padding.bottom + 16,
              left: 16,
              right: 16,
              child: PremiumCard(
                padding:
                    const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm + 4),
                borderRadius: AppRadius.xl,
                blur: 12,
                opacity: 0.85,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _ControlButton(
                      icon: Icons.undo,
                      label: l10n.undo,
                      color: muted,
                      onTap: _undoLastPoint,
                    ),
                    Container(
                      width: 1,
                      height: 28,
                      color: muted.withValues(alpha: 0.2),
                    ),
                    _ControlButton(
                      icon: Icons.flag_outlined,
                      label:
                          _points.last.label == 'end' ? l10n.endPoint : l10n.setEnd,
                      color: _points.last.label == 'end'
                          ? HakuyColors.success
                          : accent,
                      onTap: _setEndPoint,
                    ),
                    Container(
                      width: 1,
                      height: 28,
                      color: muted.withValues(alpha: 0.2),
                    ),
                    Text(
                      '${_points.length} pts',
                      style: AppTypography.labelMedium(text),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _ControlButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _ControlButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: AppIconSizes.md),
            const SizedBox(width: AppSpacing.xs + 2),
            Text(label, style: AppTypography.labelMedium(color)),
          ],
        ),
      ),
    );
  }
}
