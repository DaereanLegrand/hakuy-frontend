import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/extensions/hakuy_theme_context.dart';
import '../../../core/extensions/error_mapper.dart';
import '../../../core/design_tokens/app_spacing.dart';
import '../../../core/design_tokens/app_radius.dart';
import '../../../core/design_tokens/app_icons.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/services/supabase_config.dart';
import '../../../shared/widgets/premium_card.dart';
import '../../../shared/widgets/hakuy_error_view.dart';
import '../../../shared/widgets/hakuy_alert_dialog.dart';
import '../../../features/social/widgets/ride_route_preview.dart';
import '../providers/profile_provider.dart';
import '../../../shared/models/ride_item.dart';
import 'package:hakuy/generated/l10n/app_localizations.dart';
import 'package:hakuy/core/constants/supabase_schema.dart';
import 'package:hakuy/core/constants/app_constants.dart';
import 'package:hakuy/shared/utils/time_obfuscation.dart';
import '../../social/providers/friend_profile_provider.dart';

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
  RideItem? _ride;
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
          .from(SupabaseSchema.rides)
          .select()
          .eq(SupabaseSchema.colId, widget.rideId)
          .maybeSingle();
      if (res != null && mounted) {
        setState(() { _ride = RideItem.fromJson(res); });
      }

      final photos = await SupabaseConfig.client
          .from(SupabaseSchema.ridePhotos)
          .select(SupabaseSchema.colPhotoUrl)
          .eq(SupabaseSchema.colRideId, widget.rideId)
          .order(SupabaseSchema.colCreatedAt);
      if (mounted) {
        // [E2EE-WS2] Photos live in a private bucket. Resolve each stored path
        // to a short-lived signed URL; a photo the caller may not read (RLS)
        // resolves to null and is dropped.
        final paths = (photos as List<dynamic>?)
                ?.map((p) => (p as Map<String, dynamic>)[SupabaseSchema.colPhotoUrl] as String?)
                .whereType<String>()
                .toList() ??
            const <String>[];
        final urls = <String>[];
        for (final path in paths) {
          try {
            final signed = await SupabaseConfig.signedRidePhotoUrl(path);
            if (signed != null) urls.add(signed);
          } catch (_) {
            // No read access (or object gone): skip silently.
          }
        }
        setState(() { _photoUrls = urls; });
      }
    } catch (e) {
      if (mounted) setState(() { _error = e.toAppError().message; });
    }
    if (mounted) setState(() { _loading = false; });
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.hakuyColors;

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
                  ? HakuyErrorView(message: _error!, onRetry: _fetch)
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
  final RideItem ride;
  final List<String>? photoUrls;
  final bool isOwner;
  final WidgetRef ref;
  final HakuyColorScheme colors;
  final VoidCallback onRefresh;

  const _RideContent({
    required this.ride, this.photoUrls, required this.isOwner, required this.ref,
    required this.colors, required this.onRefresh,
  });

  static IconData _visibilityIcon(String visibility) => switch (visibility) {
        'public' => Icons.public,
        'friends' => Icons.group_outlined,
        _ => Icons.lock_outline,
      };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final distM   = ride.distanceM;
    final durS    = ride.durationS;
    final avgSpd  = ride.avgSpeedKmh;
    final maxSpd  = ride.maxSpeedKmh;
    final elev    = ride.elevationGainM;
    final started = ride.startedAt;
    final beast   = ride.beastModeTriggered;
    final rideId  = ride.id;

    // [PRIV-010] Non-owner view: obfuscate the ride start time by the RIDE
    // AUTHOR's timeObfuscationMinutes setting (deterministic per ride_id seed).
    // Owner view keeps the exact timestamp. Defaults to the app default when
    // the author's profile cannot be loaded.
    final authorObfuscationMinutes = isOwner
        ? 0
        : (ride.userId != null
            ? (ref.watch(friendProfileProvider(ride.userId!)).value
                        ?.timeObfuscationMinutes ??
                    AppConstants.defaultTimeObfuscationMinutes)
            : AppConstants.defaultTimeObfuscationMinutes);

    final displayStarted = started != null && !isOwner
        ? TimeObfuscation.obfuscate(
            original: started,
            obfuscationMinutes: authorObfuscationMinutes,
            stabilitySeed: rideId,
          )
        : started;

    final dateStr = displayStarted != null
        ? DateFormat('dd MMM yyyy, HH:mm', 'es').format(displayStarted)
        : '—';

    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            const Icon(Icons.directions_bike, size: 24),
            const SizedBox(width: AppSpacing.sm),
            Expanded(child: Text(ride.name ?? l10n.unnamedRide,
                style: AppTypography.headlineSmall(colors.accent))),
            Icon(_visibilityIcon(ride.visibility), size: AppIconSizes.xs + 6, color: colors.textMuted),
          ]),
          const SizedBox(height: AppSpacing.xs),
          if (ride.description?.isNotEmpty == true)
            Padding(padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: Text(ride.description!, style: AppTypography.bodyMedium(colors.textMuted))),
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
                    ride.name ?? '', ride.description ?? '');
                  if (context.mounted) navigator.pop();
                  onRefresh();
                }),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _DialogButton(label: l10n.delete, icon: Icons.delete_outline, color: HakuyColors.error,
                  onTap: () async {
                    final navigator = Navigator.of(context);
                    final conf = await HakuyAlertDialog.show(
                      context,
                      title: l10n.confirmDeleteRide,
                      message: l10n.deletePermanentWarning,
                      confirmText: l10n.delete,
                      cancelText: l10n.cancel,
                      isDestructive: true,
                    );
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
      backgroundColor: HakuyColors.darkBackground,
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
              child: const Icon(Icons.close, color: HakuyColors.darkPrimary, size: 28),
            ),
          ),
        ],
      ),
    ),
  );
}

class _NotFoundView extends StatelessWidget {
  final HakuyColorScheme colors;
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
  final l10n = AppLocalizations.of(context);
  final nameCtrl = TextEditingController(text: name);
  final descCtrl = TextEditingController(text: desc);

  final result = await showDialog<bool>(
    context: context,
    builder: (ctx) {
      final cColors = context.hakuyColors;
      return HakuyAlertDialog(
        title: l10n.editRideTitle,
        content: ConstrainedBox(
          constraints: const BoxConstraints(minWidth: 300),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            TextField(
              controller: nameCtrl, maxLength: 100,
              style: AppTypography.bodyLarge(cColors.primary),
              decoration: InputDecoration(hintText: l10n.rideName, hintStyle: AppTypography.bodyMedium(cColors.textMuted),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm + 4, vertical: AppSpacing.sm + 4)),
            ),
            const SizedBox(height: AppSpacing.sm + 4),
            TextField(
              controller: descCtrl, maxLength: 250, maxLines: 3,
              style: AppTypography.bodyMedium(cColors.primary),
              decoration: InputDecoration(hintText: l10n.rideDescription, hintStyle: AppTypography.bodyMedium(cColors.textMuted),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm + 4, vertical: AppSpacing.sm + 4)),
            ),
          ]),
        ),
        confirmText: l10n.save,
        cancelText: l10n.cancel,
        onConfirm: () => Navigator.pop(ctx, true),
        onCancel: () => Navigator.pop(ctx, false),
      );
    },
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
    final colors = context.hakuyColors;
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
            color: filled ? color.withValues(alpha: 0.1) : HakuyColors.transparent,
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
