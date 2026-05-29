import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:file_picker/file_picker.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/app_logger.dart';
import '../../../shared/widgets/premium_card.dart';
import '../../profile/widgets/ride_detail_sheet.dart';
import '../engine/tracking_engine.dart';
import '../../profile/providers/profile_provider.dart';
import '../../social/providers/social_feed_provider.dart';

// [TRACK-027] RideSummaryScreen — post-ride summary with name/description fields, photo picker, stats grid, error banner, and three actions: publish, save private, or discard.
class RideSummaryScreen extends ConsumerStatefulWidget {
  const RideSummaryScreen({super.key});

  @override
  ConsumerState<RideSummaryScreen> createState() => _RideSummaryScreenState();
}

class _RideSummaryScreenState extends ConsumerState<RideSummaryScreen> {
  final _log = AppLogger('RideSummary');
  final _nameController = TextEditingController();
  final _descController = TextEditingController();
  bool _saving = false;
  String? _error;
  List<({String name, Uint8List bytes})> _photos = [];
  bool _uploadingPhotos = false;

  @override
  void initState() {
    super.initState();
    debugPrint('[JUEGA][SCREEN]: RideSummaryScreen loaded');
  }

  @override
  void dispose() {
    debugPrint('[JUEGA][SCREEN]: RideSummaryScreen destroyed');
    _nameController.dispose();
    _descController.dispose();
    super.dispose();
  }

  Future<void> _pickPhotos() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.image,
      allowMultiple: true,
      withData: true,
    );
    if (result == null || result.files.isEmpty) return;

    setState(() {
      for (final file in result.files) {
        if (file.bytes != null) {
          _photos.add((name: file.name, bytes: file.bytes!));
        }
      }
    });
  }

  void _removePhoto(int index) {
    setState(() => _photos.removeAt(index));
  }

  Future<void> _publish() async {
    final name = _nameController.text.trim();
    final desc = _descController.text.trim();

    _log.info('Publish: name="$name" desc="$desc" photos=${_photos.length}');

    setState(() { _saving = true; _uploadingPhotos = _photos.isNotEmpty; _error = null; });
    await ref.read(trackingProvider.notifier).makeRidePublic(name: name, description: desc, photos: _photos);
    if (!mounted) return;

    final err = ref.read(trackingProvider).error;
    if (err != null) {
      setState(() { _saving = false; _uploadingPhotos = false; _error = err; });
      return;
    }

    ref.read(socialFeedProvider.notifier).fetchFeed(refresh: true);
    ref.read(profileProvider.notifier).fetchRideStats();

    if (mounted) context.pop();
  }

  Future<void> _savePrivate() async {
    final name = _nameController.text.trim();
    final desc = _descController.text.trim();

    _log.info('SavePrivate: name="$name" desc="$desc" photos=${_photos.length}');

    setState(() { _saving = true; _uploadingPhotos = _photos.isNotEmpty; });
    await ref.read(trackingProvider.notifier).saveRidePrivate(name: name, description: desc, photos: _photos);
    if (!mounted) return;

    final err = ref.read(trackingProvider).error;
    if (err != null) {
      setState(() { _saving = false; _uploadingPhotos = false; _error = err; });
      return;
    }

    ref.read(profileProvider.notifier).fetchRideStats();
    if (mounted) context.pop();
  }

  Future<void> _discard() async {
    _log.info('Discard');
    ref.read(trackingProvider.notifier).discardRide();
    if (mounted) context.pop();
  }

  Future<void> _confirmDiscard() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: JuegaColors.darkSurface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('¿Descartar ruta?',
          style: AppTypography.headlineSmall(JuegaColors.darkPrimary)),
        content: Text('La ruta se eliminará permanentemente y no se podrá recuperar.',
          style: AppTypography.bodyMedium(JuegaColors.darkTextMuted)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text('Cancelar',
              style: AppTypography.labelMedium(JuegaColors.darkTextMuted)),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text('Descartar',
              style: AppTypography.labelMedium(JuegaColors.error)),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await _discard();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(trackingProvider);
    final ride = state.lastRide;

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg     = isDark ? JuegaColors.darkBackground : JuegaColors.lightBackground;
    final accent = isDark ? JuegaColors.darkAccentBright : JuegaColors.lightAccent;
    final text   = isDark ? JuegaColors.darkPrimary : JuegaColors.lightPrimary;
    final muted  = isDark ? JuegaColors.darkTextMuted : JuegaColors.lightTextMuted;

    if (ride == null) {
      return Scaffold(
        backgroundColor: bg,
        body: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('No hay ruta para mostrar', style: AppTypography.bodyLarge(muted)),
                const SizedBox(height: 24),
                _ActionButton(
                  label: 'Volver',
                  icon: Icons.arrow_back,
                  color: accent,
                  filled: true,
                  loading: false,
                  onTap: () => context.pop(),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            children: [
              Text('¡RUTA COMPLETADA!',
                style: AppTypography.displayMedium(accent),
                textAlign: TextAlign.center,
              ).animate().fadeIn().slideY(begin: -0.1),
              const SizedBox(height: 24),

              // ── Name Field ────────────────────────────────
              PremiumCard(
                padding: const EdgeInsets.all(4),
                borderRadius: 20,
                child: TextField(
                  controller: _nameController,
                  maxLength: 100,
                  style: AppTypography.bodyLarge(text),
                  decoration: InputDecoration(
                    hintText: 'Nombre de la ruta (opcional)',
                    hintStyle: AppTypography.bodyMedium(muted),
                    counterStyle: AppTypography.labelSmall(muted),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  ),
                ),
              ).animate(delay: 100.ms).fadeIn().slideY(begin: 0.1),

              const SizedBox(height: 12),

              // ── Description Field ─────────────────────────
              PremiumCard(
                padding: const EdgeInsets.all(4),
                borderRadius: 20,
                child: TextField(
                  controller: _descController,
                  maxLength: 250,
                  maxLines: 3,
                  style: AppTypography.bodyMedium(text),
                  decoration: InputDecoration(
                    hintText: 'Descripción (opcional)',
                    hintStyle: AppTypography.bodyMedium(muted),
                    counterStyle: AppTypography.labelSmall(muted),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  ),
                ),
              ).animate(delay: 200.ms).fadeIn().slideY(begin: 0.1),

              const SizedBox(height: 12),

              // ── Photos Section ────────────────────────────
              PremiumCard(
                padding: const EdgeInsets.all(16),
                borderRadius: 20,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.photo_library_outlined, color: accent, size: 20),
                        const SizedBox(width: 8),
                        Text('Fotos', style: AppTypography.labelMedium(accent)),
                        const Spacer(),
                        GestureDetector(
                          onTap: _pickPhotos,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                            decoration: BoxDecoration(
                              border: Border.all(color: accent.withValues(alpha: 0.4)),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.add_photo_alternate_outlined, color: accent, size: 16),
                                const SizedBox(width: 6),
                                Text('Añadir', style: AppTypography.labelSmall(accent)),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    if (_photos.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      SizedBox(
                        height: 80,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: _photos.length,
                          itemBuilder: (_, i) => Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: Stack(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: Image.memory(
                                    _photos[i].bytes,
                                    width: 80, height: 80,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                Positioned(
                                  top: 2, right: 2,
                                  child: GestureDetector(
                                    onTap: () => _removePhoto(i),
                                    child: Container(
                                      width: 22, height: 22,
                                      decoration: BoxDecoration(
                                        color: JuegaColors.error,
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Icon(Icons.close, size: 14, color: Colors.white),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                    if (_uploadingPhotos) ...[
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          SizedBox(
                            width: 14, height: 14,
                            child: CircularProgressIndicator(strokeWidth: 2, color: accent),
                          ),
                          const SizedBox(width: 8),
                          Text('Subiendo fotos...', style: AppTypography.bodySmall(muted)),
                        ],
                      ),
                    ],
                  ],
                ),
              ).animate(delay: 250.ms).fadeIn().slideY(begin: 0.1),

              const SizedBox(height: 24),

              // ── Stats Grid ───────────────────────────────
              PremiumCard(
                padding: const EdgeInsets.all(24),
                borderRadius: 32,
                child: RideStatsDisplay(
                  distanceMeters: ride.distanceMeters,
                  durationSeconds: ride.durationSeconds,
                  avgSpeedKmh: ride.avgSpeedKmh,
                  maxSpeedKmh: ride.maxSpeedKmh,
                  elevationGainM: ride.elevationGainM,
                  beastModeTriggered: ride.beastModeTriggered,
                  accent: accent, text: text, muted: muted,
                ),
              ).animate(delay: 300.ms).fadeIn().slideY(begin: 0.2),

              const SizedBox(height: 32),

              // ── Error Banner ─────────────────────────────
              if (_error != null) ...[
                PremiumCard(
                  padding: const EdgeInsets.all(16),
                  borderRadius: 16,
                  child: Row(
                    children: [
                      Icon(Icons.warning_amber_rounded, color: JuegaColors.warning),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(_error!, style: AppTypography.bodySmall(JuegaColors.warning)),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
              ],

              // ── Action Buttons ───────────────────────────
              _ActionButton(
                label: 'Publicar',
                icon: Icons.public,
                color: accent,
                filled: true,
                loading: _saving,
                onTap: _saving ? null : _publish,
              ),
              const SizedBox(height: 12),
              _ActionButton(
                label: 'Guardar para mí',
                icon: Icons.lock_outline,
                color: muted,
                filled: false,
                loading: false,
                onTap: _saving ? null : _savePrivate,
              ),
              const SizedBox(height: 12),
              _ActionButton(
                label: 'Descartar',
                icon: Icons.delete_outline,
                color: JuegaColors.error,
                filled: false,
                loading: false,
                onTap: _saving ? null : _confirmDiscard,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final bool filled;
  final bool loading;
  final VoidCallback? onTap;

  const _ActionButton({
    required this.label,
    required this.icon,
    required this.color,
    required this.filled,
    required this.loading,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          color: filled ? color : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color, width: filled ? 0 : 1.5),
        ),
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (loading) ...[
                SizedBox(
                  width: 18, height: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: filled ? Colors.white : color,
                  ),
                ).animate(onPlay: (c) => c.repeat()).rotate(duration: 1.seconds),
                const SizedBox(width: 12),
              ] else ...[
                Icon(icon, color: filled ? Colors.white : color, size: 20),
                const SizedBox(width: 10),
              ],
              Text(
                label,
                style: AppTypography.labelLarge(filled ? Colors.white : color),
              ),
            ],
          ),
        ),
      ),
    ).animate().fadeIn().slideY(begin: 0.1);
  }
}
