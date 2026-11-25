import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:file_picker/file_picker.dart';
import 'package:hakuy/generated/l10n/app_localizations.dart';

import '../../../core/extensions/error_mapper.dart';
import '../../../core/extensions/hakuy_theme_context.dart';
import '../../../core/design_tokens/app_spacing.dart';
import '../../../core/design_tokens/app_radius.dart';
import '../../../core/design_tokens/app_durations.dart';
import '../../../core/design_tokens/app_icons.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/app_logger.dart';
import '../../../core/constants/supabase_schema.dart';
import '../../../shared/widgets/premium_card.dart';
import '../../../shared/widgets/hakuy_alert_dialog.dart';
import '../../../shared/widgets/hakuy_error_banner.dart';
import '../../../shared/services/reverse_geocode_service.dart';
import '../../../shared/models/ride_summary.dart';
import '../../profile/widgets/ride_detail_sheet.dart';
import '../engine/tracking_engine.dart';
import '../../profile/providers/profile_provider.dart';
import '../../social/providers/social_feed_provider.dart';

// [TRACK-027]
class RideSummaryScreen extends ConsumerStatefulWidget {
  // [ALLC-017] Optional competition tagging + run-link hook. The AlleyCat flow
  // pushes this screen (instead of routing) so the ride can be marked as a
  // competition ride and linked back to the run after the user picks privacy.
  final bool isCompetition;
  final Future<void> Function(String rideId)? onRideSaved;

  const RideSummaryScreen({
    super.key,
    this.isCompetition = false,
    this.onRideSaved,
  });

  @override
  ConsumerState<RideSummaryScreen> createState() => _RideSummaryScreenState();
}

class _RideSummaryScreenState extends ConsumerState<RideSummaryScreen> {
  final _log = AppLogger('RideSummaryScreen');
  final _nameController = TextEditingController();
  final _descController = TextEditingController();
  bool _savingPublish = false;
  bool _savingPrivate = false;
  String? _error;
  final List<({String name, Uint8List bytes})> _photos = [];
  bool _uploadingPhotos = false;

  bool _autoSaving = false;
  String? _autoSaveError;
  bool _initDone = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _initAutoSave());
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    super.dispose();
  }

  Future<void> _initAutoSave() async {
    if (_initDone) return;
    _initDone = true;

    // [S-CQ-004] Await the profile future instead of reading asData?.value —
    // a still-loading (or errored) profile provider previously returned null
    // here and silently dropped the ride without ever saving it.
    final ProfileScreenData profileData;
    try {
      profileData = await ref.read(profileProvider.future);
    } catch (e, st) {
      _log.error('Auto-save: profile load failed — falling back to manual form', e, st);
      final ride = ref.read(trackingProvider).asData?.value.lastRide;
      if (ride == null) return;
      _nameController.text = await _buildTitle(ride);
      return;
    }

    // [ALLC-ABANDON] AlleyCat participation conditions: the rally ride is
    // fully public by default, regardless of the profile privacy preference.
    final privacyDefault = widget.isCompetition
        ? SupabaseSchema.visibilityPublic
        : profileData.profile.defaultVisibility;
    final ride = ref.read(trackingProvider).asData?.value.lastRide;
    if (ride == null) return;

    final title = await _buildTitle(ride);

    // The visibility enum has no "ask every time" state: public auto-saves as
    // public, only_me/friends auto-save privately (the visibility is the gate).

    setState(() => _autoSaving = true);

    try {
      if (privacyDefault == SupabaseSchema.visibilityPublic) {
        await ref.read(trackingProvider.notifier).makeRidePublic(
          name: title,
          isCompetition: widget.isCompetition,
          onRideSaved: widget.onRideSaved,
        );
      } else {
        await ref.read(trackingProvider.notifier).saveRidePrivate(
          name: title,
          isCompetition: widget.isCompetition,
          visibility: privacyDefault == SupabaseSchema.visibilityFriends
              ? SupabaseSchema.visibilityFriends
              : SupabaseSchema.visibilityOnlyMe,
          onRideSaved: widget.onRideSaved,
        );
      }

      if (!mounted) return;

      final err = ref.read(trackingProvider).error;
      if (err != null) {
        _log.error('Auto-save failed: ${err.toAppError().message}');
        setState(() {
          _autoSaving = false;
          _autoSaveError = err.toAppError().message;
        });
        return;
      }

      _log.info('Auto-save completed: privacyDefault=$privacyDefault');
      ref.read(profileProvider.notifier).fetchRideStats();
      if (privacyDefault == SupabaseSchema.visibilityPublic) {
        ref.invalidate(socialFeedProvider);
      }

      if (mounted) {
        final l10n = AppLocalizations.of(context);
        final msg = privacyDefault == SupabaseSchema.visibilityPublic
            ? l10n.ridePublished
            : l10n.rideSavedPrivate;
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
        context.pop();
      }
    } catch (e, st) {
      _log.error('Auto-save exception', e, st);
      if (mounted) {
        setState(() {
          _autoSaving = false;
          // [S-CQ-004] Same user-facing mapping as the provider-error path
          // above — never surface a raw exception string in the banner.
          _autoSaveError = e.toAppError().message;
        });
      }
    }
  }

  // [S-CQ-004] Shared auto-title builder used by auto-save and by the
  // manual-form fallback when the profile fails to load.
  Future<String> _buildTitle(RideSummary ride) async {
    final lat = ride.points.isNotEmpty ? ride.points.first.latitude : null;
    final lng = ride.points.isNotEmpty ? ride.points.first.longitude : null;
    return lat != null && lng != null
        ? await _generateAutoTitle(ride, lat, lng)
        : _generateSimpleTitle(ride);
  }

  Future<String> _generateAutoTitle(RideSummary ride, double lat, double lng) async {
    final l10n = AppLocalizations.of(context);
    final place = await ReverseGeocodeService.getPlace(lat, lng);
    final prefix = _distancePrefix(ride.distanceMeters, l10n);
    final time = _timePhrase(ride.startedAt, l10n);
    return l10n.autoRideTitle(prefix, time, place ?? l10n.placeEarth);
  }

  String _generateSimpleTitle(RideSummary ride) {
    final l10n = AppLocalizations.of(context);
    final prefix = _distancePrefix(ride.distanceMeters, l10n);
    final time = _timePhrase(ride.startedAt, l10n);
    return l10n.autoRideTitle(prefix, time, l10n.placeEarth);
  }

  String _distancePrefix(double meters, AppLocalizations l10n) {
    final km = meters / 1000;
    if (km < 5) return l10n.rideTitleShort;
    if (km <= 20) return l10n.rideTitleMedium;
    return l10n.rideTitleLong;
  }

  String _timePhrase(DateTime time, AppLocalizations l10n) {
    final h = time.hour;
    if (h < 1) return l10n.timeMidnight;
    if (h < 6) return l10n.timeEarlyMorning;
    if (h < 12) return l10n.timeMorning;
    if (h < 14) return l10n.timeNoon;
    if (h < 17) return l10n.timeAfternoon;
    if (h < 19) return l10n.timeEvening;
    return l10n.timeNight;
  }

  Future<void> _pickPhotos() async {
    final result = await FilePicker.pickFiles(type: FileType.image);
    if (result == null || result.files.isEmpty) return;

    final picked = <({String name, Uint8List bytes})>[];
    for (final file in result.files) {
      final bytes = await file.readAsBytes();
      if (bytes.isNotEmpty) picked.add((name: file.name, bytes: bytes));
    }
    if (!mounted || picked.isEmpty) return;
    setState(() => _photos.addAll(picked));
  }

  void _removePhoto(int index) {
    setState(() => _photos.removeAt(index));
  }

  bool get _anySaving => _savingPublish || _savingPrivate;

  Future<void> _publish() async {
    final name = _nameController.text.trim();
    final desc = _descController.text.trim();

    setState(() { _savingPublish = true; _uploadingPhotos = _photos.isNotEmpty; _error = null; });
    // [S-APP-009] Explicit user action — pass force=true to override profile default
    try {
      await ref.read(trackingProvider.notifier).makeRidePublic(
        name: name,
        description: desc,
        photos: _photos,
        force: true,
        isCompetition: widget.isCompetition,
        onRideSaved: widget.onRideSaved,
      );
    } catch (e, st) {
      // [S-CQ-014] Engine methods set AsyncError internally without rethrowing
      // today; if a future refactor changes that, keep the UI error path safe.
      _log.error('Publish exception', e, st);
      if (!mounted) return;
      setState(() { _savingPublish = false; _uploadingPhotos = false; _error = e.toAppError().message; });
      return;
    }
    if (!mounted) return;

    final err = ref.read(trackingProvider).error;
    if (err != null) {
      setState(() { _savingPublish = false; _uploadingPhotos = false; _error = err.toAppError().message; });
      return;
    }

    ref.invalidate(socialFeedProvider);
    ref.read(profileProvider.notifier).fetchRideStats();

    if (mounted) context.pop();
  }

  Future<void> _savePrivate() async {
    final name = _nameController.text.trim();
    final desc = _descController.text.trim();

    setState(() { _savingPrivate = true; _uploadingPhotos = _photos.isNotEmpty; });
    try {
      await ref.read(trackingProvider.notifier).saveRidePrivate(
        name: name,
        description: desc,
        photos: _photos,
        isCompetition: widget.isCompetition,
        onRideSaved: widget.onRideSaved,
      );
    } catch (e, st) {
      // [S-CQ-014] Engine methods set AsyncError internally without rethrowing
      // today; if a future refactor changes that, keep the UI error path safe.
      _log.error('Save private exception', e, st);
      if (!mounted) return;
      setState(() { _savingPrivate = false; _uploadingPhotos = false; _error = e.toAppError().message; });
      return;
    }
    if (!mounted) return;

    final err = ref.read(trackingProvider).error;
    if (err != null) {
      setState(() { _savingPrivate = false; _uploadingPhotos = false; _error = err.toAppError().message; });
      return;
    }

    ref.read(profileProvider.notifier).fetchRideStats();
    if (mounted) context.pop();
  }

  Future<void> _discard() async {
    ref.read(trackingProvider.notifier).discardRide();
    if (mounted) context.pop();
  }

  Future<void> _confirmDiscard() async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await HakuyAlertDialog.show(
      context,
      title: l10n.confirmDiscardRide,
      message: l10n.discardWarning,
      cancelText: l10n.cancel,
      confirmText: l10n.discard,
      isDestructive: true,
    );

    if (confirmed == true) {
      await _discard();
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.hakuyColors;
    final trackingAsync = ref.watch(trackingProvider);
    final ride = trackingAsync.whenOrNull(data: (s) => s.lastRide);
    final l10n  = AppLocalizations.of(context);

    if (_autoSaving) {
      return Scaffold(
        backgroundColor: colors.background,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(color: colors.accent),
              const SizedBox(height: AppSpacing.lg),
              Text(l10n.saving, style: AppTypography.bodyLarge(colors.textMuted)),
            ],
          ),
        ),
      );
    }

    if (_autoSaveError != null) {
      return Scaffold(
        backgroundColor: colors.background,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(l10n.rideCompleted,
                  style: AppTypography.displayMedium(colors.accent),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.lg),
                Icon(Icons.error_outline, size: 48, color: HakuyColors.error),
                const SizedBox(height: AppSpacing.md),
                Text(l10n.errorSavingRide,
                    style: AppTypography.bodyMedium(colors.textMuted)),
                const SizedBox(height: AppSpacing.sm),
                HakuyErrorBanner(message: _autoSaveError!),
                const SizedBox(height: AppSpacing.lg),
                _ActionButton(label: l10n.publish, icon: Icons.public,
                  color: colors.accent, filled: true, loading: _savingPublish, onTap: _anySaving ? null : _publish),
                const SizedBox(height: AppSpacing.sm + 4),
                _ActionButton(label: l10n.saveForMe, icon: Icons.lock_outline,
                  color: colors.textMuted, filled: false, loading: _savingPrivate, onTap: _anySaving ? null : _savePrivate),
                const SizedBox(height: AppSpacing.sm + 4),
                _ActionButton(label: l10n.discard, icon: Icons.delete_outline,
                  color: HakuyColors.error, filled: false, loading: false, onTap: _anySaving ? null : _confirmDiscard),
              ],
            ),
          ),
        ),
      );
    }

    if (ride == null) {
      return Scaffold(
        backgroundColor: colors.background,
        body: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(l10n.noRideToShow, style: AppTypography.bodyLarge(colors.textMuted)),
                const SizedBox(height: AppSpacing.lg),
                _ActionButton(
                  label: l10n.goBack, icon: Icons.arrow_back,
                  color: colors.accent, filled: true, loading: false,
                  onTap: () => context.pop(),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: 32),
          child: Column(
            children: [
              Text(l10n.rideCompleted,
                style: AppTypography.displayMedium(colors.accent),
                textAlign: TextAlign.center,
              ).animate().fadeIn().slideY(begin: -0.1),
              const SizedBox(height: AppSpacing.lg),

              PremiumCard(
                padding: const EdgeInsets.all(AppSpacing.xs),
                borderRadius: AppRadius.xl,
                child: TextField(
                  controller: _nameController, maxLength: 100,
                  style: AppTypography.bodyLarge(colors.primary),
                  decoration: InputDecoration(
                    hintText: l10n.rideNameOptional,
                    hintStyle: AppTypography.bodyMedium(colors.textMuted),
                    counterStyle: AppTypography.labelSmall(colors.textMuted),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: 14),
                  ),
                ),
              ).animate(delay: 100.ms).fadeIn().slideY(begin: 0.1),

              const SizedBox(height: AppSpacing.sm + 4),

              PremiumCard(
                padding: const EdgeInsets.all(AppSpacing.xs),
                borderRadius: AppRadius.xl,
                child: TextField(
                  controller: _descController, maxLength: 250, maxLines: 3,
                  style: AppTypography.bodyMedium(colors.primary),
                  decoration: InputDecoration(
                    hintText: l10n.rideDescOptional,
                    hintStyle: AppTypography.bodyMedium(colors.textMuted),
                    counterStyle: AppTypography.labelSmall(colors.textMuted),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm + 4),
                  ),
                ),
              ).animate(delay: 200.ms).fadeIn().slideY(begin: 0.1),

              const SizedBox(height: AppSpacing.sm + 4),

              PremiumCard(
                padding: const EdgeInsets.all(AppSpacing.md),
                borderRadius: AppRadius.xl,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.photo_library_outlined, color: colors.accent, size: AppIconSizes.md),
                        const SizedBox(width: AppSpacing.sm),
                        Text(l10n.photos, style: AppTypography.labelMedium(colors.accent)),
                        const Spacer(),
                        GestureDetector(
                          onTap: _pickPhotos,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: AppSpacing.sm),
                            decoration: BoxDecoration(
                              border: Border.all(color: colors.accent.withValues(alpha: 0.4)),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.add_photo_alternate_outlined, color: colors.accent, size: AppIconSizes.md - 4),
                                const SizedBox(width: 6),
                                Text(l10n.add, style: AppTypography.labelSmall(colors.accent)),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    if (_photos.isNotEmpty) ...[
                      const SizedBox(height: AppSpacing.sm + 4),
                      SizedBox(
                        height: 80,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: _photos.length,
                          itemBuilder: (_, i) => Padding(
                            padding: const EdgeInsets.only(right: AppSpacing.sm),
                            child: Stack(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: Image.memory(_photos[i].bytes, width: 80, height: 80, fit: BoxFit.cover),
                                ),
                                Positioned(
                                  top: 2, right: 2,
                                  child: GestureDetector(
                                    onTap: () => _removePhoto(i),
                                    child: Container(
                                      width: 22, height: 22,
                                      decoration: BoxDecoration(
                                        color: HakuyColors.error, shape: BoxShape.circle,
                                      ),
                                      child: const Icon(Icons.close, size: 14, color: HakuyColors.darkPrimary),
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
                      const SizedBox(height: AppSpacing.sm),
                      Row(
                        children: [
                          SizedBox(
                            width: 14, height: 14,
                            child: CircularProgressIndicator(strokeWidth: 2, color: colors.accent),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Text(l10n.uploadingPhotos, style: AppTypography.bodySmall(colors.textMuted)),
                        ],
                      ),
                    ],
                  ],
                ),
              ).animate(delay: 250.ms).fadeIn().slideY(begin: 0.1),

              const SizedBox(height: AppSpacing.lg),

              PremiumCard(
                padding: const EdgeInsets.all(AppSpacing.lg),
                borderRadius: 32,
                child: RideStatsDisplay(
                  distanceMeters: ride.distanceMeters,
                  durationSeconds: ride.durationSeconds,
                  avgSpeedKmh: ride.avgSpeedKmh, maxSpeedKmh: ride.maxSpeedKmh,
                  elevationGainM: ride.elevationGainM,
                  beastModeTriggered: ride.beastModeTriggered,
                  accent: colors.accent, text: colors.primary, muted: colors.textMuted,
                ),
              ).animate(delay: 300.ms).fadeIn().slideY(begin: 0.2),

              const SizedBox(height: 32),

              if (_error != null) ...[
                HakuyErrorBanner(message: _error!),
                const SizedBox(height: AppSpacing.lg),
              ],

              _ActionButton(label: l10n.publish, icon: Icons.public,
                color: colors.accent, filled: true, loading: _savingPublish, onTap: _anySaving ? null : _publish),
              const SizedBox(height: AppSpacing.sm + 4),
              _ActionButton(label: l10n.saveForMe, icon: Icons.lock_outline,
                color: colors.textMuted, filled: false, loading: _savingPrivate, onTap: _anySaving ? null : _savePrivate),
              const SizedBox(height: AppSpacing.sm + 4),
              _ActionButton(label: l10n.discard, icon: Icons.delete_outline,
                color: HakuyColors.error, filled: false, loading: false, onTap: _anySaving ? null : _confirmDiscard),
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
    required this.label, required this.icon, required this.color,
    required this.filled, required this.loading, this.onTap,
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
          borderRadius: BorderRadius.circular(AppRadius.card),
          border: Border.all(color: color, width: filled ? 0 : 1.5),
        ),
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (loading) ...[
                SizedBox(
                  width: 18, height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2,
                    color: filled ? HakuyColors.darkPrimary : color,
                  ),
                ).animate(onPlay: (c) => c.repeat()).rotate(duration: AppDurations.shimmer),
                const SizedBox(width: AppSpacing.sm + 4),
              ] else ...[
                Icon(icon, color: filled ? HakuyColors.darkPrimary : color, size: AppIconSizes.md),
                const SizedBox(width: 10),
              ],
              Text(label, style: AppTypography.labelLarge(filled ? HakuyColors.darkPrimary : color)),
            ],
          ),
        ),
      ),
    ).animate().fadeIn().slideY(begin: 0.1);
  }
}
