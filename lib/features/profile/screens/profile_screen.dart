import 'package:cached_network_image/cached_network_image.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/extensions/juega_theme_context.dart';
import '../../../core/extensions/error_mapper.dart';
import '../../../core/design_tokens/app_spacing.dart';
import '../../../core/design_tokens/app_radius.dart';
import '../../../core/design_tokens/app_icons.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/router/app_router.dart';
import '../../auth/providers/auth_provider.dart';
import '../providers/profile_provider.dart';
import '../providers/planned_route_provider.dart';
import '../widgets/ride_detail_sheet.dart';
import '../widgets/ride_list_tile.dart';
import '../widgets/planned_route_list_tile.dart';
import '../../../shared/widgets/main_shell.dart';
import '../../../shared/widgets/premium_card.dart';
import 'package:juega/generated/l10n/app_localizations.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    debugPrint('[JUEGA][SCREEN]: ProfileScreen loaded');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.invalidate(profileProvider);
      ref.invalidate(plannedRouteProvider);
    });
  }

  @override
  void dispose() {
    debugPrint('[JUEGA][SCREEN]: ProfileScreen destroyed');
    super.dispose();
  }

  Future<void> _pickAvatar() async {
    final l10n = AppLocalizations.of(context);
    try {
      final result = await FilePicker.pickFiles(
        type: FileType.image, allowMultiple: false, withData: true,
      );
      if (result == null || result.files.isEmpty) return;

      final file = result.files.first;
      final bytes = file.bytes;
      if (bytes == null || bytes.isEmpty) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.imageReadError)),
          );
        }
        return;
      }
      await ref.read(profileProvider.notifier).uploadAvatar('avatar.jpg', bytes);
    } catch (e, stack) {
      debugPrint('Avatar picker error: $e\n$stack');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.avatarUploadError(e.toAppError().message))),
        );
      }
    }
  }

  Future<void> _editDisplayName(String current) async {
    final l10n = AppLocalizations.of(context);
    final controller = TextEditingController(text: current);
    final newName = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.editName),
        content: TextField(
          controller: controller, autofocus: true,
          decoration: InputDecoration(hintText: l10n.yourPlayerName),
          textCapitalization: TextCapitalization.words,
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l10n.cancel)),
          TextButton(onPressed: () => Navigator.pop(ctx, controller.text.trim()), child: Text(l10n.save)),
        ],
      ),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) => controller.dispose());
    if (newName != null && newName.isNotEmpty) {
      await ref.read(profileProvider.notifier).updateProfile({'display_name': newName});
    }
  }

  String _formatDistance(double meters) {
    if (meters >= 1000) return '${(meters / 1000).toStringAsFixed(1)} km';
    return '${meters.toStringAsFixed(0)} m';
  }

  Future<void> _confirmDeletePlannedRoute(String id, String name) async {
    final colors = context.juegaColors;
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: colors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.xl)),
        title: Text(l10n.deleteRoute,
            style: AppTypography.headlineSmall(colors.primary)),
        content: Text(l10n.confirmDeleteRoute(name),
            style: AppTypography.bodyMedium(colors.textMuted)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.cancel,
                style: AppTypography.labelMedium(colors.textMuted)),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(l10n.delete,
                style: AppTypography.labelMedium(colors.error)),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    final success = await ref.read(plannedRouteProvider.notifier).deleteRoute(id);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(success ? l10n.routeDeleted : l10n.routeDeleteError),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.md)),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.juegaColors;
    final l10n = AppLocalizations.of(context);
    final bg     = colors.background;
    final text   = colors.primary;
    final muted  = colors.textMuted;
    final accent = colors.accent;

    final user = ref.watch(currentUserProvider);
    final profileAsync = ref.watch(profileProvider);
    final plannedRoutesAsync = ref.watch(plannedRouteProvider);
    final plannedRoutes = plannedRoutesAsync.valueOrNull ?? [];

    if (profileAsync.isLoading && profileAsync.valueOrNull == null) {
      return Scaffold(
        backgroundColor: bg,
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    if (profileAsync.hasError && profileAsync.valueOrNull == null) {
      return Scaffold(
        backgroundColor: bg,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(profileAsync.error?.toAppError().message ?? 'Algo salió mal',
                  style: AppTypography.bodyMedium(colors.error), textAlign: TextAlign.center),
                const SizedBox(height: 16),
                TextButton(
                  onPressed: () => ref.invalidate(profileProvider),
                  child: Text(l10n.retry),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final data = profileAsync.valueOrNull!;
    final profile = data.profile;
    final stats = data.rideStats;

    final displayName = profile.displayName ?? user?.email?.split('@').first ?? l10n.profileDefaultName;
    final avatarUrl = profile.avatarUrl;
    final prismaShards = profile.prismaShards;
    final activityType = profile.activityType;

    final activityLabel = switch (activityType) {
      'bike' => l10n.activityBike, 'run' => l10n.activityRun, 'both' => l10n.activityMulti, _ => l10n.activityBike,
    };

    return Scaffold(
      backgroundColor: bg,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 240,
            backgroundColor: bg,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Positioned(
                    top: -40, right: -40,
                    child: Container(
                      width: 200, height: 200,
                      decoration: BoxDecoration(
                        color: accent.withValues(alpha: 0.1), shape: BoxShape.circle,
                      ),
                    ).animate(onPlay: (c) => c.repeat(reverse: true))
                     .scale(begin: const Offset(1, 1), end: const Offset(1.5, 1.5), duration: 10.seconds),
                  ),
                  SafeArea(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(height: AppSpacing.lg - 4),
                        Hero(
                          tag: 'profile_avatar',
                          child: GestureDetector(
                            onTap: _pickAvatar,
                            child: Container(
                              padding: const EdgeInsets.all(AppSpacing.xs),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle, border: Border.all(color: accent, width: 2),
                              ),
                              child: CircleAvatar(
                                radius: 44,
                                backgroundColor: accent.withValues(alpha: 0.15),
                                backgroundImage: avatarUrl != null ? CachedNetworkImageProvider(avatarUrl) : null,
                                child: avatarUrl == null
                                    ? Text((user?.email?.substring(0, 1) ?? 'J').toUpperCase(),
                                        style: AppTypography.displayLarge(accent))
                                    : null,
                              ),
                            ),
                          ),
                        ).animate().fadeIn().scale(duration: 400.ms, curve: Curves.easeOutBack),
                        const SizedBox(height: AppSpacing.sm + 4),
                        GestureDetector(
                          onTap: () => _editDisplayName(displayName),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center, mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(displayName, style: AppTypography.headlineLarge(text)),
                              const SizedBox(width: AppSpacing.xs + 2),
                              Icon(Icons.edit, size: AppIconSizes.sm, color: muted),
                            ],
                          ),
                        ).animate().fadeIn(delay: 200.ms),
                        Text(l10n.profileRank(activityLabel), style: AppTypography.labelMedium(accent))
                            .animate().fadeIn(delay: 300.ms),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.fromLTRB(AppSpacing.lg - 4, AppSpacing.sm + 2, AppSpacing.lg - 4, 0),
            sliver: SliverToBoxAdapter(
              child: Row(
                children: [
                  _StatCard(label: l10n.statsKmPerMonth, value: _formatDistance(stats.totalDistanceM), muted: muted, accent: accent),
                  const SizedBox(width: AppSpacing.sm + 4),
                  _StatCard(label: l10n.statsShards, value: '$prismaShards 🔮', muted: muted, accent: accent),
                  const SizedBox(width: AppSpacing.sm + 4),
                  _StatCard(label: l10n.statsRides, value: '${stats.totalRides} 🔥', muted: muted, accent: accent),
                ],
              ).animate(delay: 400.ms).fadeIn().slideY(begin: 0.1),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.xl)),

          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg - 4),
            sliver: SliverToBoxAdapter(
              child: Row(
                children: [
                  Text(l10n.prismaCollection, style: AppTypography.headlineMedium(text)),
                  const Spacer(), Text(l10n.prismaProgress, style: AppTypography.labelSmall(muted)),
                ],
              ).animate(delay: 500.ms).fadeIn(),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 16)),

          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg - 4),
            sliver: SliverToBoxAdapter(
              child: PremiumCard(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  children: [
                    Icon(Icons.diamond_outlined, size: AppSpacing.avatar, color: muted),
                    const SizedBox(height: AppSpacing.sm),
                    Text(l10n.noPrismasYet, style: AppTypography.bodyMedium(muted)),
                    const SizedBox(height: AppSpacing.xs),
                    Text(l10n.noPrismasHint,
                      style: AppTypography.bodySmall(muted), textAlign: TextAlign.center),
                  ],
                ),
              ).animate(delay: 500.ms).fadeIn(),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.xl)),

          // ── Rutas creadas ───────────────────────────────────
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverToBoxAdapter(
              child: Row(
                children: [
                  Text(l10n.plannedRoutes, style: AppTypography.headlineMedium(text)),
                  const Spacer(),
                  GestureDetector(
                    onTap: () => context.push(Routes.plannedRouteEditor),
                    child: Icon(Icons.add, size: AppIconSizes.lg, color: accent),
                  ),
                ],
              ).animate(delay: 500.ms).fadeIn(),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.md)),

          if (plannedRoutes.isEmpty)
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg - 4),
              sliver: SliverToBoxAdapter(
                child: PremiumCard(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    children: [
                      Icon(Icons.route, size: AppSpacing.avatar, color: muted),
                      const SizedBox(height: AppSpacing.sm),
                      Text(l10n.noPlannedRoutes, style: AppTypography.bodyMedium(muted)),
                      const SizedBox(height: AppSpacing.xs),
                      Text(l10n.noPlannedRoutesHint,
                        style: AppTypography.bodySmall(muted), textAlign: TextAlign.center),
                    ],
                  ),
                ).animate(delay: 500.ms).fadeIn(),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(AppSpacing.lg - 4, 0, AppSpacing.lg - 4, 0),
              sliver: SliverList.builder(
                itemCount: plannedRoutes.length,
                itemBuilder: (_, i) {
                  final r = plannedRoutes[i];
                  return PlannedRouteListTile(
                    route: r,
                    accent: accent,
                    text: text,
                    muted: muted,
                    onTap: () => context.push('${Routes.plannedRouteEditor}?routeId=${r.id}'),
                    onDelete: () => _confirmDeletePlannedRoute(r.id, r.name),
                  );
                },
              ),
            ),

          const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.xl)),

          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg - 4),
            sliver: SliverToBoxAdapter(
              child: Text(l10n.recentActivity, style: AppTypography.headlineMedium(text))
                  .animate(delay: 600.ms).fadeIn(),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.md)),

          if (data.rides.isEmpty)
            SliverPadding(
              padding: EdgeInsets.fromLTRB(AppSpacing.lg - 4, 0, AppSpacing.lg - 4, MainShell.navBarInset(context)),
              sliver: SliverToBoxAdapter(
                child: PremiumCard(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    children: [
                      Icon(Icons.directions_bike, size: AppSpacing.avatar, color: muted),
                      const SizedBox(height: AppSpacing.sm),
                      Text(l10n.noRecentActivity, style: AppTypography.bodyMedium(muted)),
                      const SizedBox(height: AppSpacing.xs),
                      Text(l10n.noRecentActivityHint,
                        style: AppTypography.bodySmall(muted), textAlign: TextAlign.center),
                    ],
                  ),
                ).animate(delay: 600.ms).fadeIn(),
              ),
            )
          else
            SliverPadding(
              padding: EdgeInsets.fromLTRB(20, 0, 20, MainShell.navBarInset(context)),
              sliver: SliverList.builder(
                itemCount: data.rides.length,
                itemBuilder: (_, i) {
                  final r = data.rides[i];
                  return RideListTile(
                    ride: r, accent: accent, text: text, muted: muted,
                    onTap: () => showRideDetail(context, ref, r.id, isOwner: true),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final Color muted;
  final Color accent;

  const _StatCard({required this.label, required this.value, required this.muted, required this.accent});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: PremiumCard(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm + 4, vertical: AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(value, style: AppTypography.headlineMedium(accent)),
            const SizedBox(height: AppSpacing.xs),
            Text(label,
              style: AppTypography.labelSmall(muted)),
          ],
        ),
      ),
    );
  }
}
