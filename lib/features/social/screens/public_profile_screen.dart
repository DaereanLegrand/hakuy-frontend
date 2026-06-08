import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:juega/generated/l10n/app_localizations.dart';

import '../../../core/extensions/juega_theme_context.dart';
import '../../../core/design_tokens/app_spacing.dart';
import '../../../core/design_tokens/app_radius.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../models/social_models.dart';
import '../services/social_service.dart';
import '../providers/friends_groups_provider.dart';

class PublicProfileScreen extends ConsumerStatefulWidget {
  final String userId;

  const PublicProfileScreen({super.key, required this.userId});

  @override
  ConsumerState<PublicProfileScreen> createState() => _PublicProfileScreenState();
}

class _PublicProfileScreenState extends ConsumerState<PublicProfileScreen> {
  final _service = SocialService();
  Map<String, dynamic>? _profile;
  FriendshipStatus? _status;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final results = await Future.wait([
      _service.getUserProfile(widget.userId),
      _service.getFriendshipStatus(widget.userId),
    ]);
    if (mounted) {
      setState(() {
        _profile = results[0] as Map<String, dynamic>?;
        _status = results[1] as FriendshipStatus?;
        _loading = false;
      });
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
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: accent),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          PopupMenuButton<String>(
            icon: Icon(Icons.more_horiz, color: accent),
            onSelected: (v) async {
              if (v == 'block') {
                await ref.read(friendsGroupsProvider.notifier).blockUser(widget.userId);
                _load();
              } else if (v == 'unblock') {
                await ref.read(friendsGroupsProvider.notifier).unblockUser(widget.userId);
                _load();
              } else if (v == 'remove') {
                final id = await _service.getFriendshipIdForUser(widget.userId);
                if (id != null) {
                  await ref.read(friendsGroupsProvider.notifier).removeFriend(id);
                  _load();
                }
              }
            },
            itemBuilder: (_) {
              final items = <PopupMenuEntry<String>>[];
              if (_status == FriendshipStatus.blocked) {
                items.add(PopupMenuItem(value: 'unblock', child: Text(l10n.unblock, style: AppTypography.bodyMedium(text))));
              } else {
                items.add(PopupMenuItem(value: 'block', child: Text(l10n.blocked, style: AppTypography.bodyMedium(JuegaColors.error))));
                if (_status == FriendshipStatus.accepted) {
                  items.add(PopupMenuItem(value: 'remove', child: Text(l10n.removeFriend, style: AppTypography.bodyMedium(JuegaColors.error))));
                }
              }
              return items;
            },
          ),
        ],
      ),
      body: _loading
          ? Center(child: CircularProgressIndicator(color: accent))
          : _profile == null
              ? Center(child: Text(l10n.userNotFound, style: AppTypography.bodyMedium(muted)))
              : Column(
                  children: [
                      const SizedBox(height: AppSpacing.lg),
                      CircleAvatar(
                        radius: 48,
                        backgroundColor: accent.withValues(alpha: 0.15),
                        backgroundImage: _profile!['avatar_url'] != null && (_profile!['avatar_url'] as String).isNotEmpty
                            ? CachedNetworkImageProvider(_profile!['avatar_url'] as String)
                            : null,
                        child: _profile!['avatar_url'] == null
                            ? Text(((_profile!['display_name'] as String?) ?? '?')[0].toUpperCase(),
                                  style: AppTypography.displayLarge(accent))
                            : null,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Text(_profile!['display_name'] as String? ?? l10n.user, style: AppTypography.headlineLarge(text)),
                      const SizedBox(height: AppSpacing.lg),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
                        child: _buildFriendButton(accent, colors),
                    ),
                  ],
                ),
    );
  }

  Widget _buildFriendButton(Color accent, JuegaColorScheme colors) {
    final l10n = AppLocalizations.of(context);
    if (_status == null) {
      return GestureDetector(
        onTap: () async {
          await ref.read(friendsGroupsProvider.notifier).sendFriendRequest(widget.userId);
          _load();
        },
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
          decoration: BoxDecoration(
            color: accent,
            borderRadius: BorderRadius.circular(AppRadius.card),
          ),
          child: Center(child: Text(l10n.addFriendLabel, style: AppTypography.labelLarge(JuegaColors.darkPrimary))),
        ),
      );
    }
    switch (_status!) {
      case FriendshipStatus.pending:
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
          decoration: BoxDecoration(
            color: accent.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(AppRadius.card),
          ),
          child: Center(child: Text(l10n.pendingStatus, style: AppTypography.labelLarge(accent))),
        );
      case FriendshipStatus.accepted:
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
          decoration: BoxDecoration(
            color: JuegaColors.success.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(AppRadius.card),
          ),
          child: Center(child: Text(l10n.friendsStatus, style: AppTypography.labelLarge(JuegaColors.success))),
        );
      case FriendshipStatus.blocked:
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
          decoration: BoxDecoration(
            color: JuegaColors.error.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(AppRadius.card),
          ),
          child: Center(child: Text(l10n.blockedStatus, style: AppTypography.labelLarge(JuegaColors.error))),
        );
    }
  }
}
