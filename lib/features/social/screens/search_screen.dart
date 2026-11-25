import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hakuy/generated/l10n/app_localizations.dart';

import '../../../core/extensions/hakuy_theme_context.dart';
import '../../../core/design_tokens/app_spacing.dart';
import '../../../core/design_tokens/app_radius.dart';
import '../../../core/design_tokens/app_durations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/models/friendship.dart';
import '../../../shared/models/user_search_result.dart';
import '../services/social_service.dart';
import 'public_profile_screen.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final _searchCtrl = TextEditingController();
  final _service = SocialService();
  List<UserSearchResult> _results = [];
  bool _loading = false;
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
        _loading = false;
      });
      return;
    }
    _debounce = Timer(AppDurations.normal, () async {
      setState(() => _loading = true);
      final results = await _service.searchUsers(query.trim());
      if (mounted) {
        setState(() {
          _results = results;
          _loading = false;
        });
      }
    });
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
        title: Text(l10n.searchFriends, style: AppTypography.headlineMedium(text)),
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
                contentPadding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
              ),
            ),
          ),
          if (_loading)
            const Expanded(child: Center(child: CircularProgressIndicator()))
          else if (_results.isEmpty && _searchCtrl.text.trim().isNotEmpty)
            Expanded(
              child: Center(
                child: Text(l10n.noUsersFound, style: AppTypography.bodyMedium(muted)),
              ),
            )
          else
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                itemCount: _results.length,
                itemBuilder: (context, i) {
                  final user = _results[i];
                  return _SearchResultTile(
                    user: user,
                    service: _service,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => PublicProfileScreen(userId: user.id)),
                      );
                    },
                    onAction: (FriendshipStatus? newStatus) {
                      final idx = _results.indexWhere((r) => r.id == user.id);
                      if (idx != -1) {
                        setState(() {
                          _results[idx] = _results[idx].copyWith(friendshipStatus: newStatus);
                        });
                      }
                    },
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}

class _SearchResultTile extends StatelessWidget {
  final UserSearchResult user;
  final SocialService service;
  final VoidCallback onTap;
  final ValueChanged<FriendshipStatus?> onAction;

  const _SearchResultTile({
    required this.user,
    required this.service,
    required this.onTap,
    required this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.hakuyColors;
    final text   = colors.primary;
    final accent = colors.accent;

    return GestureDetector(
      onTap: onTap,
      child: Container(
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
              backgroundImage: user.avatarUrl != null && user.avatarUrl!.isNotEmpty
                  ? CachedNetworkImageProvider(user.avatarUrl!)
                  : null,
              child: user.avatarUrl == null || user.avatarUrl!.isEmpty
                  ? Text(user.displayLabel.isNotEmpty ? user.displayLabel[0].toUpperCase() : '?',
                        style: AppTypography.labelLarge(accent))
                  : null,
            ),
            const SizedBox(width: AppSpacing.sm + 4),
            Expanded(
              child: Text(user.displayLabel, style: AppTypography.bodyMedium(text)),
            ),
            _buildActionButton(context),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final accent = context.hakuyColors.accent;

    final status = user.friendshipStatus;
    if (status == null) {
      return _SmallButton(
        label: l10n.addFriend,
        color: accent,
        onTap: () async {
          final result = await service.sendFriendRequest(user.id);
          if (result == 'accepted' && context.mounted) {
            await showDialog(
              context: context,
              builder: (ctx) => AlertDialog(
                title: Text(l10n.friendRequestMutualTitle),
                content: Text(l10n.friendRequestMutualMsg(user.displayLabel)),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(ctx),
                    child: Text(l10n.mutualRequestAccept),
                  ),
                ],
              ),
            );
            onAction(FriendshipStatus.accepted);
          } else {
            onAction(FriendshipStatus.pending);
          }
        },
      );
    }
    switch (status) {
      case FriendshipStatus.pending:
        return _SmallButton(label: l10n.pendingStatus, color: accent.withValues(alpha: 0.5), onTap: null);
      case FriendshipStatus.accepted:
        return _SmallButton(label: l10n.friendsStatus, color: accent.withValues(alpha: 0.5), onTap: null);
      case FriendshipStatus.blocked:
        // Blocker can unblock from search
        if (user.friendshipRequesterId == service.uid) {
          return _SmallButton(
            label: l10n.unblock,
            color: HakuyColors.error,
            onTap: () async {
              await service.unblockUser(user.id);
              onAction(null);
            },
          );
        }
        return _SmallButton(label: l10n.blockedStatus, color: HakuyColors.error, onTap: null);
    }
  }
}

class _SmallButton extends StatelessWidget {
  final String label;
  final Color color;
  final VoidCallback? onTap;

  const _SmallButton({required this.label, required this.color, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(AppRadius.sm + 4),
        ),
        child: Text(label, style: AppTypography.labelMedium(color)),
      ),
    );
  }
}
