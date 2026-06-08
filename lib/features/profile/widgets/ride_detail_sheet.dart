import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/extensions/juega_theme_context.dart';
import '../../../core/design_tokens/app_spacing.dart';
import '../../../core/design_tokens/app_radius.dart';
import '../../../core/design_tokens/app_icons.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/services/supabase_config.dart';
import '../../../shared/widgets/premium_card.dart';
import '../../../features/social/widgets/ride_route_preview.dart';
import '../providers/profile_provider.dart';
import 'package:juega/generated/l10n/app_localizations.dart';

void showRideDetail(BuildContext context, WidgetRef ref, String rideId, {bool isOwner = false}) {
  showDialog(
    context: context,
    builder: (ctx) => ProviderScope(
      child: _RideDetailContent(
        rideId: rideId, isOwner: isOwner,
      ),
    ),
  );
}

class _RideDetailContent extends ConsumerStatefulWidget {
  final String rideId;
  final bool isOwner;

  const _RideDetailContent({
    required this.rideId, required this.isOwner,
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
    final colors = context.juegaColors;

    return Dialog(
      backgroundColor: colors.surface,
      insetPadding: const EdgeInsets.all(AppSpacing.lg),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.85,
          minWidth: 300,
          maxWidth: 500,
        ),
        child: PremiumCard(
          padding: const EdgeInsets.all(AppSpacing.lg),
          borderRadius: AppRadius.xxl,
          blur: 0,
          child: _loading
              ? SizedBox(
                  height: 120,
                  child: Center(
                    child: CircularProgressIndicator(color: colors.accent),
                  ),
                )
              : _error != null
                  ? _ErrorView(error: _error!, onRetry: _fetch, colors: colors)
                  : _ride == null
                      ? _NotFoundView(colors: colors)
                      : _RideContent(
                          ride: _ride!, photoUrls: _photoUrls, isOwner: widget.isOwner,
                          ref: ref, colors: colors, onRefresh: _fetch,
                        ),
        ),
      ),
    );
  }
}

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
    final l10n = AppLocalizations.of(context);
    final distKm = distanceMeters / 1000;
    final durMin = durationSeconds ~/ 60;
    final durSec = durationSeconds % 60;
    final durStr = '$durMin:${durSec.toString().padLeft(2, '0')}';

    return Column(children: [
      Row(children: [
        _DetailStat(l10n.statDistance, '${distKm.toStringAsFixed(2)} km'),
        const SizedBox(width: AppSpacing.md),
        _DetailStat(l10n.statDuration, durStr),
      ]),
      const SizedBox(height: AppSpacing.sm + 4),
      Row(children: [
        _DetailStat(l10n.statAvgSpeed, '${avgSpeedKmh.toStringAsFixed(1)} km/h'),
        const SizedBox(width: AppSpacing.md),
        _DetailStat(l10n.statMaxSpeed, '${maxSpeedKmh.toStringAsFixed(1)} km/h'),
      ]),
      const SizedBox(height: AppSpacing.sm + 4),
      Row(children: [
        _DetailStat(l10n.statElevation, '+${elevationGainM.toStringAsFixed(0)} m'),
        const SizedBox(width: AppSpacing.md),
        _DetailStat(l10n.statBeastMode, beastModeTriggered ? l10n.yes : l10n.no),
      ]),
    ]);
  }
}

class _RideContent extends StatelessWidget {
  final Map<String, dynamic> ride;
  final List<String>? photoUrls;
  final bool isOwner;
  final WidgetRef ref;
  final JuegaColorScheme colors;
  final VoidCallback onRefresh;

  const _RideContent({
    required this.ride, this.photoUrls, required this.isOwner, required this.ref,
    required this.colors, required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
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
            const SizedBox(width: AppSpacing.sm),
            Expanded(child: Text(ride['name'] as String? ?? l10n.unnamedRide,
                style: AppTypography.headlineSmall(colors.accent))),
            Icon(isPub ? Icons.public : Icons.lock_outline, size: AppIconSizes.xs + 6, color: colors.textMuted),
          ]),
          const SizedBox(height: AppSpacing.xs),
          if ((ride['description'] as String?)?.isNotEmpty == true)
            Padding(padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: Text(ride['description'] as String, style: AppTypography.bodyMedium(colors.textMuted))),
          Text(dateStr, style: AppTypography.labelSmall(colors.textMuted)),
          const SizedBox(height: AppSpacing.md),
          RideStatsDisplay(
            distanceMeters: distM, durationSeconds: durS,
            avgSpeedKmh: avgSpd, maxSpeedKmh: maxSpd,
            elevationGainM: elev, beastModeTriggered: beast,
            accent: colors.accent, text: colors.accent, muted: colors.textMuted,
          ),
          const SizedBox(height: AppSpacing.md),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.md),
            child: SizedBox(
              height: 180,
              width: double.infinity,
              child: RideRoutePreview(rideId: rideId),
            ),
          ),

          if (photoUrls != null && photoUrls!.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.md),
            SizedBox(
              height: 120,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: photoUrls!.length,
                itemBuilder: (_, i) => Padding(
                  padding: const EdgeInsets.only(right: AppSpacing.sm),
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
            const SizedBox(height: AppSpacing.md + 4),
            Row(children: [
              Expanded(
                child: _DialogButton(label: l10n.edit, icon: Icons.edit, color: colors.accent, onTap: () async {
                  final navigator = Navigator.of(context);
                  await _showEditRideDialog(context, ref, rideId,
                    ride['name'] as String? ?? '', ride['description'] as String? ?? '');
                  if (context.mounted) navigator.pop();
                  onRefresh();
                }),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _DialogButton(label: l10n.delete, icon: Icons.delete_outline, color: JuegaColors.error,
                  onTap: () async {
                    final navigator = Navigator.of(context);
                    final conf = await showDialog<bool>(context: context, builder: (c) {
                      final cColors = context.juegaColors;
                      final cL10n = AppLocalizations.of(context);
                      return AlertDialog(
                        backgroundColor: cColors.surface,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.xl)),
                        title: Text(cL10n.confirmDeleteRide, style: AppTypography.headlineSmall(cColors.primary)),
                        content: Text(cL10n.deletePermanentWarning, style: AppTypography.bodyMedium(cColors.textMuted)),
                        actions: [
                          TextButton(onPressed: () => Navigator.pop(c, false), child: Text(cL10n.cancel, style: AppTypography.labelMedium(cColors.textMuted))),
                          TextButton(onPressed: () => Navigator.pop(c, true), child: Text(cL10n.delete, style: AppTypography.labelMedium(JuegaColors.error))),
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
          const SizedBox(height: AppSpacing.sm),
          _DialogButton(label: l10n.close, icon: Icons.close, color: colors.textMuted, filled: true,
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
          Positioned(top: AppSpacing.md, right: AppSpacing.md,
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
  final JuegaColorScheme colors;
  const _ErrorView({required this.error, required this.onRetry, required this.colors});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Padding(padding: const EdgeInsets.all(40),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Icon(Icons.error_outline, size: 40, color: colors.textMuted),
        const SizedBox(height: AppSpacing.sm + 4),
        Text(error, style: AppTypography.bodySmall(JuegaColors.warning), textAlign: TextAlign.center),
        const SizedBox(height: AppSpacing.md),
        TextButton(onPressed: onRetry, child: Text(l10n.retry, style: AppTypography.labelMedium(colors.textMuted))),
      ]));
  }
}

class _NotFoundView extends StatelessWidget {
  final JuegaColorScheme colors;
  const _NotFoundView({required this.colors});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Padding(padding: const EdgeInsets.all(40),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Icon(Icons.search_off, size: 40, color: colors.textMuted),
        const SizedBox(height: AppSpacing.sm),
        Text(l10n.rideNotFound, style: AppTypography.bodyMedium(colors.textMuted)),
      ]));
  }
}

Future<void> _showEditRideDialog(BuildContext context, WidgetRef ref, String rideId, String name, String desc) async {
  final colors = context.juegaColors;
  final l10n = AppLocalizations.of(context);
  final nameCtrl = TextEditingController(text: name);
  final descCtrl = TextEditingController(text: desc);

  final result = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      backgroundColor: colors.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.xl)),
      title: Text(l10n.editRideTitle, style: AppTypography.headlineSmall(colors.primary)),
      content: ConstrainedBox(constraints: const BoxConstraints(minWidth: 300), child: Column(mainAxisSize: MainAxisSize.min, children: [
        TextField(
          controller: nameCtrl, maxLength: 100,
          style: AppTypography.bodyLarge(colors.primary),
          decoration: InputDecoration(hintText: l10n.rideName, hintStyle: AppTypography.bodyMedium(colors.textMuted),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm + 4, vertical: AppSpacing.sm + 4)),
        ),
        const SizedBox(height: AppSpacing.sm + 4),
        TextField(
          controller: descCtrl, maxLength: 250, maxLines: 3,
          style: AppTypography.bodyMedium(colors.primary),
          decoration: InputDecoration(hintText: l10n.rideDescription, hintStyle: AppTypography.bodyMedium(colors.textMuted),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm + 4, vertical: AppSpacing.sm + 4)),
        ),
      ])),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l10n.cancel, style: AppTypography.labelMedium(colors.textMuted))),
        TextButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l10n.save, style: AppTypography.labelMedium(colors.accent))),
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
    final colors = context.juegaColors;
    return Expanded(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(value, style: AppTypography.bodyLarge(colors.primary)),
        Text(label, style: AppTypography.labelSmall(colors.textMuted)),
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
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm + 4),
          decoration: BoxDecoration(
            color: filled ? color.withValues(alpha: 0.1) : JuegaColors.transparent,
            border: Border.all(color: color.withValues(alpha: filled ? 0.0 : 0.4)),
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(icon, size: AppIconSizes.md, color: color),
            const SizedBox(width: 6),
            Text(label, style: AppTypography.labelMedium(color)),
          ])),
      ));
  }
}
