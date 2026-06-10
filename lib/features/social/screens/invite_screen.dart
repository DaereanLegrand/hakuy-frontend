import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:juega/generated/l10n/app_localizations.dart';

import '../../../core/extensions/juega_theme_context.dart';
import '../../../core/design_tokens/app_spacing.dart';
import '../../../core/design_tokens/app_radius.dart';
import '../../../core/design_tokens/app_durations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/models/user_search_result.dart';
import '../services/social_service.dart';

class InviteScreen extends StatefulWidget {
  final String groupId;
  final List<String> existingMemberIds;

  const InviteScreen({super.key, required this.groupId, required this.existingMemberIds});

  @override
  State<InviteScreen> createState() => _InviteScreenState();
}

class _InviteScreenState extends State<InviteScreen> {
  final _searchCtrl = TextEditingController();
  final _service = SocialService();
  List<UserSearchResult> _results = [];
  final Set<String> _selectedIds = {};
  bool _loading = false;
  bool _searching = false;
  Timer? _debounce;

  @override
  void dispose() {
    _searchCtrl.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    _debounce?.cancel();
    if (query.trim().isEmpty) {
      setState(() {
        _results = [];
        _searching = false;
      });
      return;
    }
    _debounce = Timer(AppDurations.normal, () async {
      setState(() => _searching = true);
      final results = await _service.searchUsers(query.trim());
      final filtered = results.where((u) => !widget.existingMemberIds.contains(u.id)).toList();
      if (mounted) {
        setState(() {
          _results = filtered;
          _searching = false;
        });
      }
    });
  }

  Future<void> _invite() async {
    setState(() => _loading = true);
    for (final uid in _selectedIds) {
      await _service.inviteMember(widget.groupId, uid);
    }
    if (mounted) Navigator.pop(context);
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
        title: Text(l10n.inviteMembers, style: AppTypography.headlineMedium(text)),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: accent),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg - 4, vertical: AppSpacing.sm),
            child: TextField(
              controller: _searchCtrl,
              onChanged: _onSearchChanged,
              autofocus: true,
              style: AppTypography.bodyMedium(text),
              decoration: InputDecoration(
                hintText: l10n.searchHint,
                hintStyle: AppTypography.bodyMedium(muted),
                filled: true,
                fillColor: colors.surface.withValues(alpha: 0.5),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.card),
                  borderSide: BorderSide.none,
                ),
                prefixIcon: Icon(Icons.search, color: muted),
              ),
            ),
          ),
          if (_selectedIds.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg - 4, vertical: AppSpacing.sm),
              child: SizedBox(
                width: double.infinity,
                child: GestureDetector(
                  onTap: _loading ? null : _invite,
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm + 6),
                    decoration: BoxDecoration(
                      color: accent,
                      borderRadius: BorderRadius.circular(AppRadius.card),
                    ),
                    child: Center(
                      child: _loading
                          ? const SizedBox(width: AppSpacing.lg, height: AppSpacing.lg, child: CircularProgressIndicator(color: JuegaColors.darkPrimary, strokeWidth: 2))
                          : Text(l10n.inviteButton('${_selectedIds.length}'), style: AppTypography.labelLarge(JuegaColors.darkPrimary)),
                    ),
                  ),
                ),
              ),
            ),
          if (_searching)
            const Expanded(child: Center(child: CircularProgressIndicator()))
          else if (_results.isEmpty && _searchCtrl.text.trim().isNotEmpty)
            Expanded(child: Center(child: Text(l10n.noUsersFound, style: AppTypography.bodyMedium(muted))))
          else
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                itemCount: _results.length,
                itemBuilder: (context, i) {
                  final user = _results[i];
                  final selected = _selectedIds.contains(user.id);
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        if (selected) {
                          _selectedIds.remove(user.id);
                        } else {
                          _selectedIds.add(user.id);
                        }
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
                      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm + 4),
                      decoration: BoxDecoration(
                        color: selected
                            ? accent.withValues(alpha: 0.15)
                            : colors.surface.withValues(alpha: 0.3),
                        borderRadius: BorderRadius.circular(AppRadius.card),
                        border: selected ? Border.all(color: accent.withValues(alpha: 0.3)) : null,
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 20,
                            backgroundColor: accent.withValues(alpha: 0.15),
                            backgroundImage: user.avatarUrl != null && user.avatarUrl!.isNotEmpty
                                ? CachedNetworkImageProvider(user.avatarUrl!)
                                : null,
                            child: user.avatarUrl == null || user.avatarUrl!.isEmpty
                                ? Text(user.username[0].toUpperCase(), style: AppTypography.labelLarge(accent))
                                : null,
                          ),
                          const SizedBox(width: AppSpacing.sm + 4),
                          Expanded(child: Text(user.username, style: AppTypography.bodyMedium(text))),
                          Container(
                            width: AppSpacing.lg,
                            height: AppSpacing.lg,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: selected ? accent : Colors.transparent,
                              border: Border.all(color: selected ? accent : muted, width: 2),
                            ),
                            child: selected ? const Icon(Icons.check, color: JuegaColors.darkPrimary, size: 14) : null,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}
