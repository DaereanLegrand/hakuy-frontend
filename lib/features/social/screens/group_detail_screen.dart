import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:juega/generated/l10n/app_localizations.dart';

import '../../../core/extensions/juega_theme_context.dart';
import '../../../core/design_tokens/app_spacing.dart';
import '../../../core/design_tokens/app_radius.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/widgets/main_shell.dart';
import '../../../shared/models/vgroup.dart';
import '../../../shared/models/group_member.dart';
import '../services/social_service.dart';
import '../providers/friends_groups_provider.dart';
import 'invite_screen.dart';

class GroupDetailScreen extends ConsumerStatefulWidget {
  final String groupId;
  final String groupName;

  const GroupDetailScreen({super.key, required this.groupId, required this.groupName});

  @override
  ConsumerState<GroupDetailScreen> createState() => _GroupDetailScreenState();
}

class _GroupDetailScreenState extends ConsumerState<GroupDetailScreen> {
  final _service = SocialService();
  VGroup? _group;
  List<GroupMember> _members = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final results = await Future.wait([
      _service.getGroup(widget.groupId),
      _service.getGroupMembers(widget.groupId),
    ]);
    if (mounted) {
      setState(() {
        _group = results[0] as VGroup?;
        _members = results[1] as List<GroupMember>;
        _loading = false;
      });
    }
  }

  Future<void> _showMemberActions(GroupMember member) async {
    final l10n = AppLocalizations.of(context);
    final colors = context.juegaColors;
    final accent = colors.accent;

    if (member.userId == _service.uid) return;

    final actions = <String>[];
    final myMember = _members.where((m) => m.userId == _service.uid).firstOrNull;
    final isGroupAdmin = myMember?.role == GroupRole.group_admin;
    final isCoAdmin = myMember?.role == GroupRole.co_admin;
    final isAdmin = isGroupAdmin || isCoAdmin;

    if (isAdmin) {
      // co-admin cannot kick admin or co-admin
      if (isGroupAdmin || (member.role != GroupRole.group_admin && member.role != GroupRole.co_admin)) {
        actions.add(l10n.kickMember);
      }
      if (member.role != GroupRole.group_admin) {
        actions.add(member.role == GroupRole.co_admin ? l10n.demoteToMember : l10n.promoteToCoAdmin);
      }
      if (member.role == GroupRole.co_admin) {
        actions.add(l10n.transferAdmin);
      }
    }

    if (actions.isEmpty) return;

    final inset = MainShell.navBarInset(context);
    final result = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(AppRadius.xxl)),
        ),
        padding: EdgeInsets.fromLTRB(AppSpacing.lg - 4, AppSpacing.lg - 4, AppSpacing.lg - 4, AppSpacing.lg - 4 + inset),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: actions.map((a) => ListTile(
            leading: Icon(a.contains('Kick') ? Icons.remove_circle : Icons.swap_horiz, color: accent),
            title: Text(a, style: AppTypography.bodyMedium(colors.primary)),
            onTap: () => Navigator.pop(ctx, a),
          )).toList(),
        ),
      ),
    );

    if (result != null) {
      if (result == l10n.kickMember) {
        await _service.kickMember(widget.groupId, member.userId);
      } else if (result == l10n.promoteToCoAdmin) {
        await _service.setMemberRole(widget.groupId, member.userId, 'co_admin');
      } else if (result == l10n.demoteToMember) {
        await _service.setMemberRole(widget.groupId, member.userId, 'member');
      } else if (result == l10n.transferAdmin) {
        await _service.transferAdmin(widget.groupId, member.userId);
      }
      _load();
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
    final myMember = _members.where((m) => m.userId == _service.uid).firstOrNull;
    final isAdmin = myMember != null &&
        (myMember.role == GroupRole.group_admin || myMember.role == GroupRole.co_admin);

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: bg,
        surfaceTintColor: Colors.transparent,
        title: Text(widget.groupName, style: AppTypography.headlineMedium(text)),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: accent),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          if (isAdmin)
            IconButton(
              icon: Icon(Icons.person_add, color: accent),
              onPressed: () async {
                await Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => InviteScreen(groupId: widget.groupId, existingMemberIds: _members.map((m) => m.userId).toList()),
                  ),
                );
                _load();
              },
            ),
        ],
      ),
      body: _loading
          ? Center(child: CircularProgressIndicator(color: accent))
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (_group?.description != null && _group!.description!.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(AppSpacing.lg - 4, AppSpacing.sm, AppSpacing.lg - 4, AppSpacing.md),
                    child: Text(_group!.description!, style: AppTypography.bodyMedium(muted)),
                  ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg - 4),
                  child: Row(
                    children: [
                      Text('${_members.length} miembros', style: AppTypography.headlineSmall(text)),
                      const Spacer(),
                      TextButton.icon(
                        onPressed: () async {
                          final confirm = await showDialog<bool>(
                            context: context,
                            builder: (c) => AlertDialog(
                              title: Text(l10n.confirmLeaveGroup, style: AppTypography.headlineMedium(text)),
                              content: Text(l10n.confirmLeaveGroupMsg(widget.groupName)),
                              actions: [
                                TextButton(onPressed: () => Navigator.pop(c, false), child: Text(l10n.cancel)),
                                TextButton(onPressed: () => Navigator.pop(c, true), child: Text(l10n.leaveGroup, style: AppTypography.labelMedium(colors.error))),
                              ],
                            ),
                          );
                          if (confirm == true) {
                            ref.read(friendsGroupsProvider.notifier).leaveGroup(widget.groupId);
                            if (mounted) Navigator.pop(context);
                          }
                        },
                        icon: Icon(Icons.exit_to_app, color: colors.error),
                        label: Text(l10n.leave, style: AppTypography.labelMedium(colors.error)),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    padding: EdgeInsets.fromLTRB(AppSpacing.md, 0, AppSpacing.md, MainShell.navBarInset(context)),
                    itemCount: _members.length,
                    itemBuilder: (context, i) {
                      final m = _members[i];
                      final roleLabel = switch (m.role) {
                        GroupRole.group_admin => l10n.roleAdmin,
                        GroupRole.co_admin => l10n.roleCoAdmin,
                        GroupRole.member => '',
                      };

                      return GestureDetector(
                        onTap: () => _showMemberActions(m),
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
                                radius: 20,
                                backgroundColor: accent.withValues(alpha: 0.15),
                                backgroundImage: m.avatarUrl != null && m.avatarUrl!.isNotEmpty
                                    ? CachedNetworkImageProvider(m.avatarUrl!)
                                    : null,
                                child: m.avatarUrl == null || m.avatarUrl!.isEmpty
                                    ? Text((m.username ?? '?')[0].toUpperCase(), style: AppTypography.labelLarge(accent))
                                    : null,
                              ),
                              const SizedBox(width: AppSpacing.sm + 4),
                              Expanded(child: Text(m.username ?? l10n.user, style: AppTypography.bodyMedium(text))),
                              if (roleLabel.isNotEmpty)
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm + 2, vertical: AppSpacing.xs),
                                  decoration: BoxDecoration(
                                    color: accent.withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(AppRadius.sm + 2),
                                  ),
                                  child: Text(roleLabel, style: AppTypography.labelSmall(accent)),
                                ),
                              if (m.status == 'invited')
                                Container(
                                  margin: const EdgeInsets.only(left: AppSpacing.xs + 2),
                                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm + 2, vertical: AppSpacing.xs),
                                  decoration: BoxDecoration(
                                    color: muted.withValues(alpha: 0.15),
                                    borderRadius: BorderRadius.circular(AppRadius.sm + 2),
                                  ),
                                  child: Text(l10n.invitedStatus, style: AppTypography.labelSmall(muted)),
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
