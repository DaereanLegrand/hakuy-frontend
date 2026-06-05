import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../models/social_models.dart';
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
    _debounce = Timer(const Duration(milliseconds: 300), () async {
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
        title: Text('Buscar amigos', style: AppTypography.headlineMedium(text)),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: accent),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: TextField(
              controller: _searchCtrl,
              onChanged: _onSearchChanged,
              autofocus: true,
              style: AppTypography.bodyMedium(text),
              decoration: InputDecoration(
                hintText: 'Ingresa el nombre de usuario...',
                hintStyle: AppTypography.bodyMedium(muted),
                filled: true,
                fillColor: (isDark ? JuegaColors.darkSurface : JuegaColors.lightSurface).withValues(alpha: 0.5),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
                prefixIcon: Icon(Icons.search, color: muted),
                contentPadding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ),
          if (_loading)
            const Expanded(child: Center(child: CircularProgressIndicator()))
          else if (_results.isEmpty && _searchCtrl.text.trim().isNotEmpty)
            Expanded(
              child: Center(
                child: Text('Ningún usuario encontrado', style: AppTypography.bodyMedium(muted)),
              ),
            )
          else
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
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
                    onAction: () {
                      final idx = _results.indexWhere((r) => r.id == user.id);
                      if (idx != -1) {
                        setState(() {
                          _results[idx] = _results[idx].copyWith(friendshipStatus: FriendshipStatus.pending);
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
  final VoidCallback onAction;

  const _SearchResultTile({
    required this.user,
    required this.service,
    required this.onTap,
    required this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final text   = isDark ? JuegaColors.darkPrimary  : JuegaColors.lightPrimary;
    final muted  = isDark ? JuegaColors.darkTextMuted : JuegaColors.lightTextMuted;
    final accent = isDark ? JuegaColors.darkAccentBright : JuegaColors.lightAccent;

    return GestureDetector(
      onTap: onTap,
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
              radius: 22,
              backgroundColor: accent.withValues(alpha: 0.15),
              backgroundImage: user.avatarUrl != null && user.avatarUrl!.isNotEmpty
                  ? CachedNetworkImageProvider(user.avatarUrl!)
                  : null,
              child: user.avatarUrl == null || user.avatarUrl!.isEmpty
                  ? Text(user.username.isNotEmpty ? user.username[0].toUpperCase() : '?',
                        style: AppTypography.labelLarge(accent))
                  : null,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(user.username, style: AppTypography.bodyMedium(text)),
            ),
            _buildActionButton(context),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = isDark ? JuegaColors.darkAccentBright : JuegaColors.lightAccent;

    final status = user.friendshipStatus;
    if (status == null) {
      return _SmallButton(
        label: 'Agregar',
        color: accent,
        onTap: () async {
          await service.sendFriendRequest(user.id);
          onAction();
        },
      );
    }
    switch (status) {
      case FriendshipStatus.pending:
        return _SmallButton(label: 'Pendiente', color: accent.withValues(alpha: 0.5), onTap: null);
      case FriendshipStatus.accepted:
        return _SmallButton(label: 'Amigos', color: accent.withValues(alpha: 0.5), onTap: null);
      case FriendshipStatus.blocked:
        return _SmallButton(label: 'Bloqueados', color: JuegaColors.error, onTap: null);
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
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(label, style: AppTypography.labelMedium(color)),
      ),
    );
  }
}
