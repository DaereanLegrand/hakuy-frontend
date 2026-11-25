import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hakuy/generated/l10n/app_localizations.dart';

import '../../../core/extensions/hakuy_theme_context.dart';
import '../../../core/design_tokens/app_spacing.dart';
import '../../../core/design_tokens/app_radius.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/models/profile.dart';
import '../providers/friends_groups_provider.dart';
import '../services/social_service.dart';

class BlockedUsersScreen extends ConsumerStatefulWidget {
  const BlockedUsersScreen({super.key});

  @override
  ConsumerState<BlockedUsersScreen> createState() => _BlockedUsersScreenState();
}

class _BlockedUsersScreenState extends ConsumerState<BlockedUsersScreen> {
  final _service = SocialService();
  List<Profile> _profiles = [];
  bool _isLoading = true;
  final Set<String> _unblockingIds = {};

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    if (mounted) setState(() => _isLoading = true);
    final blocked = await _service.getBlockedUsers();
    final profiles = <Profile>[];
    for (final b in blocked) {
      final p = await _service.getUserProfile(b.id);
      if (p != null) profiles.add(p);
    }
    if (mounted) {
      setState(() {
      _profiles = profiles;
      _isLoading = false;
    });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.hakuyColors;
    final bg     = colors.background;
    final accent = colors.accent;
    final muted  = colors.textMuted;
    final text   = colors.primary;

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: bg,
        surfaceTintColor: Colors.transparent,
        title: Text(l10n.blockedUsersTitle, style: AppTypography.headlineMedium(text)),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: accent),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: _isLoading && _profiles.isEmpty
          ? Center(child: CircularProgressIndicator(color: accent))
          : RefreshIndicator(
              onRefresh: _load,
              child: _profiles.isEmpty
                  ? ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      children: [SizedBox(height: MediaQuery.of(context).size.height * 0.4, child: Center(child: Text(l10n.noBlockedUsers, style: AppTypography.bodyMedium(muted))))],
                    )
                  : ListView.builder(
                      physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(AppSpacing.md),
              itemCount: _profiles.length,
              itemBuilder: (context, i) {
                final p = _profiles[i];
                final uid = p.id;
                return Container(
                  margin: const EdgeInsets.only(bottom: AppSpacing.sm),
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm + 4),
                  decoration: BoxDecoration(
                    color: colors.surface.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(AppRadius.card),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 22,
                        backgroundColor: accent.withValues(alpha: 0.15),
                        backgroundImage: p.avatarUrl != null && p.avatarUrl!.isNotEmpty
                            ? CachedNetworkImageProvider(p.avatarUrl!)
                            : null,
                        child: p.avatarUrl == null
                            ? Text((p.displayName ?? '?')[0].toUpperCase(),
                                  style: AppTypography.labelLarge(accent))
                            : null,
                      ),
                      const SizedBox(width: AppSpacing.sm + 4),
                      Expanded(child: Text(p.displayName ?? l10n.user, style: AppTypography.bodyMedium(text))),
                      GestureDetector(
                        onTap: _unblockingIds.contains(uid)
                            ? null
                            : () async {
                                setState(() => _unblockingIds.add(uid));
                                await ref.read(friendsGroupsProvider.notifier).unblockUser(uid);
                                setState(() => _unblockingIds.remove(uid));
                                _load();
                              },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm + 6, vertical: AppSpacing.sm),
                          decoration: BoxDecoration(
                            color: accent.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(AppRadius.sm + 4),
                          ),
                          child: _unblockingIds.contains(uid)
                              ? SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: accent))
                              : Text(l10n.unblock, style: AppTypography.labelMedium(accent)),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
    );
  }
}
