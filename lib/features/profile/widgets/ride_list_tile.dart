import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/design_tokens/app_spacing.dart';
import '../../../core/design_tokens/app_radius.dart';
import '../../../core/design_tokens/app_icons.dart';
import '../../../shared/models/ride_item.dart';
import '../../../shared/widgets/premium_card.dart';
import 'package:hakuy/generated/l10n/app_localizations.dart';

class RideListTile extends StatelessWidget {
  final RideItem ride;
  final Color accent;
  final Color text;
  final Color muted;
  final VoidCallback onTap;

  const RideListTile({
    super.key,
    required this.ride,
    required this.accent,
    required this.text,
    required this.muted,
    required this.onTap,
  });

  static IconData _visibilityIcon(String visibility) => switch (visibility) {
        'public' => Icons.public,
        'friends' => Icons.group_outlined,
        _ => Icons.lock_outline,
      };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final distM = ride.distanceM;
    final durS = ride.durationS;
    final started = ride.startedAt;
    final visibility = ride.visibility;
    final name = ride.name;
    final beast = ride.beastModeTriggered;

    final distKm = distM / 1000;
    final durMin = durS ~/ 60;
    final durStr = '$durMin min';
    String dateStr = '';
    if (started != null) {
      dateStr = DateFormat('dd MMM', 'es').format(started);
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: GestureDetector(
        onTap: onTap,
        child: PremiumCard(
          padding: const EdgeInsets.all(AppSpacing.md),
          borderRadius: AppRadius.card,
          child: Row(
            children: [
              Container(
                width: 44, height: 44,
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: Icon(
                  beast ? Icons.local_fire_department : Icons.directions_bike,
                  color: beast ? HakuyColors.beastAccent : accent,
                  size: 22,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name ?? l10n.unnamedRide,
                      style: AppTypography.bodyLarge(text),
                      maxLines: 1, overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 2),
                    Text('${distKm.toStringAsFixed(1)} km • $durStr • $dateStr',
                      style: AppTypography.labelSmall(muted)),
                  ],
                ),
              ),
              Icon(_visibilityIcon(visibility), size: AppIconSizes.md, color: muted),
              const SizedBox(width: AppSpacing.sm),
              Icon(Icons.chevron_right, size: AppIconSizes.md, color: muted),
            ],
          ),
        ),
      ).animate().fadeIn(),
    );
  }
}
