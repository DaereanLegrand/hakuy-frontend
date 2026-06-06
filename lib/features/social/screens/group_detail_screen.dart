import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/widgets/main_shell.dart';
import '../models/social_models.dart';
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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = isDark ? JuegaColors.darkAccentBright : JuegaColors.lightAccent;

    if (member.userId == _service.uid) return;

    final actions = <String>[];
    final myMember = _members.where((m) => m.userId == _service.uid).firstOrNull;
    final isGroupAdmin = myMember?.role == GroupRole.group_admin;
    final isCoAdmin = myMember?.role == GroupRole.co_admin;
    final isAdmin = isGroupAdmin || isCoAdmin;

    if (isAdmin) {
      // co-admin cannot kick admin or co-admin
      if (isGroupAdmin || (member.role != GroupRole.group_admin && member.role != GroupRole.co_admin)) {
        actions.add('Botar');
      }
      if (member.role != GroupRole.group_admin) {
        actions.add(member.role == GroupRole.co_admin ? 'Convertir a miembro' : 'Promover a co-admin');
      }
      if (member.role == GroupRole.co_admin) {
        actions.add('Transferir admin');
      }
    }

    if (actions.isEmpty) return;

    final inset = MainShell.navBarInset(context);
    final result = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: JuegaColors.transparent,
      builder: (ctx) => Container(
        decoration: BoxDecoration(
          color: isDark ? JuegaColors.darkSurface : JuegaColors.lightSurface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        padding: EdgeInsets.fromLTRB(20, 20, 20, 20 + inset),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: actions.map((a) => ListTile(
            leading: Icon(a.contains('Kick') ? Icons.remove_circle : Icons.swap_horiz, color: accent),
            title: Text(a, style: AppTypography.bodyMedium(isDark ? JuegaColors.darkPrimary : JuegaColors.lightPrimary)),
            onTap: () => Navigator.pop(ctx, a),
          )).toList(),
        ),
      ),
    );

    if (result != null) {
      if (result == 'Botar') {
        await _service.kickMember(widget.groupId, member.userId);
      } else if (result == 'Promover a co-admin') {
        await _service.setMemberRole(widget.groupId, member.userId, 'co_admin');
      } else if (result == 'Convertir a miembro') {
        await _service.setMemberRole(widget.groupId, member.userId, 'member');
      } else if (result == 'Transferir admin') {
        await _service.transferAdmin(widget.groupId, member.userId);
      }
      _load();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg     = isDark ? JuegaColors.darkBackground  : JuegaColors.lightBackground;
    final accent = isDark ? JuegaColors.darkAccentBright : JuegaColors.lightAccent;
    final muted  = isDark ? JuegaColors.darkTextMuted   : JuegaColors.lightTextMuted;
    final text   = isDark ? JuegaColors.darkPrimary     : JuegaColors.lightPrimary;
    final myMember = _members.where((m) => m.userId == _service.uid).firstOrNull;
    final isAdmin = myMember != null &&
        (myMember.role == GroupRole.group_admin || myMember.role == GroupRole.co_admin);

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: bg,
        surfaceTintColor: JuegaColors.transparent,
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
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                    child: Text(_group!.description!, style: AppTypography.bodyMedium(muted)),
                  ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      Text('${_members.length} miembros', style: AppTypography.headlineSmall(text)),
                      const Spacer(),
                      TextButton.icon(
                        onPressed: () async {
                          final confirm = await showDialog<bool>(
                            context: context,
                            builder: (c) => AlertDialog(
                              title: Text('¿Dejar grupo?', style: AppTypography.headlineMedium(text)),
                              content: Text('¿Estás seguro quieres dejar el grupo: ${widget.groupName}?'),
                              actions: [
                                TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Cancel')),
                                TextButton(onPressed: () => Navigator.pop(c, true), child: Text('Dejar grupo', style: AppTypography.labelMedium(JuegaColors.error))),
                              ],
                            ),
                          );
                          if (confirm == true) {
                            ref.read(friendsGroupsProvider.notifier).leaveGroup(widget.groupId);
                            if (mounted) Navigator.pop(context);
                          }
                        },
                        icon: Icon(Icons.exit_to_app, color: JuegaColors.error),
                        label: Text('Dejar', style: AppTypography.labelMedium(JuegaColors.error)),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: ListView.builder(
                    padding: EdgeInsets.fromLTRB(16, 0, 16, MainShell.navBarInset(context)),
                    itemCount: _members.length,
                    itemBuilder: (context, i) {
                      final m = _members[i];
                      final roleLabel = switch (m.role) {
                        GroupRole.group_admin => 'Admin',
                        GroupRole.co_admin => 'Co-Admin',
                        GroupRole.member => '',
                      };

                      return GestureDetector(
                        onTap: () => _showMemberActions(m),
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          decoration: BoxDecoration(
                            color: (isDark ? JuegaColors.darkSurface : JuegaColors.lightSurface).withValues(alpha: 0.3),
                            borderRadius: BorderRadius.circular(16),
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
                              const SizedBox(width: 12),
                              Expanded(child: Text(m.username ?? 'Usuario', style: AppTypography.bodyMedium(text))),
                              if (roleLabel.isNotEmpty)
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: accent.withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text(roleLabel, style: AppTypography.labelSmall(accent)),
                                ),
                              if (m.status == 'invited')
                                Container(
                                  margin: const EdgeInsets.only(left: 6),
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: muted.withValues(alpha: 0.15),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text('Invitado', style: AppTypography.labelSmall(muted)),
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
