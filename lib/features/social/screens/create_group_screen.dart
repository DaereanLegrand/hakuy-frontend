import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:juega/generated/l10n/app_localizations.dart';

import '../../../core/extensions/juega_theme_context.dart';
import '../../../core/design_tokens/app_spacing.dart';
import '../../../core/design_tokens/app_radius.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../providers/friends_groups_provider.dart';

class CreateGroupScreen extends ConsumerStatefulWidget {
  const CreateGroupScreen({super.key});

  @override
  ConsumerState<CreateGroupScreen> createState() => _CreateGroupScreenState();
}

class _CreateGroupScreenState extends ConsumerState<CreateGroupScreen> {
  final _nameCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  Future<void> _create() async {
    final name = _nameCtrl.text.trim();
    if (name.isEmpty) return;

    setState(() => _loading = true);
    try {
      await ref.read(friendsGroupsProvider.notifier).createGroup(
            name,
            _descCtrl.text.trim().isEmpty ? null : _descCtrl.text.trim(),
          );
      if (mounted) Navigator.pop(context);
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.juegaColors;
    final bg     = colors.background;
    final accent = colors.accent;
    final muted  = colors.textMuted;
    final text   = colors.primary;

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: bg,
        surfaceTintColor: Colors.transparent,
        title: Text(l10n.createGroup, style: AppTypography.headlineMedium(text)),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: accent),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.lg - 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Icon(Icons.groups, size: 64, color: accent),
            const SizedBox(height: AppSpacing.lg),
            TextField(
              controller: _nameCtrl,
              style: AppTypography.bodyMedium(text),
              decoration: InputDecoration(
                labelText: l10n.groupName,
                labelStyle: AppTypography.bodyMedium(muted),
                filled: true,
                fillColor: colors.surface.withValues(alpha: 0.5),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.card),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            TextField(
              controller: _descCtrl,
              maxLines: 3,
              style: AppTypography.bodyMedium(text),
              decoration: InputDecoration(
                labelText: l10n.descriptionOptional,
                labelStyle: AppTypography.bodyMedium(muted),
                filled: true,
                fillColor: colors.surface.withValues(alpha: 0.5),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.card),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            GestureDetector(
              onTap: _loading ? null : _create,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                decoration: BoxDecoration(
                  color: accent,
                  borderRadius: BorderRadius.circular(AppRadius.card),
                ),
                child: Center(
                  child: _loading
                      ? const SizedBox(width: AppSpacing.lg, height: AppSpacing.lg, child: CircularProgressIndicator(color: JuegaColors.darkPrimary, strokeWidth: 2))
                      : Text(l10n.createGroup, style: AppTypography.labelLarge(JuegaColors.darkPrimary)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
