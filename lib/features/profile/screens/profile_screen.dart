import 'package:cached_network_image/cached_network_image.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../auth/providers/auth_provider.dart';
import '../providers/profile_provider.dart';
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
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(profileProvider.notifier).fetchProfile();
      ref.read(profileProvider.notifier).fetchRideStats();
    });
  }

  Future<void> _pickAvatar() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.image,
        allowMultiple: false,
        withData: true,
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

      // Use a fixed filename so upsert replaces the old avatar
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
      builder: (context) => AlertDialog(
        title: const Text('Editar nombre'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(hintText: 'Tu nombre de jugador'),
          textCapitalization: TextCapitalization.words,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, controller.text.trim()),
            child: const Text('Guardar'),
          ),
        ],
      ),
    );
    controller.dispose();

    if (newName != null && newName.isNotEmpty) {
      await ref.read(profileProvider.notifier).updateProfile({'display_name': newName});
    }
  }

  String _formatDistance(double meters) {
    if (meters >= 1000) return '${(meters / 1000).toStringAsFixed(1)} km';
    return '${meters.toStringAsFixed(0)} m';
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
    final profile = profileState.profile;
    final stats = profileState.rideStats;

    final displayName = (profile?['display_name'] as String?) ??
        user?.email?.split('@').first ??
        'Jugador';
    final avatarUrl = profile?['avatar_url'] as String?;
    final prismaShards = (profile?['prisma_shards'] as int?) ?? 0;
    final activityType = (profile?['activity_type'] as String?) ?? 'bike';

    final activityLabel = switch (activityType) {
      'bike' => 'Ciclista',
      'run' => 'Corredor',
      'both' => 'Multideporte',
      _ => 'Ciclista',
    };

    return Scaffold(
      backgroundColor: bg,
      body: CustomScrollView(
        slivers: [
          // ── Header ────────────────────────────────────────
          SliverAppBar(
            expandedHeight: 240,
            backgroundColor: bg,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Positioned(
                    top: -40,
                    right: -40,
                    child: Container(
                      width: 200,
                      height: 200,
                      decoration: BoxDecoration(
                        color: accent.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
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
                                shape: BoxShape.circle,
                                border: Border.all(color: accent, width: 2),
                              ),
                              child: CircleAvatar(
                                radius: 44,
                                backgroundColor: accent.withValues(alpha: 0.15),
                                backgroundImage: avatarUrl != null
                                    ? CachedNetworkImageProvider(avatarUrl)
                                    : null,
                                child: avatarUrl == null
                                    ? Text(
                                        (user?.email?.substring(0, 1) ?? 'J').toUpperCase(),
                                        style: AppTypography.displayLarge(accent),
                                      )
                                    : null,
                              ),
                            ),
                          ),
                        ).animate().fadeIn().scale(duration: 400.ms, curve: Curves.easeOutBack),
                        const SizedBox(height: 12),
                        GestureDetector(
                          onTap: () => _editDisplayName(displayName),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                displayName,
                                style: AppTypography.headlineLarge(text),
                              ),
                              const SizedBox(width: 6),
                              Icon(Icons.edit, size: 16, color: muted),
                            ],
                          ),
                        ).animate().fadeIn(delay: 200.ms),
                        Text(
                          '$activityLabel • Rango V',
                          style: AppTypography.labelMedium(accent),
                        ).animate().fadeIn(delay: 300.ms),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── Loading / Error ─────────────────────────────
          if (profileState.loading)
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Center(child: CircularProgressIndicator()),
              ),
            ),

          if (profileState.error != null)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  'Error: ${profileState.error}',
                  style: AppTypography.bodySmall(JuegaColors.error),
                  textAlign: TextAlign.center,
                ),
              ),
            ),

          // ── Stats Section ─────────────────────────────
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
            sliver: SliverToBoxAdapter(
              child: Row(
                children: [
                  _StatCard(
                    label: 'km / mes',
                    value: _formatDistance(stats.totalDistanceM),
                    isDark: isDark,
                    accent: accent,
                  ),
                  const SizedBox(width: 12),
                  _StatCard(
                    label: 'Shards',
                    value: '$prismaShards 🔮',
                    isDark: isDark,
                    accent: accent,
                  ),
                  const SizedBox(width: 12),
                  _StatCard(
                    label: 'Carreras',
                    value: '${stats.totalRides} 🔥',
                    isDark: isDark,
                    accent: accent,
                  ),
                ],
              ).animate(delay: 400.ms).fadeIn().slideY(begin: 0.1),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 32)),

          // ── Prisma Gallery Header ─────────────────────
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverToBoxAdapter(
              child: Row(
                children: [
                  Text('Colección de Prismas', style: AppTypography.headlineMedium(text)),
                  const Spacer(),
                  Text('0 / 24', style: AppTypography.labelSmall(muted)),
                ],
              ).animate(delay: 500.ms).fadeIn(),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 16)),

          // ── Empty Prisma State ────────────────────────
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverToBoxAdapter(
              child: PremiumCard(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Icon(Icons.diamond_outlined, size: 40, color: muted),
                    const SizedBox(height: 8),
                    Text(
                      'Aún no tienes prismas',
                      style: AppTypography.bodyMedium(muted),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Completa carreras para descubrirlos en el mapa.',
                      style: AppTypography.bodySmall(muted),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ).animate(delay: 500.ms).fadeIn(),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 32)),

          // ── Recent Activity ──────────────────────────
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverToBoxAdapter(
              child: Text('Actividad reciente', style: AppTypography.headlineMedium(text))
                  .animate(delay: 600.ms).fadeIn(),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 16)),

          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 40),
            sliver: SliverToBoxAdapter(
              child: PremiumCard(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Icon(Icons.directions_bike, size: 40, color: muted),
                    const SizedBox(height: 8),
                    Text(
                      'Sin actividad reciente',
                      style: AppTypography.bodyMedium(muted),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Tus próximas carreras aparecerán aquí.',
                      style: AppTypography.bodySmall(muted),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ).animate(delay: 600.ms).fadeIn(),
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

  const _StatCard({
    required this.label,
    required this.value,
    required this.isDark,
    required this.accent,
  });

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
            Text(
              label,
              style: AppTypography.labelSmall(isDark ? JuegaColors.darkTextMuted : JuegaColors.lightTextMuted),
            ),
          ],
        ),
      ),
    );
  }
}
