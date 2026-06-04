import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/services/supabase_config.dart';
import '../../../shared/widgets/premium_card.dart';
import '../../../features/social/widgets/ride_route_preview.dart';
import '../providers/profile_provider.dart';

/// Shows a modal ride detail dialog, fetching data from DB.
/// Set [isOwner] to true to show edit/delete buttons.
void showRideDetail(BuildContext context, WidgetRef ref, String rideId, {bool isOwner = false}) {
  final isDark = Theme.of(context).brightness == Brightness.dark;
  final accent = isDark ? JuegaColors.darkAccentBright : JuegaColors.lightAccent;
  final muted  = isDark ? JuegaColors.darkTextMuted : JuegaColors.lightTextMuted;

  showDialog(
    context: context,
    builder: (ctx) => ProviderScope(
      child: _RideDetailContent(
        rideId: rideId, isOwner: isOwner,
        accent: accent, muted: muted, isDark: isDark,
      ),
    ),
  );
}

class _RideDetailContent extends ConsumerStatefulWidget {
  final String rideId;
  final bool isOwner;
  final Color accent;
  final Color muted;
  final bool isDark;

  const _RideDetailContent({
    required this.rideId, required this.isOwner,
    required this.accent, required this.muted, required this.isDark,
  });

  @override
  ConsumerState<_RideDetailContent> createState() => _RideDetailContentState();
}

class _RideDetailContentState extends ConsumerState<_RideDetailContent> {
  Map<String, dynamic>? _ride;
  List<String>? _photoUrls;
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _fetch();
  }

  Future<void> _fetch() async {
    try {
      final res = await SupabaseConfig.client
          .from('rides')
          .select()
          .eq('id', widget.rideId)
          .maybeSingle();
      if (res != null && mounted) {
        setState(() { _ride = res as Map<String, dynamic>?; });
      }

      final photos = await SupabaseConfig.client
          .from('ride_photos')
          .select('photo_url')
          .eq('ride_id', widget.rideId)
          .order('created_at');
      if (mounted) {
        final urls = (photos as List<dynamic>?)
            ?.map((p) => (p as Map<String, dynamic>)['photo_url'] as String)
            .toList() ?? [];
        setState(() { _photoUrls = urls; });
      }
    } catch (e) {
      if (mounted) setState(() { _error = e.toString(); });
    }
    if (mounted) setState(() { _loading = false; });
  }

  @override
  Widget build(BuildContext context) {
    final muted = widget.muted;
    final accent = widget.accent;
    final isDark = widget.isDark;
    final bg = isDark ? JuegaColors.darkSurface : JuegaColors.lightSurface;

    return Dialog(
      backgroundColor: bg,
      insetPadding: const EdgeInsets.all(24),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.85,
          minWidth: 300,
          maxWidth: 500,
        ),
        child: PremiumCard(
          padding: const EdgeInsets.all(20),
          borderRadius: 24,
          blur: 0,
          child: _loading
              ? SizedBox(
                  height: 120,
                  child: Center(
                    child: CircularProgressIndicator(color: accent),
                  ),
                )
              : _error != null
                  ? _ErrorView(error: _error!, onRetry: _fetch, muted: muted)
                  : _ride == null
                      ? _NotFoundView(muted: muted)
                      : _RideContent(
                          ride: _ride!, photoUrls: _photoUrls, isOwner: widget.isOwner,
                          ref: ref, accent: accent, muted: muted, isDark: widget.isDark,
                          onRefresh: _fetch,
                        ),
        ),
      ),
    );
  }
}

/// Reusable ride stats grid. Used by both the detail modal and the publish screen.
class RideStatsDisplay extends StatelessWidget {
  final double distanceMeters;
  final int durationSeconds;
  final double avgSpeedKmh;
  final double maxSpeedKmh;
  final double elevationGainM;
  final bool beastModeTriggered;
  final Color accent;
  final Color text;
  final Color muted;

  const RideStatsDisplay({
    super.key,
    required this.distanceMeters,
    required this.durationSeconds,
    required this.avgSpeedKmh,
    required this.maxSpeedKmh,
    required this.elevationGainM,
    required this.beastModeTriggered,
    required this.accent,
    required this.text,
    required this.muted,
  });

  @override
  Widget build(BuildContext context) {
    final distKm = distanceMeters / 1000;
    final durMin = durationSeconds ~/ 60;
    final durSec = durationSeconds % 60;
    final durStr = '$durMin:${durSec.toString().padLeft(2, '0')}';

    return Column(children: [
      Row(children: [
        _DetailStat('Distancia', '${distKm.toStringAsFixed(2)} km'),
        const SizedBox(width: 16),
        _DetailStat('Duración', durStr),
      ]),
      const SizedBox(height: 12),
      Row(children: [
        _DetailStat('Vel. media', '${avgSpeedKmh.toStringAsFixed(1)} km/h'),
        const SizedBox(width: 16),
        _DetailStat('Vel. máxima', '${maxSpeedKmh.toStringAsFixed(1)} km/h'),
      ]),
      const SizedBox(height: 12),
      Row(children: [
        _DetailStat('Elevación', '+${elevationGainM.toStringAsFixed(0)} m'),
        const SizedBox(width: 16),
        _DetailStat('Modo bestia', beastModeTriggered ? 'Sí' : 'No'),
      ]),
    ]);
  }
}

class _RideContent extends StatelessWidget {
  final Map<String, dynamic> ride;
  final List<String>? photoUrls;
  final bool isOwner;
  final WidgetRef ref;
  final Color accent;
  final Color muted;
  final bool isDark;
  final VoidCallback onRefresh;

  const _RideContent({
    required this.ride, this.photoUrls, required this.isOwner, required this.ref,
    required this.accent, required this.muted, required this.isDark, required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    final distM   = (ride['distance_m'] as num?)?.toDouble() ?? 0;
    final durS    = (ride['duration_s'] as num?)?.toInt() ?? 0;
    final avgSpd  = (ride['avg_speed_kmh'] as num?)?.toDouble() ?? 0;
    final maxSpd  = (ride['max_speed_kmh'] as num?)?.toDouble() ?? 0;
    final elev    = (ride['elevation_gain_m'] as num?)?.toDouble() ?? 0;
    final started = ride['started_at'] as String?;
    final beast   = (ride['beast_mode_triggered'] as bool?) ?? false;
    final isPub   = (ride['is_public'] as bool?) ?? false;
    final rideId  = ride['id'] as String;

    final dateStr = started != null
        ? DateFormat('dd MMM yyyy, HH:mm', 'es').format(DateTime.parse(started))
        : '—';

    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            const Icon(Icons.directions_bike, size: 24),
            const SizedBox(width: 8),
            Expanded(child: Text(ride['name'] as String? ?? 'Ruta sin nombre',
                style: AppTypography.headlineSmall(accent))),
            Icon(isPub ? Icons.public : Icons.lock_outline, size: 18, color: muted),
          ]),
          const SizedBox(height: 4),
          if ((ride['description'] as String?)?.isNotEmpty == true)
            Padding(padding: const EdgeInsets.only(bottom: 8),
              child: Text(ride['description'] as String, style: AppTypography.bodyMedium(muted))),
          Text(dateStr, style: AppTypography.labelSmall(muted)),
          const SizedBox(height: 16),
          RideStatsDisplay(
            distanceMeters: distM, durationSeconds: durS,
            avgSpeedKmh: avgSpd, maxSpeedKmh: maxSpd,
            elevationGainM: elev, beastModeTriggered: beast,
            accent: accent, text: accent, muted: muted,
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: SizedBox(
              height: 180,
              width: double.infinity,
              child: RideRoutePreview(rideId: rideId),
            ),
          ),

          if (photoUrls != null && photoUrls!.isNotEmpty) ...[
            const SizedBox(height: 16),
            SizedBox(
              height: 120,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: photoUrls!.length,
                itemBuilder: (_, i) => Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: GestureDetector(
                    onTap: () => _showFullScreenImage(context, photoUrls!, i),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.network(photoUrls![i], width: 120, height: 120, fit: BoxFit.cover,
                        loadingBuilder: (_, child, progress) =>
                            progress == null ? child : const SizedBox(width: 120, height: 120,
                                child: Center(child: CircularProgressIndicator(strokeWidth: 2))))),
                  ),
                ),
              ),
            ),
          ],

          if (isOwner) ...[
            const SizedBox(height: 20),
            Row(children: [
              Expanded(
                child: _DialogButton(label: 'Editar', icon: Icons.edit, color: accent, onTap: () async {
                  final navigator = Navigator.of(context);
                  await _showEditRideDialog(context, ref, rideId,
                    ride['name'] as String? ?? '', ride['description'] as String? ?? '');
                  if (context.mounted) navigator.pop();
                  onRefresh();
                }),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _DialogButton(label: 'Eliminar', icon: Icons.delete_outline, color: JuegaColors.error,
                  onTap: () async {
                    final navigator = Navigator.of(context);
                    final conf = await showDialog<bool>(context: context, builder: (c) {
                      final isDarkC = Theme.of(c).brightness == Brightness.dark;
                      final bgC = isDarkC ? JuegaColors.darkSurface : JuegaColors.lightSurface;
                      final textC = isDarkC ? JuegaColors.darkPrimary : JuegaColors.lightPrimary;
                      final mutedC = isDarkC ? JuegaColors.darkTextMuted : JuegaColors.lightTextMuted;
                      return AlertDialog(
                        backgroundColor: bgC,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                        title: Text('¿Eliminar ruta?', style: AppTypography.headlineSmall(textC)),
                        content: Text('Se eliminará permanentemente.', style: AppTypography.bodyMedium(mutedC)),
                        actions: [
                          TextButton(onPressed: () => Navigator.pop(c, false), child: Text('Cancelar', style: AppTypography.labelMedium(mutedC))),
                          TextButton(onPressed: () => Navigator.pop(c, true), child: Text('Eliminar', style: AppTypography.labelMedium(JuegaColors.error))),
                        ],
                      );
                    });
                    if (conf == true) {
                      await ref.read(profileProvider.notifier).deleteRide(rideId);
                      if (context.mounted) navigator.pop();
                    }
                  }),
              ),
            ]),
          ],
          const SizedBox(height: 8),
          _DialogButton(label: 'Cerrar', icon: Icons.close, color: muted, filled: true,
            onTap: () => Navigator.of(context).pop()),
        ],
      ),
    );
  }
}

void _showFullScreenImage(BuildContext context, List<String> urls, int initial) {
  final pageCtrl = PageController(initialPage: initial);
  showDialog(
    context: context,
    builder: (ctx) => Dialog(
      backgroundColor: JuegaColors.darkBackground,
      insetPadding: EdgeInsets.zero,
      child: Stack(
        children: [
          PageView.builder(
            controller: pageCtrl,
            itemCount: urls.length,
            itemBuilder: (_, i) => InteractiveViewer(
              child: Center(child: Image.network(urls[i], fit: BoxFit.contain)),
            ),
          ),
          Positioned(top: 16, right: 16,
            child: GestureDetector(
              onTap: () => Navigator.of(ctx).pop(),
              child: const Icon(Icons.close, color: JuegaColors.darkPrimary, size: 28),
            ),
          ),
        ],
      ),
    ),
  );
}

class _ErrorView extends StatelessWidget {
  final String error;
  final VoidCallback onRetry;
  final Color muted;
  const _ErrorView({required this.error, required this.onRetry, required this.muted});

  @override
  Widget build(BuildContext context) {
    return Padding(padding: const EdgeInsets.all(40),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Icon(Icons.error_outline, size: 40, color: muted),
        const SizedBox(height: 12),
        Text(error, style: AppTypography.bodySmall(JuegaColors.warning), textAlign: TextAlign.center),
        const SizedBox(height: 16),
        TextButton(onPressed: onRetry, child: Text('Reintentar', style: AppTypography.labelMedium(muted))),
      ]));
  }
}

class _NotFoundView extends StatelessWidget {
  final Color muted;
  const _NotFoundView({required this.muted});

  @override
  Widget build(BuildContext context) {
    return Padding(padding: const EdgeInsets.all(40),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Icon(Icons.search_off, size: 40, color: muted),
        const SizedBox(height: 8),
        Text('Ruta no encontrada', style: AppTypography.bodyMedium(muted)),
      ]));
  }
}

Future<void> _showEditRideDialog(BuildContext context, WidgetRef ref, String rideId, String name, String desc) async {
  final nameCtrl = TextEditingController(text: name);
  final descCtrl = TextEditingController(text: desc);
  final isDark = Theme.of(context).brightness == Brightness.dark;
  final accent = isDark ? JuegaColors.darkAccentBright : JuegaColors.lightAccent;
  final muted = isDark ? JuegaColors.darkTextMuted : JuegaColors.lightTextMuted;

  final result = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      backgroundColor: isDark ? JuegaColors.darkSurface : JuegaColors.lightSurface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Text('Editar ruta', style: AppTypography.headlineSmall(isDark ? JuegaColors.darkPrimary : JuegaColors.lightPrimary)),
      content: ConstrainedBox(constraints: const BoxConstraints(minWidth: 300), child: Column(mainAxisSize: MainAxisSize.min, children: [
        TextField(
          controller: nameCtrl, maxLength: 100,
          style: AppTypography.bodyLarge(isDark ? JuegaColors.darkPrimary : JuegaColors.lightPrimary),
          decoration: InputDecoration(hintText: 'Nombre', hintStyle: AppTypography.bodyMedium(muted),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12)),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: descCtrl, maxLength: 250, maxLines: 3,
          style: AppTypography.bodyMedium(isDark ? JuegaColors.darkPrimary : JuegaColors.lightPrimary),
          decoration: InputDecoration(hintText: 'Descripción', hintStyle: AppTypography.bodyMedium(muted),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12)),
        ),
      ])),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text('Cancelar', style: AppTypography.labelMedium(muted))),
        TextButton(onPressed: () => Navigator.pop(ctx, true), child: Text('Guardar', style: AppTypography.labelMedium(accent))),
      ],
    ),
  );

  final newName = nameCtrl.text.trim();
  final newDesc = descCtrl.text.trim();
  WidgetsBinding.instance.addPostFrameCallback((_) {
    nameCtrl.dispose();
    descCtrl.dispose();
  });

  if (result == true) {
    await ref.read(profileProvider.notifier).updateRideMetadata(rideId, newName, newDesc);
  }
}

class _DetailStat extends StatelessWidget {
  final String label;
  final String value;
  const _DetailStat(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(value, style: AppTypography.bodyLarge(
          Theme.of(context).brightness == Brightness.dark ? JuegaColors.darkPrimary : JuegaColors.lightPrimary)),
        Text(label, style: AppTypography.labelSmall(
          Theme.of(context).brightness == Brightness.dark ? JuegaColors.darkTextMuted : JuegaColors.lightTextMuted)),
      ]));
  }
}

class _DialogButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final bool filled;
  final VoidCallback? onTap;

  const _DialogButton({required this.label, required this.icon, required this.color, this.filled = false, this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: filled ? double.infinity : null,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: filled ? color.withValues(alpha: 0.1) : JuegaColors.transparent,
            border: Border.all(color: color.withValues(alpha: filled ? 0.0 : 0.4)),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(icon, size: 16, color: color),
            const SizedBox(width: 6),
            Text(label, style: AppTypography.labelMedium(color)),
          ])),
      ));
  }
}
