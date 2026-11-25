import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/design_tokens/app_radius.dart';
import '../../../../core/design_tokens/app_spacing.dart';
import '../../../../core/extensions/hakuy_theme_context.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../generated/l10n/app_localizations.dart';
import '../../../../shared/models/alleycat_checkpoint.dart';
import '../../../../shared/models/alleycat_event_staff.dart';
import '../../../../shared/models/user_search_result.dart';
import '../../../auth/providers/auth_provider.dart';
import '../../providers/alleycat_admin_providers.dart';
import '../../providers/user_search_provider.dart';

/// [ALLC-ROLE] Opens the staff assignment picker. Returns true when a staff
/// member was assigned.
Future<bool?> showStaffPickerSheet(
  BuildContext context, {
  required String eventId,
  required List<AlleyCatCheckpoint> checkpoints,
}) {
  return showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => StaffPickerSheet(
      eventId: eventId,
      checkpoints: checkpoints,
    ),
  );
}

class StaffPickerSheet extends ConsumerStatefulWidget {
  const StaffPickerSheet({
    super.key,
    required this.eventId,
    required this.checkpoints,
  });

  final String eventId;
  final List<AlleyCatCheckpoint> checkpoints;

  @override
  ConsumerState<StaffPickerSheet> createState() => _StaffPickerSheetState();
}

class _StaffPickerSheetState extends ConsumerState<StaffPickerSheet> {
  final _controller = TextEditingController();
  Timer? _debounce;
  List<UserSearchResult> _results = const [];
  bool _searching = false;
  String? _error;
  String? _assigningUserId;

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onQueryChanged(String query) {
    _debounce?.cancel();
    if (query.trim().length < 2) {
      setState(() {
        _results = const [];
        _searching = false;
      });
      return;
    }
    _debounce = Timer(const Duration(milliseconds: 300), () => _search(query));
  }

  Future<void> _search(String query) async {
    setState(() {
      _searching = true;
      _error = null;
    });
    final myId = ref.read(currentUserProvider)?.id;
    final results = await ref.read(userSearchProvider).search(query);
    if (!mounted) return;
    setState(() {
      _searching = false;
      _results = results.where((u) => u.id.isNotEmpty && u.id != myId).toList();
    });
  }

  Future<void> _chooseScope(UserSearchResult user) async {
    final l10n = AppLocalizations.of(context);
    final choice = await _showScopeDialog(user);
    if (choice == null || !mounted) return;

    setState(() {
      _assigningUserId = user.id;
      _error = null;
    });
    final result = await ref.read(alleycatEventAdminProvider).assignStaff(
          eventId: widget.eventId,
          userId: user.id,
          scope: choice.scope,
          checkpointId: choice.checkpointId,
        );
    if (!mounted) return;
    setState(() => _assigningUserId = null);
    if (result.isOk) {
      Navigator.of(context).pop(true);
    } else {
      setState(() => _error = l10n.alleycatAdminAssignStaffFailed);
    }
  }

  Future<_ScopeChoice?> _showScopeDialog(UserSearchResult user) {
    final l10n = AppLocalizations.of(context);
    var scope = AlleyCatStaffScope.all;
    String? checkpointId;
    return showDialog<_ScopeChoice>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) {
          return AlertDialog(
            backgroundColor: context.hakuyColors.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.xl),
            ),
            title: Text(
              l10n.alleycatAdminScopeDialogTitle(user.displayLabel),
              style: AppTypography.headlineSmall(context.hakuyColors.primary),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    scope == AlleyCatStaffScope.all
                        ? Icons.radio_button_checked
                        : Icons.radio_button_unchecked,
                    color: context.hakuyColors.accentForeground,
                  ),
                  title: Text(l10n.alleycatAdminScopeAll),
                  onTap: () => setDialogState(() {
                    scope = AlleyCatStaffScope.all;
                    checkpointId = null;
                  }),
                ),
                ListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    scope == AlleyCatStaffScope.checkpoint
                        ? Icons.radio_button_checked
                        : Icons.radio_button_unchecked,
                    color: context.hakuyColors.accentForeground,
                  ),
                  title: Text(l10n.alleycatAdminScopeOneStation),
                  onTap: () => setDialogState(() {
                    scope = AlleyCatStaffScope.checkpoint;
                    checkpointId ??= widget.checkpoints.isNotEmpty
                        ? widget.checkpoints.first.id
                        : null;
                  }),
                ),
                if (scope == AlleyCatStaffScope.checkpoint)
                  DropdownButtonFormField<String>(
                    initialValue: checkpointId,
                    decoration: InputDecoration(
                        labelText: l10n.alleycatAdminScopeStation),
                    items: [
                      for (final cp in widget.checkpoints)
                        DropdownMenuItem(value: cp.id, child: Text(cp.name)),
                    ],
                    onChanged: (v) => setDialogState(() => checkpointId = v),
                  ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: Text(l10n.cancel),
              ),
              TextButton(
                onPressed: scope == AlleyCatStaffScope.checkpoint &&
                        checkpointId == null
                    ? null
                    : () => Navigator.pop(
                          ctx,
                          _ScopeChoice(scope, checkpointId),
                        ),
                child: Text(l10n.alleycatAdminAssign),
              ),
            ],
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.hakuyColors;
    final l10n = AppLocalizations.of(context);
    final maxHeight = MediaQuery.of(context).size.height * 0.9;
    final minResultsHeight = MediaQuery.of(context).size.height * 0.45;

    return Padding(
      padding:
          EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: maxHeight),
        child: Container(
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(AppRadius.bottomSheet),
            ),
            border: Border.all(color: colors.border.withValues(alpha: 0.4)),
          ),
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Center(child: _grabber(colors)),
                  const SizedBox(height: AppSpacing.md),
                  Row(
                    children: [
                      Expanded(
                        child: Text(l10n.alleycatAdminAddStaff,
                            style: AppTypography.headlineSmall(colors.primary)),
                      ),
                      IconButton(
                        icon: Icon(Icons.close, color: colors.textMuted),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  TextField(
                    controller: _controller,
                    autofocus: true,
                    onChanged: _onQueryChanged,
                    style: AppTypography.bodyMedium(colors.primary),
                    decoration: InputDecoration(
                      hintText: l10n.alleycatAdminSearchUserHint,
                      hintStyle: AppTypography.bodySmall(colors.textMuted),
                      prefixIcon: Icon(Icons.search, color: colors.textMuted),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(AppRadius.sm + 6),
                      ),
                    ),
                  ),
                  if (_error != null) ...[
                    const SizedBox(height: AppSpacing.sm),
                    Text(_error!,
                        style: AppTypography.bodySmall(HakuyColors.error)),
                  ],
                  const SizedBox(height: AppSpacing.md),
                  Flexible(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(minHeight: minResultsHeight),
                      child: _resultsView(colors),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _resultsView(HakuyColorScheme colors) {
    final l10n = AppLocalizations.of(context);
    if (_searching) {
      return const Padding(
        padding: EdgeInsets.all(AppSpacing.lg),
        child: Center(child: CircularProgressIndicator()),
      );
    }
    if (_results.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Text(
            _controller.text.trim().isEmpty
                ? l10n.alleycatAdminSearchUserPrompt
                : l10n.noUsersFound,
            textAlign: TextAlign.center,
            style: AppTypography.bodyMedium(colors.textMuted),
          ),
        ),
      );
    }
    return ListView.builder(
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      itemCount: _results.length,
      itemBuilder: (context, i) {
        final user = _results[i];
        final assigning = _assigningUserId == user.id;
        return GestureDetector(
          onTap: assigning ? null : () => _chooseScope(user),
          child: Container(
            margin: const EdgeInsets.only(bottom: AppSpacing.sm),
            padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md, vertical: AppSpacing.sm + 4),
            decoration: BoxDecoration(
              color: colors.surface.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(AppRadius.card),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: colors.accent.withValues(alpha: 0.15),
                  backgroundImage: user.avatarUrl != null &&
                          user.avatarUrl!.isNotEmpty
                      ? CachedNetworkImageProvider(user.avatarUrl!)
                      : null,
                  child: user.avatarUrl == null || user.avatarUrl!.isEmpty
                      ? Text(
                          user.displayLabel.isEmpty
                              ? '?'
                              : user.displayLabel[0].toUpperCase(),
                          style:
                              AppTypography.labelLarge(colors.accentForeground),
                        )
                      : null,
                ),
                const SizedBox(width: AppSpacing.sm + 4),
                Expanded(
                  child: Text(user.displayLabel,
                      style: AppTypography.bodyMedium(colors.primary)),
                ),
                assigning
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Icon(Icons.add, color: colors.accentForeground),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _grabber(HakuyColorScheme colors) {
    return Container(
      width: 40,
      height: 4,
      decoration: BoxDecoration(
        color: colors.textMuted.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
    );
  }
}

class _ScopeChoice {
  const _ScopeChoice(this.scope, this.checkpointId);

  final AlleyCatStaffScope scope;
  final String? checkpointId;
}
