import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg     = isDark ? JuegaColors.darkBackground  : JuegaColors.lightBackground;
    final accent = isDark ? JuegaColors.darkAccentBright : JuegaColors.lightAccent;
    final muted  = isDark ? JuegaColors.darkTextMuted   : JuegaColors.lightTextMuted;
    final text   = isDark ? JuegaColors.darkPrimary     : JuegaColors.lightPrimary;

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: bg,
        surfaceTintColor: JuegaColors.transparent,
        title: Text('Usuarios bloqueados', style: AppTypography.headlineMedium(text)),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: accent),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: _profiles.isEmpty
          ? Center(child: Text('No hay usuarios bloqueados', style: AppTypography.bodyMedium(muted)))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _profiles.length,
              itemBuilder: (context, i) {
                final p = _profiles[i];
                final uid = p['id'] as String;
                return Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: (isDark ? JuegaColors.darkSurface : JuegaColors.lightSurface).withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(16),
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
                      const SizedBox(width: 12),
                      Expanded(child: Text(p['display_name'] as String? ?? 'Usuario', style: AppTypography.bodyMedium(text))),
                      GestureDetector(
                        onTap: () async {
                          await ref.read(friendsGroupsProvider.notifier).unblockUser(uid);
                          _load();
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: accent.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text('Desbloquear', style: AppTypography.labelMedium(accent)),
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
