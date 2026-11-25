import 'dart:typed_data';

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
import '../../../shared/services/qallariy_tiles.dart';
import '../../../shared/services/supabase_config.dart';
import '../../../shared/utils/geography_parser.dart';
import '../../../crypto/e2ee_service.dart';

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
          .select('${SupabaseSchema.colRoute},${SupabaseSchema.colRouteCt}')
          .eq(SupabaseSchema.colId, rideId)
          .single();

      // [E2EE-C] Public rides carry a plaintext PostGIS `route`; non-public
      // rides carry `route_ct`, decryptable only by the owner or an accepted
      // friend (whose wrapped key RLS returns). A viewer with no wrapped key
      // simply sees no preview.
      var points = <LatLng>[];
      final raw = res[SupabaseSchema.colRoute];
      final routeCt = res[SupabaseSchema.colRouteCt];
      if (raw != null) {
        points = parseLineStringGeography(raw);
      } else if (routeCt != null) {
        final blob = _decodeBytea(routeCt);
        if (blob != null) {
          final coords = await ref.read(e2eeServiceProvider).decryptRide(
                rideId: rideId,
                routeCt: blob,
              );
          if (coords != null) {
            points = coords
                .where((c) => c.length >= 2)
                .map((c) => LatLng(c[0], c[1]))
                .toList();
          }
        }
      }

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

  /// Decodes a PostgREST bytea value (`\\x<hex>` string or raw bytes).
  Uint8List? _decodeBytea(dynamic raw) {
    if (raw is List<int>) return Uint8List.fromList(raw);
    if (raw is! String) return null;
    final hex = raw.startsWith('\\x') ? raw.substring(2) : raw;
    if (hex.isEmpty || hex.length.isOdd) return null;
    final out = Uint8List(hex.length ~/ 2);
    for (var i = 0; i < out.length; i++) {
      final b = int.tryParse(hex.substring(i * 2, i * 2 + 2), radix: 16);
      if (b == null) return null;
      out[i] = b;
    }
    return out;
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
    final tileProvider = qallariyTileProvider();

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
          key: ValueKey(themeAsync.asData?.value.effectiveTheme.name ?? 'light'),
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
