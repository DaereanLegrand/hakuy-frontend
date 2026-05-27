import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/services/supabase_config.dart';
import '../../map/providers/map_data_provider.dart';

class RideRoutePreview extends ConsumerStatefulWidget {
  final String rideId;

  const RideRoutePreview({super.key, required this.rideId});

  @override
  ConsumerState<RideRoutePreview> createState() => _RideRoutePreviewState();
}

class _RideRoutePreviewState extends ConsumerState<RideRoutePreview> {
  List<LatLng>? _points;
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _fetchRoute();
  }

  Future<void> _fetchRoute() async {
    try {
      final res = await SupabaseConfig.client
          .from('trail_segments')
          .select('point')
          .eq('ride_id', widget.rideId)
          .order('segment_index', ascending: true)
          .limit(500);

      final rows = res as List<dynamic>? ?? [];
      final points = rows
          .map((r) => parseGeography((r as Map<String, dynamic>)['point']))
          .toList();

      if (mounted) {
        setState(() {
          _points = points;
          _loading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e.toString();
          _loading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final ext = Theme.of(context).extension<JuegaThemeExtension>()!;
    final accent = isDark ? JuegaColors.darkAccentBright : JuegaColors.lightAccent;

    if (_loading) {
      return Center(
        child: CircularProgressIndicator(color: accent, strokeWidth: 2),
      );
    }

    if (_error != null || _points == null || _points!.length < 2) {
      return Center(
        child: Icon(
          Icons.map_outlined,
          color: (isDark ? JuegaColors.darkTextMuted : JuegaColors.lightTextMuted).withValues(alpha: 0.3),
          size: 48,
        ),
      );
    }

    final bounds = LatLngBounds.fromPoints(_points!);
    final tileUrl = isDark
        ? 'https://{s}.basemaps.cartocdn.com/dark_nolabels/{z}/{x}/{y}{r}.png'
        : 'https://{s}.basemaps.cartocdn.com/light_all/{z}/{x}/{y}{r}.png';

    return FlutterMap(
      options: MapOptions(
        initialCameraFit: CameraFit.bounds(
          bounds: bounds,
          padding: const EdgeInsets.all(20),
        ),
        interactionOptions: const InteractionOptions(
          flags: InteractiveFlag.none,
        ),
      ),
      children: [
        TileLayer(
          urlTemplate: tileUrl,
          subdomains: const ['a', 'b', 'c', 'd'],
          userAgentPackageName: 'com.qallariy',
          retinaMode: true,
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
