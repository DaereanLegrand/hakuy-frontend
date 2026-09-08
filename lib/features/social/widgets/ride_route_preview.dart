import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';
import 'package:vector_map_tiles/vector_map_tiles.dart';
import 'package:vector_map_tiles_pmtiles/vector_map_tiles_pmtiles.dart';

import '../../../core/constants/supabase_schema.dart';
import '../../../core/extensions/hakuy_theme_context.dart';
import '../../../core/extensions/error_mapper.dart';
import '../../../core/design_tokens/app_spacing.dart';
import '../../../core/theme/app_theme_extension.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../core/utils/app_logger.dart';
import '../../../shared/services/retry_vector_tile_provider.dart';
import '../../../shared/services/supabase_config.dart';
import '../../../shared/utils/geography_parser.dart';

class RideRoutePreview extends ConsumerStatefulWidget {
  final String rideId;

  const RideRoutePreview({super.key, required this.rideId});

  @override
  ConsumerState<RideRoutePreview> createState() => _RideRoutePreviewState();
}

class _RideRoutePreviewState extends ConsumerState<RideRoutePreview> {
  final _log = AppLogger('RideRoutePreview');
  List<LatLng>? _points;
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _fetchRoute();
  }

  Future<void> _fetchRoute() async {
    final rideId = widget.rideId;
    _log.info('_fetchRoute: start rideId=$rideId');
    try {
      final res = await SupabaseConfig.client
          .from(SupabaseSchema.rides)
          .select(SupabaseSchema.colRoute)
          .eq(SupabaseSchema.colId, rideId)
          .single();

      final raw = res[SupabaseSchema.colRoute];
      _log.info('_fetchRoute: raw type=${raw.runtimeType} rideId=$rideId');

      final points = parseLineStringGeography(raw);

      _log.info('_fetchRoute: parsed ${points.length} points rideId=$rideId');

      if (mounted) {
        setState(() {
          _points = points;
          _loading = false;
        });
      }
    } catch (e, st) {
      _log.error('_fetchRoute: failed rideId=$rideId', e, st);
      if (mounted) {
        setState(() {
          _error = e.toAppError().message;
          _loading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.hakuyColors;
    final themeAsync = ref.watch(themeProvider);
    final ext = Theme.of(context).extension<HakuyThemeExtension>()!;

    if (_loading) {
      return Center(
        child: CircularProgressIndicator(color: colors.accent, strokeWidth: 2),
      );
    }

    if (_error != null || _points == null || _points!.length < 2) {
      return Center(
        child: Icon(
          Icons.map_outlined,
          color: colors.textMuted.withValues(alpha: 0.3),
          size: 48,
        ),
      );
    }

    final bounds = LatLngBounds.fromPoints(_points!);
    final isDark = context.isDark;
    final mapTheme = isDark ? ProtomapsThemes.darkV4() : ProtomapsThemes.lightV4();
    final resolvedTheme = mapTheme.copyWith(id: isDark ? 'dark_v4' : 'light_v4');
    final tileProvider = RetryVectorTileProvider(
      delegate: NetworkVectorTileProvider(
        urlTemplate: 'https://tiles.qallariy.lat/20260603/{z}/{x}/{y}.mvt',
        maximumZoom: 15,
      ),
    );

    return FlutterMap(
      options: MapOptions(
        initialCameraFit: CameraFit.bounds(
          bounds: bounds,
          padding: const EdgeInsets.all(AppSpacing.lg),
        ),
        interactionOptions: const InteractionOptions(
          flags: InteractiveFlag.none,
        ),
      ),
      children: [
        VectorTileLayer(
          key: ValueKey(themeAsync.asData?.value?.effectiveTheme.name ?? 'light'),
          tileProviders: TileProviders({'protomaps': tileProvider}),
          theme: resolvedTheme,
          maximumZoom: 19,
        ),
        PolylineLayer(
          polylines: [
            Polyline(
              points: _points!,
              color: ext.trailColorLow.withValues(alpha: 0.6),
              strokeWidth: 3,
              borderColor: ext.trailColorHigh.withValues(alpha: 0.3),
              borderStrokeWidth: 1,
            ),
          ],
        ),
      ],
    );
  }
}
