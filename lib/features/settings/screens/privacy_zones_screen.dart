import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/app_logger.dart';
import '../providers/privacy_zone_provider.dart';

final _log = AppLogger('PrivacyZonesScreen');

// [PRIV-008] PrivacyZonesScreen — lets the user manage their privacy zones (fog-of-war areas).
class PrivacyZonesScreen extends ConsumerStatefulWidget {
  const PrivacyZonesScreen({super.key});

  @override
  ConsumerState<PrivacyZonesScreen> createState() => _PrivacyZonesScreenState();
}

class _PrivacyZonesScreenState extends ConsumerState<PrivacyZonesScreen> {
  @override
  void initState() {
    super.initState();
    debugPrint('[JUEGA][SCREEN]: PrivacyZonesScreen loaded');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(privacyZoneProvider.notifier).fetchZones();
    });
  }

  @override
  void dispose() {
    debugPrint('[JUEGA][SCREEN]: PrivacyZonesScreen destroyed');
    super.dispose();
  }

  Future<void> _addZone() async {
    // Get current GPS position
    final hasPermission = await _checkLocationPermission();
    if (!hasPermission) {
      if (mounted) _showSnack('Se necesita acceso a la ubicación');
      return;
    }

    Position pos;
    try {
      pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.bestForNavigation,
        ),
      );
    } catch (e) {
      _log.warn('GPS error: $e');
      if (mounted) _showSnack('No se pudo obtener la ubicación');
      return;
    }

    if (!mounted) return;

    // Show dialog to name the zone and choose radius
    final nameController = TextEditingController(text: 'Mi zona');
    double radiusM = 100;
    final radiusController = TextEditingController(text: '100');

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Theme.of(context).brightness == Brightness.dark
            ? JuegaColors.darkSurface
            : JuegaColors.lightSurface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('Nueva zona de privacidad',
            style: AppTypography.headlineSmall(
                Theme.of(context).brightness == Brightness.dark
                    ? JuegaColors.darkPrimary
                    : JuegaColors.lightPrimary)),
        content: StatefulBuilder(
          builder: (ctx, setDialogState) => Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Nombre'),
                style: TextStyle(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? JuegaColors.darkPrimary
                      : JuegaColors.lightPrimary,
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: radiusController,
                decoration: const InputDecoration(
                  labelText: 'Radio (metros)',
                  suffixText: 'm',
                ),
                keyboardType: TextInputType.number,
                style: TextStyle(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? JuegaColors.darkPrimary
                      : JuegaColors.lightPrimary,
                ),
                onChanged: (v) {
                  final parsed = double.tryParse(v);
                  if (parsed != null && parsed > 0) {
                    setDialogState(() => radiusM = parsed);
                  }
                },
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Icon(Icons.location_on,
                      size: 16,
                      color: Theme.of(context).brightness == Brightness.dark
                          ? JuegaColors.darkAccentBright
                          : JuegaColors.lightAccent),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      '${pos.latitude.toStringAsFixed(4)}, ${pos.longitude.toStringAsFixed(4)}',
                      style: AppTypography.bodySmall(
                          Theme.of(context).brightness == Brightness.dark
                              ? JuegaColors.darkTextMuted
                              : JuegaColors.lightTextMuted),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text('Cancelar',
                style: AppTypography.labelMedium(
                    Theme.of(context).brightness == Brightness.dark
                        ? JuegaColors.darkTextMuted
                        : JuegaColors.lightTextMuted)),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text('Guardar',
                style: AppTypography.labelMedium(
                    Theme.of(context).brightness == Brightness.dark
                        ? JuegaColors.darkAccentBright
                        : JuegaColors.lightAccent)),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    final name = nameController.text.trim().isEmpty
        ? 'Mi zona'
        : nameController.text.trim();

    final success = await ref
        .read(privacyZoneProvider.notifier)
        .addZone(name: name, latitude: pos.latitude, longitude: pos.longitude, radiusM: radiusM);

    if (mounted) {
      _showSnack(success ? 'Zona de privacidad creada' : 'Error al crear la zona');
    }
  }

  Future<bool> _checkLocationPermission() async {
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      return permission == LocationPermission.whileInUse ||
          permission == LocationPermission.always;
    } catch (_) {
      return false;
    }
  }

  void _showSnack(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(privacyZoneProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? JuegaColors.darkBackground : JuegaColors.lightBackground;
    final text = isDark ? JuegaColors.darkPrimary : JuegaColors.lightPrimary;
    final muted = isDark ? JuegaColors.darkTextMuted : JuegaColors.lightTextMuted;
    final accent = isDark ? JuegaColors.darkAccentBright : JuegaColors.lightAccent;
    final surface = isDark ? JuegaColors.darkSurface : JuegaColors.lightSurface;
    final border = isDark ? JuegaColors.darkBorder : JuegaColors.lightBorder;
    final success = JuegaColors.success;

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: surface,
        title: Text('Zonas de privacidad', style: AppTypography.headlineSmall(text)),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: text),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: state.loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: () => ref.read(privacyZoneProvider.notifier).fetchZones(),
              child: state.zones.isEmpty
                  ? ListView(
                      children: [
                        SizedBox(
                          height: MediaQuery.of(context).size.height * 0.3,
                        ),
                        Center(
                          child: Padding(
                            padding: const EdgeInsets.all(32),
                            child: Column(
                              children: [
                                Icon(Icons.shield_outlined, size: 64, color: muted),
                                const SizedBox(height: 16),
                                Text(
                                  'Sin zonas de privacidad',
                                  style: AppTypography.headlineMedium(text),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Agrega zonas alrededor de tu casa, trabajo\n'
                                  'o cualquier lugar sensible para ocultar\n'
                                  'tus rutas del mapa público.',
                                  textAlign: TextAlign.center,
                                  style: AppTypography.bodyMedium(muted),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                      itemCount: state.zones.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final zone = state.zones[index];
                        return _PrivacyZoneCard(
                          zone: zone,
                          isDark: isDark,
                          surface: surface,
                          border: border,
                          text: text,
                          muted: muted,
                          accent: accent,
                          success: success,
                          onDelete: () => _confirmDelete(zone),
                        ).animate().fadeIn(
                          duration: 300.ms,
                          delay: (50 * index).ms,
                        );
                      },
                    ),
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addZone,
        backgroundColor: accent,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add_location_alt_outlined),
        label: const Text('Agregar zona'),
      ),
    );
  }

  Future<void> _confirmDelete(PrivacyZone zone) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Theme.of(context).brightness == Brightness.dark
            ? JuegaColors.darkSurface
            : JuegaColors.lightSurface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('Eliminar zona',
            style: AppTypography.headlineSmall(
                Theme.of(context).brightness == Brightness.dark
                    ? JuegaColors.darkPrimary
                    : JuegaColors.lightPrimary)),
        content: Text(
          '¿Eliminar "${zone.name}"?\n'
          'Los segmentos de ruta en esta zona volverán a ser visibles en el mapa público.',
          style: AppTypography.bodyMedium(
              Theme.of(context).brightness == Brightness.dark
                  ? JuegaColors.darkTextMuted
                  : JuegaColors.lightTextMuted),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text('Cancelar',
                style: AppTypography.labelMedium(
                    Theme.of(context).brightness == Brightness.dark
                        ? JuegaColors.darkTextMuted
                        : JuegaColors.lightTextMuted)),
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

    final success = await ref.read(privacyZoneProvider.notifier).deleteZone(zone.id);
    if (mounted) {
      _showSnack(success ? 'Zona eliminada' : 'Error al eliminar la zona');
    }
  }
}

// [PRIV-009] _PrivacyZoneCard — displays a single privacy zone with name, radius, location, and delete button.
class _PrivacyZoneCard extends StatelessWidget {
  final PrivacyZone zone;
  final bool isDark;
  final Color surface;
  final Color border;
  final Color text;
  final Color muted;
  final Color accent;
  final Color success;
  final VoidCallback onDelete;

  const _PrivacyZoneCard({
    required this.zone,
    required this.isDark,
    required this.surface,
    required this.border,
    required this.text,
    required this.muted,
    required this.accent,
    required this.success,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: border),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: accent.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.shield, color: accent, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(zone.name, style: AppTypography.bodyMedium(text)),
                  const SizedBox(height: 4),
                  Text(
                    'Radio: ${zone.radiusM.toInt()}m · '
                    '${zone.location.latitude.toStringAsFixed(4)}, '
                    '${zone.location.longitude.toStringAsFixed(4)}',
                    style: AppTypography.bodySmall(muted),
                  ),
                ],
              ),
            ),
            IconButton(
              icon: Icon(Icons.delete_outline, color: JuegaColors.error, size: 20),
              onPressed: onDelete,
            ),
          ],
        ),
      ),
    );
  }
}
