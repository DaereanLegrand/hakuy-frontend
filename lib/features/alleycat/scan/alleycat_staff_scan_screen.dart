import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/supabase_schema.dart';
import '../../../core/design_tokens/app_icons.dart';
import '../../../core/design_tokens/app_spacing.dart';
import '../../../core/extensions/error_mapper.dart';
import '../../../core/extensions/hakuy_theme_context.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/app_logger.dart';
import '../../../generated/l10n/app_localizations.dart';
import '../../../shared/models/alleycat_checkpoint.dart';
import '../../../shared/models/alleycat_event.dart';
import '../../../shared/services/supabase_config.dart';
import '../../../shared/widgets/hakuy_error_view.dart';
import '../providers/alleycat_providers.dart';
import '../providers/alleycat_staff_providers.dart';
import '../providers/roles_provider.dart';
import 'alleycat_checkpoint_picker_screen.dart';

final _log = AppLogger('AlleyCatStaffScan');

// [ALLC-ROLE] Staff can't list all events; fetch just the one they're scanning.
final _staffEventProvider =
    FutureProvider.autoDispose.family<AlleyCatEvent?, String>((ref, id) async {
  try {
    final row = await SupabaseConfig.client
        .from(SupabaseSchema.alleycatEvents)
        .select()
        .eq(SupabaseSchema.colId, id)
        .maybeSingle();
    if (row == null) return null;
    return AlleyCatEvent.fromJson(row);
  } catch (e, st) {
    _log.error('staff event fetch error', e, st);
    rethrow;
  }
});

/// [ALLC-QR] Staff entry point: pick a checkpoint, then open the scanner.
///
/// Admins and `scope == 'all'` staff see every checkpoint; `scope ==
/// 'checkpoint'` staff see only theirs. Non-QR events are shown as disabled.
class AlleyCatStaffScanScreen extends ConsumerWidget {
  const AlleyCatStaffScanScreen({super.key, required this.eventId});

  final String eventId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.hakuyColors;
    final l10n = AppLocalizations.of(context);
    final eventAsync = ref.watch(_staffEventProvider(eventId));
    final isAdmin = ref.watch(isAdminProvider);
    final scopeAsync = ref.watch(myEventStaffScopeProvider(eventId));
    final checkpointsAsync = ref.watch(alleycatCheckpointsProvider(eventId));

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        backgroundColor: colors.background,
        foregroundColor: colors.primary,
        title: Text(l10n.alleycatScanTitle),
      ),
      body: eventAsync.when(
        loading: () => Center(
          child: CircularProgressIndicator(color: colors.accentForeground),
        ),
        error: (e, _) => Center(
          child: HakuyErrorView(
            message: e.toAppError().message,
            onRetry: () => ref.invalidate(_staffEventProvider(eventId)),
          ),
        ),
        data: (event) {
          if (event == null) {
            return Center(
              child: HakuyErrorView(message: l10n.alleycatEventNotFound),
            );
          }
          if (!event.qrEnabled) {
            return _QrDisabled(colors: colors);
          }
          if (!isAdmin && scopeAsync.isLoading) {
            return Center(
              child: CircularProgressIndicator(color: colors.accentForeground),
            );
          }
          final scope = scopeAsync.value;
          if (!isAdmin && scope == null) {
            return Center(
              child: HakuyErrorView(message: l10n.alleycatStaffNotStaff),
            );
          }

          return checkpointsAsync.when(
            loading: () => Center(
              child:
                  CircularProgressIndicator(color: colors.accentForeground),
            ),
            error: (e, _) => Center(
              child: HakuyErrorView(
                message: e.toAppError().message,
                onRetry: () =>
                    ref.invalidate(alleycatCheckpointsProvider(eventId)),
              ),
            ),
            data: (checkpoints) {
              final visible = _visibleCheckpoints(
                checkpoints: checkpoints,
                isAdmin: isAdmin,
                checkpointId: scope?.checkpointId,
                allScope: scope?.scope == 'all',
              );
              return AlleyCatCheckpointPickerList(
                checkpoints: visible,
                onSelected: (cp) => context.push(
                  Routes.alleycatScanFor(eventId, checkpointId: cp.id),
                ),
              );
            },
          );
        },
      ),
    );
  }

  List<AlleyCatCheckpoint> _visibleCheckpoints({
    required List<AlleyCatCheckpoint> checkpoints,
    required bool isAdmin,
    required String? checkpointId,
    required bool allScope,
  }) {
    if (isAdmin || allScope) return checkpoints;
    return checkpoints.where((c) => c.id == checkpointId).toList();
  }
}

class _QrDisabled extends StatelessWidget {
  const _QrDisabled({required this.colors});

  final HakuyColorScheme colors;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.qr_code_2, size: AppIconSizes.xxl, color: colors.textMuted),
            const SizedBox(height: AppSpacing.md),
            Text(l10n.alleycatStaffQrDisabledTitle,
                style: AppTypography.headlineSmall(colors.primary)),
            const SizedBox(height: AppSpacing.sm),
            Text(
              l10n.alleycatStaffQrDisabledBody,
              textAlign: TextAlign.center,
              style: AppTypography.bodySmall(colors.textMuted),
            ),
          ],
        ),
      ),
    );
  }
}
