import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:juega/generated/l10n/app_localizations.dart';

import '../../../core/extensions/juega_theme_context.dart';
import '../../../core/design_tokens/app_spacing.dart';
import '../../../core/design_tokens/app_radius.dart';
import '../../../core/theme/app_typography.dart';
import '../providers/friends_groups_provider.dart';
import '../services/social_service.dart';

class BlockedUsersScreen extends ConsumerStatefulWidget {
  const BlockedUsersScreen({super.key});

  @override
  ConsumerState<BlockedUsersScreen> createState() => _BlockedUsersScreenState();
}

class _BlockedUsersScreenState extends ConsumerState<BlockedUsersScreen> {
  final _service = SocialService();
  List<Map<String, dynamic>> _profiles = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final blocked = await _service.getBlockedUsers();
    final profiles = <Map<String, dynamic>>[];
    for (final b in blocked) {
      final p = await _service.getUserProfile(b['blocked_user_id'] as String);
      if (p != null) profiles.add(p);
    }
    if (mounted) setState(() => _profiles = profiles);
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
        title: Text(l10n.blockedUsersTitle, style: AppTypography.headlineMedium(text)),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: accent),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: _profiles.isEmpty
          ? Center(child: Text(l10n.noBlockedUsers, style: AppTypography.bodyMedium(muted)))
          : ListView.builder(
              padding: const EdgeInsets.all(AppSpacing.md),
              itemCount: _profiles.length,
              itemBuilder: (context, i) {
                final p = _profiles[i];
                final uid = p['id'] as String;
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
                        backgroundImage: p['avatar_url'] != null && (p['avatar_url'] as String).isNotEmpty
                            ? CachedNetworkImageProvider(p['avatar_url'] as String)
                            : null,
                        child: p['avatar_url'] == null
                            ? Text((p['display_name'] as String? ?? '?')[0].toUpperCase(),
                                  style: AppTypography.labelLarge(accent))
                            : null,
                      ),
                      const SizedBox(width: AppSpacing.sm + 4),
                      Expanded(child: Text(p['display_name'] as String? ?? l10n.user, style: AppTypography.bodyMedium(text))),
                      GestureDetector(
                        onTap: () async {
                          await ref.read(friendsGroupsProvider.notifier).unblockUser(uid);
                          _load();
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm + 6, vertical: AppSpacing.sm),
                          decoration: BoxDecoration(
                            color: accent.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(AppRadius.sm + 4),
                          ),
                          child: Text(l10n.unblock, style: AppTypography.labelMedium(accent)),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
