import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import 'package:vector_map_tiles/vector_map_tiles.dart';
import 'package:vector_map_tiles_pmtiles/vector_map_tiles_pmtiles.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/design_tokens/app_radius.dart';
import '../../../../core/design_tokens/app_spacing.dart';
import '../../../../core/extensions/hakuy_theme_context.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../generated/l10n/app_localizations.dart';
import '../../../../shared/services/geolocator_settings.dart';
import '../../../../shared/services/location_permission_service.dart';
import '../../../../shared/services/maps_link_service.dart';
import '../../../../shared/services/retry_vector_tile_provider.dart';

/// [ALLC-ROLE] Opens the 3-mode checkpoint location picker and returns the
/// chosen point, or null when the sheet is dismissed without a selection.
Future<LatLng?> showLocationPicker(
  BuildContext context, {
  LatLng? initial,
}) {
  return showModalBottomSheet<LatLng>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => LocationPickerSheet(initial: initial),
  );
}

enum _PickerMode { link, coords, map }

class LocationPickerSheet extends StatefulWidget {
  const LocationPickerSheet({super.key, this.initial});

  final LatLng? initial;

  @override
  State<LocationPickerSheet> createState() => _LocationPickerSheetState();
}

class _LocationPickerSheetState extends State<LocationPickerSheet> {
  static const String _tileUrl =
      'https://tiles.qallariy.lat/20260603/{z}/{x}/{y}.mvt';

  final _mapController = MapController();
  final _inputController = TextEditingController();
  final _maps = MapsLinkService();

  _PickerMode _mode = _PickerMode.link;
  LatLng? _resolved;
  String? _error;
  bool _busy = false;
  bool _locating = false;

  @override
  void dispose() {
    _inputController.dispose();
    _mapController.dispose();
    super.dispose();
  }

  Future<void> _resolve() async {
    final l10n = AppLocalizations.of(context);
    final input = _inputController.text.trim();
    if (input.isEmpty) {
      setState(() => _error = l10n.alleycatAdminPastePrompt);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    final result = await _maps.resolve(input);
    if (!mounted) return;
    setState(() {
      _busy = false;
      _resolved = result;
      _error = result == null ? l10n.alleycatAdminResolveFailed : null;
    });
  }

  Future<void> _useMyLocation() async {
    final l10n = AppLocalizations.of(context);
    setState(() => _locating = true);
    try {
      final granted =
          await LocationPermissionService.ensureForegroundPermission();
      if (!granted) {
        if (mounted) setState(() => _error = l10n.alleycatAdminLocationDenied);
        return;
      }
      final pos = await Geolocator.getCurrentPosition(
        locationSettings: mapLocationSettings(accuracy: LocationAccuracy.high),
      );
      if (!mounted) return;
      final target = LatLng(pos.latitude, pos.longitude);
      _mapController.move(target, AppConstants.defaultMapZoom);
      setState(() {
        _resolved = target;
        _error = null;
      });
    } catch (_) {
      if (mounted) {
        setState(() => _error = l10n.alleycatAdminLocationUnavailable);
      }
    } finally {
      if (mounted) setState(() => _locating = false);
    }
  }

  void _confirmMapCenter() {
    final center = _mapController.camera.center;
    Navigator.of(context).pop(center);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.hakuyColors;
    final l10n = AppLocalizations.of(context);
    final maxHeight = MediaQuery.of(context).size.height * 0.9;

    return Padding(
      padding:
          EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: maxHeight),
        child: Container(
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(AppRadius.bottomSheet),
            ),
            border: Border.all(color: colors.border.withValues(alpha: 0.4)),
          ),
          child: SafeArea(
            top: false,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Center(child: _grabber(colors)),
                  const SizedBox(height: AppSpacing.md),
                  Row(
                    children: [
                      Expanded(
                        child: Text(l10n.alleycatAdminPickLocation,
                            style: AppTypography.headlineSmall(colors.primary)),
                      ),
                      IconButton(
                        icon: Icon(Icons.close, color: colors.textMuted),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  SegmentedButton<_PickerMode>(
                    segments: [
                      ButtonSegment(
                          value: _PickerMode.link,
                          label: Text(l10n.alleycatAdminLinkTab)),
                      ButtonSegment(
                          value: _PickerMode.coords,
                          label: Text(l10n.alleycatAdminCoordsTab)),
                      ButtonSegment(
                          value: _PickerMode.map,
                          label: Text(l10n.alleycatAdminMapTab)),
                    ],
                    selected: {_mode},
                    onSelectionChanged: (selection) => setState(() {
                      _mode = selection.first;
                      _error = null;
                    }),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  if (_mode == _PickerMode.map)
                    _mapSection(colors)
                  else
                    _textSection(colors),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _textSection(HakuyColorScheme colors) {
    final l10n = AppLocalizations.of(context);
    final isLink = _mode == _PickerMode.link;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          isLink
              ? l10n.alleycatAdminLinkHint
              : l10n.alleycatAdminCoordsHint,
          style: AppTypography.bodySmall(colors.textMuted),
        ),
        const SizedBox(height: AppSpacing.sm),
        TextField(
          controller: _inputController,
          keyboardType: isLink ? TextInputType.url : TextInputType.text,
          style: AppTypography.bodyMedium(colors.primary),
          decoration: InputDecoration(
            hintText:
                isLink ? 'https://maps.app.goo.gl/…' : '-16.3988, -71.5369',
            hintStyle: AppTypography.bodySmall(colors.textMuted),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadius.sm + 6),
            ),
          ),
          onSubmitted: (_) => _resolve(),
        ),
        if (_error != null) ...[
          const SizedBox(height: AppSpacing.sm),
          Text(_error!, style: AppTypography.bodySmall(HakuyColors.error)),
        ],
        if (_resolved != null) ...[
          const SizedBox(height: AppSpacing.sm),
          Text(
            l10n.alleycatAdminCoordinates(_fmt(_resolved!)),
            style: AppTypography.bodySmall(colors.success),
          ),
        ],
        const SizedBox(height: AppSpacing.md),
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: _busy ? null : _resolve,
                child: _busy
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(l10n.alleycatAdminResolve),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: FilledButton(
                onPressed: _resolved == null
                    ? null
                    : () => Navigator.pop(context, _resolved),
                child: Text(l10n.alleycatAdminUse),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _mapSection(HakuyColorScheme colors) {
    final l10n = AppLocalizations.of(context);
    final isDark = context.isDark;
    final mapTheme =
        isDark ? ProtomapsThemes.darkV4() : ProtomapsThemes.lightV4();
    final resolvedTheme =
        mapTheme.copyWith(id: isDark ? 'dark_v4' : 'light_v4');
    final tileProvider = RetryVectorTileProvider(
      delegate: NetworkVectorTileProvider(
        urlTemplate: _tileUrl,
        maximumZoom: 15,
      ),
    );
    final center = widget.initial ??
        const LatLng(
            AppConstants.defaultLatitude, AppConstants.defaultLongitude);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          l10n.alleycatAdminMapHint,
          style: AppTypography.bodySmall(colors.textMuted),
        ),
        const SizedBox(height: AppSpacing.sm),
        ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.md),
          child: SizedBox(
            height: 320,
            child: Stack(
              fit: StackFit.expand,
              children: [
                FlutterMap(
                  mapController: _mapController,
                  options: MapOptions(
                    initialCenter: center,
                    initialZoom: AppConstants.defaultMapZoom,
                    maxZoom: 19,
                  ),
                  children: [
                    VectorTileLayer(
                      tileProviders: TileProviders({'protomaps': tileProvider}),
                      theme: resolvedTheme,
                      maximumZoom: 19,
                    ),
                  ],
                ),
                const IgnorePointer(child: Center(child: _Crosshair())),
                Positioned(
                  left: AppSpacing.sm,
                  bottom: AppSpacing.sm,
                  child: FloatingActionButton.small(
                    heroTag: 'location_picker_my_location',
                    onPressed: _locating ? null : _useMyLocation,
                    child: _locating
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.my_location),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (_resolved != null) ...[
          const SizedBox(height: AppSpacing.sm),
          Text(
            l10n.alleycatAdminCoordinates(_fmt(_mapController.camera.center)),
            style: AppTypography.bodySmall(colors.success),
          ),
        ],
        if (_error != null) ...[
          const SizedBox(height: AppSpacing.sm),
          Text(_error!, style: AppTypography.bodySmall(HakuyColors.error)),
        ],
        const SizedBox(height: AppSpacing.md),
        FilledButton.icon(
          onPressed: _confirmMapCenter,
          icon: const Icon(Icons.check),
          label: Text(l10n.alleycatAdminUseThisLocation),
        ),
      ],
    );
  }

  String _fmt(LatLng p) =>
      '${p.latitude.toStringAsFixed(5)}, ${p.longitude.toStringAsFixed(5)}';

  Widget _grabber(HakuyColorScheme colors) {
    return Container(
      width: 40,
      height: 4,
      decoration: BoxDecoration(
        color: colors.textMuted.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
    );
  }
}

class _Crosshair extends StatelessWidget {
  const _Crosshair();

  @override
  Widget build(BuildContext context) {
    final color = context.hakuyColors.accentForeground;
    return SizedBox(
      width: 44,
      height: 44,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: color, width: 1.5),
              color: color.withValues(alpha: 0.08),
            ),
          ),
          Container(width: 2, height: 16, color: color),
          Container(width: 16, height: 2, color: color),
        ],
      ),
    );
  }
}
