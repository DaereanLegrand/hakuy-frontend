import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';

import '../../../core/extensions/hakuy_theme_context.dart';
import '../../../core/design_tokens/app_spacing.dart';
import '../../../core/design_tokens/app_radius.dart';
import '../../../core/design_tokens/app_icons.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/app_logger.dart';
import '../../../core/constants/app_constants.dart';
import '../../../shared/services/geolocator_settings.dart';
import '../../../shared/services/location_permission_service.dart';
import '../../../shared/models/privacy_zone.dart';
import '../../../shared/widgets/hakuy_alert_dialog.dart';
import '../providers/privacy_zone_provider.dart';
import 'package:hakuy/generated/l10n/app_localizations.dart';

final _log = AppLogger('PrivacyZonesScreen');

// [PRIV-008]
class PrivacyZonesScreen extends ConsumerStatefulWidget {
  const PrivacyZonesScreen({super.key});

  @override
  ConsumerState<PrivacyZonesScreen> createState() => _PrivacyZonesScreenState();
}

class _PrivacyZonesScreenState extends ConsumerState<PrivacyZonesScreen> {
  @override
  void initState() {
    super.initState();
    _log.info('loaded');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.invalidate(privacyZoneProvider);
    });
  }

  @override
  void dispose() {
    _log.info('destroyed');
    super.dispose();
  }

  Future<void> _addZone() async {
    final l10n = AppLocalizations.of(context);
    final prompted = await LocationPermissionService.wasForegroundPrompted;
    final hasPermission = prompted
        ? await Geolocator.checkPermission()
              .then((p) => p == LocationPermission.whileInUse || p == LocationPermission.always)
        : await LocationPermissionService.ensureForegroundPermission();
    if (!hasPermission) {
      if (mounted) _showSnack(l10n.locationRequired);
      return;
    }

    Position pos;
    try {
      pos = await Geolocator.getCurrentPosition(
        locationSettings: mapLocationSettings(
          accuracy: LocationAccuracy.bestForNavigation,
        ),
      );
    } catch (e) {
      _log.warn('GPS error: $e');
      if (mounted) _showSnack(l10n.locationFetchError);
      return;
    }

    if (!mounted) return;

    final nameController = TextEditingController(text: l10n.defaultZoneName);
    double radiusM = 100;
    final radiusController = TextEditingController(text: '100');

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) {
        final cColors = context.hakuyColors;
        return HakuyAlertDialog(
          title: l10n.newZoneTitle,
          content: StatefulBuilder(
            builder: (ctx, setDialogState) => Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  decoration: InputDecoration(labelText: l10n.zoneName),
                  style: TextStyle(color: cColors.primary),
                ),
                const SizedBox(height: AppSpacing.md),
                TextField(
                  controller: radiusController,
                  decoration: InputDecoration(
                    labelText: l10n.radiusMeters,
                    suffixText: l10n.meterSuffix,
                  ),
                  keyboardType: TextInputType.number,
                  style: TextStyle(color: cColors.primary),
                  onChanged: (v) {
                    final parsed = double.tryParse(v);
                    if (parsed != null && parsed > 0) {
                      setDialogState(() => radiusM = parsed);
                    }
                  },
                ),
                const SizedBox(height: AppSpacing.md),
                Row(
                  children: [
                    Icon(Icons.location_on, size: AppIconSizes.md, color: cColors.accent),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(
                        '${pos.latitude.toStringAsFixed(4)}, ${pos.longitude.toStringAsFixed(4)}',
                        style: AppTypography.bodySmall(cColors.textMuted),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          confirmText: l10n.save,
          cancelText: l10n.cancel,
          onConfirm: () => Navigator.pop(ctx, true),
          onCancel: () => Navigator.pop(ctx, false),
        );
      },
    );

    if (confirmed != true || !mounted) return;

    final name = nameController.text.trim().isEmpty
        ? l10n.defaultZoneName
        : nameController.text.trim();

    // [S-APP-005] Clamp radius to max — client-side defense. Server-side
    // CHECK constraint provides the authoritative enforcement.
    final clampedRadius = radiusM.clamp(1.0, AppConstants.maxPrivacyZoneRadiusMeters);

    final success = await ref
        .read(privacyZoneProvider.notifier)
        .addZone(name: name, latitude: pos.latitude, longitude: pos.longitude, radiusM: clampedRadius);

    if (mounted) {
      _showSnack(success ? l10n.zoneCreated : l10n.zoneCreateError);
    }
  }

  void _showSnack(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.md)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.hakuyColors;
    final zonesAsync = ref.watch(privacyZoneProvider);
    final zones = zonesAsync.whenOrNull(data: (z) => z) ?? [];

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        backgroundColor: colors.surface,
        title: Text(l10n.privacyZonesTitle, style: AppTypography.headlineSmall(colors.primary)),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: colors.primary),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: zonesAsync.maybeWhen(
        loading: () => const Center(child: CircularProgressIndicator()),
        orElse: () => RefreshIndicator(
              onRefresh: () async => ref.invalidate(privacyZoneProvider),
              child: zones.isEmpty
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
                                Icon(Icons.shield_outlined, size: 64, color: colors.textMuted),
                                const SizedBox(height: AppSpacing.md),
                                Text(
                                  l10n.noZones,
                                  style: AppTypography.headlineMedium(colors.primary),
                                ),
                                const SizedBox(height: AppSpacing.sm),
                                Text(
                                  l10n.noZonesHint,
                                  textAlign: TextAlign.center,
                                  style: AppTypography.bodyMedium(colors.textMuted),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.md),
                      itemCount: zones.length,
                      separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.sm + 4),
                      itemBuilder: (context, index) {
                        final zone = zones[index];
                        return _PrivacyZoneCard(
                          zone: zone,
                          colors: colors,
                          onDelete: () => _confirmDelete(zone),
                        ).animate().fadeIn(
                          duration: 300.ms,
                          delay: (50 * index).ms,
                        );
                      },
                    ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addZone,
        backgroundColor: colors.accent,
        foregroundColor: HakuyColors.darkPrimary,
        icon: const Icon(Icons.add_location_alt_outlined),
        label: Text(l10n.addZone),
      ),
    );
  }

  Future<void> _confirmDelete(PrivacyZone zone) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await HakuyAlertDialog.show(
      context,
      title: l10n.deleteZone,
      message: l10n.confirmDeleteZone(zone.name),
      confirmText: l10n.delete,
      cancelText: l10n.cancel,
      isDestructive: true,
    );

    if (confirmed != true || !mounted) return;

    final success = await ref.read(privacyZoneProvider.notifier).deleteZone(zone.id);
    if (mounted) {
      _showSnack(success ? l10n.zoneDeleted : l10n.zoneDeleteError);
    }
  }
}

// [PRIV-009]
class _PrivacyZoneCard extends StatelessWidget {
  final PrivacyZone zone;
  final HakuyColorScheme colors;
  final VoidCallback onDelete;

  const _PrivacyZoneCard({
    required this.zone,
    required this.colors,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(AppRadius.card),
        border: Border.all(color: colors.border),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: colors.accent.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.shield, color: colors.accent, size: AppIconSizes.lg - 2),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(zone.name, style: AppTypography.bodyMedium(colors.primary)),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    '${l10n.radiusLabel('${zone.radiusM.toInt()}')} · '
                    '${zone.latitude.toStringAsFixed(4)}, '
                    '${zone.longitude.toStringAsFixed(4)}',
                    style: AppTypography.bodySmall(colors.textMuted),
                  ),
                ],
              ),
            ),
            IconButton(
              icon: Icon(Icons.delete_outline, color: HakuyColors.error, size: AppIconSizes.md + 4),
              onPressed: onDelete,
            ),
          ],
        ),
      ),
    );
  }
}
