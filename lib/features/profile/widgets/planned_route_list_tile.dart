import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/design_tokens/app_spacing.dart';
import '../../../core/design_tokens/app_radius.dart';
import '../../../core/design_tokens/app_icons.dart';
import '../../../shared/widgets/premium_card.dart';
import '../../../shared/models/planned_route.dart';

class PlannedRouteListTile extends StatelessWidget {
  final PlannedRoute route;
  final Color accent;
  final Color text;
  final Color muted;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const PlannedRouteListTile({
    super.key,
    required this.route,
    required this.accent,
    required this.text,
    required this.muted,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final dateStr = DateFormat('dd MMM', 'es').format(route.createdAt);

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
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: Icon(Icons.route, color: accent, size: AppIconSizes.lg),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      route.name,
                      style: AppTypography.bodyLarge(text),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${route.points.length} puntos \u2022 ${PlannedRoute.calculateTotalDistanceKm(route.points).toStringAsFixed(2)} km \u2022 $dateStr',
                      style: AppTypography.labelSmall(muted),
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: onDelete,
                child: Icon(Icons.delete_outline, size: 18, color: JuegaColors.error),
              ),
              const SizedBox(width: AppSpacing.sm),
              Icon(Icons.chevron_right, size: AppIconSizes.md, color: muted),
            ],
          ),
        ),
      ).animate().fadeIn(),
    );
  }
}
