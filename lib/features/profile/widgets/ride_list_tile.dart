import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/design_tokens/app_spacing.dart';
import '../../../core/design_tokens/app_radius.dart';
import '../../../core/design_tokens/app_icons.dart';
import '../../../shared/widgets/premium_card.dart';
import 'package:juega/generated/l10n/app_localizations.dart';

class RideListTile extends StatelessWidget {
  final Map<String, dynamic> ride;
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

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final distM = (ride['distance_m'] as num?)?.toDouble() ?? 0;
    final durS = (ride['duration_s'] as num?)?.toInt() ?? 0;
    final started = ride['started_at'] as String?;
    final isPub = (ride['is_public'] as bool?) ?? false;
    final name = ride['name'] as String?;
    final beast = (ride['beast_mode_triggered'] as bool?) ?? false;

    final distKm = distM / 1000;
    final durMin = durS ~/ 60;
    final durStr = '$durMin min';
    String dateStr = '';
    if (started != null) {
      final dt = DateTime.parse(started);
      dateStr = DateFormat('dd MMM', 'es').format(dt);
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
                  color: beast ? JuegaColors.beastAccent : accent,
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
              Icon(isPub ? Icons.public : Icons.lock_outline, size: AppIconSizes.md, color: muted),
              const SizedBox(width: AppSpacing.sm),
              Icon(Icons.chevron_right, size: AppIconSizes.md, color: muted),
            ],
          ),
        ),
      ).animate().fadeIn(),
    );
  }
}
