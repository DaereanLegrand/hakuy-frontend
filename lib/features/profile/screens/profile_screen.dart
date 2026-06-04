import 'package:cached_network_image/cached_network_image.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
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
      ref.read(profileProvider.notifier).fetchProfile();
      ref.read(profileProvider.notifier).fetchRideStats();
      ref.read(plannedRouteProvider.notifier).fetchRoutes();
    });
  }

  @override
  void dispose() {
    debugPrint('[JUEGA][SCREEN]: ProfileScreen destroyed');
    super.dispose();
  }

  Future<void> _pickAvatar() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.image, allowMultiple: false, withData: true,
      );
      if (result == null || result.files.isEmpty) return;

      final file = result.files.first;
      final bytes = file.bytes;
      if (bytes == null || bytes.isEmpty) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('No se pudo leer la imagen.')),
          );
        }
        return;
      }
      await ref.read(profileProvider.notifier).uploadAvatar('avatar.jpg', bytes);
    } catch (e, stack) {
      debugPrint('Avatar picker error: $e\n$stack');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error al cambiar avatar: $e')),
        );
      }
    }
  }

  Future<void> _editDisplayName(String current) async {
    final controller = TextEditingController(text: current);
    final newName = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Editar nombre'),
        content: TextField(
          controller: controller, autofocus: true,
          decoration: const InputDecoration(hintText: 'Tu nombre de jugador'),
          textCapitalization: TextCapitalization.words,
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancelar')),
          TextButton(onPressed: () => Navigator.pop(ctx, controller.text.trim()), child: const Text('Guardar')),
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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: isDark ? JuegaColors.darkSurface : JuegaColors.lightSurface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('Eliminar ruta',
            style: AppTypography.headlineSmall(
                isDark ? JuegaColors.darkPrimary : JuegaColors.lightPrimary)),
        content: Text('¿Eliminar "$name"?',
            style: AppTypography.bodyMedium(
                isDark ? JuegaColors.darkTextMuted : JuegaColors.lightTextMuted)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text('Cancelar',
                style: AppTypography.labelMedium(
                    isDark ? JuegaColors.darkTextMuted : JuegaColors.lightTextMuted)),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text('Eliminar',
                style: AppTypography.labelMedium(JuegaColors.error)),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    final success = await ref.read(plannedRouteProvider.notifier).deleteRoute(id);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(success ? 'Ruta eliminada' : 'Error al eliminar la ruta'),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg     = isDark ? JuegaColors.darkBackground  : JuegaColors.lightBackground;
    final text   = isDark ? JuegaColors.darkPrimary     : JuegaColors.lightPrimary;
    final muted  = isDark ? JuegaColors.darkTextMuted   : JuegaColors.lightTextMuted;
    final accent = isDark ? JuegaColors.darkAccentBright : JuegaColors.lightAccent;

    final user = ref.watch(currentUserProvider);
    final profileState = ref.watch(profileProvider);
    final plannedRoutesState = ref.watch(plannedRouteProvider);
    final profile = profileState.profile;
    final stats = profileState.rideStats;

    final displayName = (profile?['display_name'] as String?) ?? user?.email?.split('@').first ?? 'Jugador';
    final avatarUrl = profile?['avatar_url'] as String?;
    final prismaShards = (profile?['prisma_shards'] as int?) ?? 0;
    final activityType = (profile?['activity_type'] as String?) ?? 'bike';

    final activityLabel = switch (activityType) {
      'bike' => 'Ciclista', 'run' => 'Corredor', 'both' => 'Multideporte', _ => 'Ciclista',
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
                        const SizedBox(height: 20),
                        Hero(
                          tag: 'profile_avatar',
                          child: GestureDetector(
                            onTap: _pickAvatar,
                            child: Container(
                              padding: const EdgeInsets.all(4),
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
                        const SizedBox(height: 12),
                        GestureDetector(
                          onTap: () => _editDisplayName(displayName),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center, mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(displayName, style: AppTypography.headlineLarge(text)),
                              const SizedBox(width: 6),
                              Icon(Icons.edit, size: 16, color: muted),
                            ],
                          ),
                        ).animate().fadeIn(delay: 200.ms),
                        Text('$activityLabel • Rango V', style: AppTypography.labelMedium(accent))
                            .animate().fadeIn(delay: 300.ms),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          if (profileState.loading)
            const SliverToBoxAdapter(
              child: Padding(padding: EdgeInsets.all(24), child: Center(child: CircularProgressIndicator())),
            ),

          if (profileState.error != null)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text('Error: ${profileState.error}',
                  style: AppTypography.bodySmall(JuegaColors.error), textAlign: TextAlign.center),
              ),
            ),

          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
            sliver: SliverToBoxAdapter(
              child: Row(
                children: [
                  _StatCard(label: 'km / mes', value: _formatDistance(stats.totalDistanceM), isDark: isDark, accent: accent),
                  const SizedBox(width: 12),
                  _StatCard(label: 'Shards', value: '$prismaShards 🔮', isDark: isDark, accent: accent),
                  const SizedBox(width: 12),
                  _StatCard(label: 'Carreras', value: '${stats.totalRides} 🔥', isDark: isDark, accent: accent),
                ],
              ).animate(delay: 400.ms).fadeIn().slideY(begin: 0.1),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 32)),

          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverToBoxAdapter(
              child: Row(
                children: [
                  Text('Colección de Prismas', style: AppTypography.headlineMedium(text)),
                  const Spacer(), Text('0 / 24', style: AppTypography.labelSmall(muted)),
                ],
              ).animate(delay: 500.ms).fadeIn(),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 16)),

          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverToBoxAdapter(
              child: PremiumCard(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Icon(Icons.diamond_outlined, size: 40, color: muted),
                    const SizedBox(height: 8),
                    Text('Aún no tienes prismas', style: AppTypography.bodyMedium(muted)),
                    const SizedBox(height: 4),
                    Text('Completa carreras para descubrirlos en el mapa.',
                      style: AppTypography.bodySmall(muted), textAlign: TextAlign.center),
                  ],
                ),
              ).animate(delay: 500.ms).fadeIn(),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 32)),

          // ── Rutas creadas ───────────────────────────────────
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverToBoxAdapter(
              child: Row(
                children: [
                  Text('Rutas creadas', style: AppTypography.headlineMedium(text)),
                  const Spacer(),
                  GestureDetector(
                    onTap: () => context.push(Routes.plannedRouteEditor),
                    child: Icon(Icons.add, size: 24, color: accent),
                  ),
                ],
              ).animate(delay: 500.ms).fadeIn(),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 16)),

          if (plannedRoutesState.routes.isEmpty)
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverToBoxAdapter(
                child: PremiumCard(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      Icon(Icons.route, size: 40, color: muted),
                      const SizedBox(height: 8),
                      Text('Sin rutas planificadas', style: AppTypography.bodyMedium(muted)),
                      const SizedBox(height: 4),
                      Text('Planifica tus rutas con anticipación\npara tenerlas siempre a mano.',
                        style: AppTypography.bodySmall(muted), textAlign: TextAlign.center),
                    ],
                  ),
                ).animate(delay: 500.ms).fadeIn(),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
              sliver: SliverList.builder(
                itemCount: plannedRoutesState.routes.length,
                itemBuilder: (_, i) {
                  final r = plannedRoutesState.routes[i];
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

          const SliverToBoxAdapter(child: SizedBox(height: 32)),

          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverToBoxAdapter(
              child: Text('Actividad reciente', style: AppTypography.headlineMedium(text))
                  .animate(delay: 600.ms).fadeIn(),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 16)),

          if (profileState.rides.isEmpty)
            SliverPadding(
              padding: EdgeInsets.fromLTRB(20, 0, 20, MainShell.navBarInset(context)),
              sliver: SliverToBoxAdapter(
                child: PremiumCard(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      Icon(Icons.directions_bike, size: 40, color: muted),
                      const SizedBox(height: 8),
                      Text('Sin actividad reciente', style: AppTypography.bodyMedium(muted)),
                      const SizedBox(height: 4),
                      Text('Tus próximas carreras aparecerán aquí.',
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
                itemCount: profileState.rides.length,
                itemBuilder: (_, i) {
                  final r = profileState.rides[i];
                  return RideListTile(
                    ride: r, accent: accent, text: text, muted: muted,
                    onTap: () => showRideDetail(context, ref, r['id'] as String, isOwner: true),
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
  final bool isDark;
  final Color accent;

  const _StatCard({required this.label, required this.value, required this.isDark, required this.accent});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: PremiumCard(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(value, style: AppTypography.headlineMedium(accent)),
            const SizedBox(height: 4),
            Text(label,
              style: AppTypography.labelSmall(isDark ? JuegaColors.darkTextMuted : JuegaColors.lightTextMuted)),
          ],
        ),
      ),
    );
  }
}
