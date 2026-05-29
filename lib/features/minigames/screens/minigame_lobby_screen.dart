import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';

class MinigameLobbyScreen extends ConsumerStatefulWidget {
  final String gameType; // 'basketball', 'penalty', 'cycling_slide'

  const MinigameLobbyScreen({super.key, required this.gameType});

  @override
  ConsumerState<MinigameLobbyScreen> createState() => _MinigameLobbyScreenState();
}

class _MinigameLobbyScreenState extends ConsumerState<MinigameLobbyScreen> {
  @override
  void initState() {
    super.initState();
    debugPrint('[JUEGA][SCREEN]: MinigameLobbyScreen loaded');
  }

  @override
  void dispose() {
    debugPrint('[JUEGA][SCREEN]: MinigameLobbyScreen destroyed');
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg     = isDark ? JuegaColors.darkBackground  : JuegaColors.lightBackground;
    final text   = isDark ? JuegaColors.darkPrimary     : JuegaColors.lightPrimary;
    final muted  = isDark ? JuegaColors.darkTextMuted   : JuegaColors.lightTextMuted;
    final accent = isDark ? JuegaColors.darkAccentBright : JuegaColors.lightAccent;
    final surface= isDark ? JuegaColors.darkSurface     : JuegaColors.lightSurface;
    final border = isDark ? JuegaColors.darkBorder      : JuegaColors.lightBorder;

    String title;
    String emoji;
    String desc;
    switch (widget.gameType) {
      case 'penalty':
        title = 'Penales con dedo';
        emoji = '⚽';
        desc = 'Desliza para patear. ¡Burla al portero!';
        break;
      case 'cycling_slide':
        title = 'Cycling Slide';
        emoji = '🚴';
        desc = 'Esquiva los obstáculos a máxima velocidad.';
        break;
      default:
        title = 'Basketball con dedo';
        emoji = '🏀';
        desc = 'Anota la mayor cantidad de tiros en 30 segundos.';
    }

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(Icons.close, color: text),
                    onPressed: () => context.pop(),
                  ),
                ],
              ),
            ),
            
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(emoji, style: const TextStyle(fontSize: 80))
                        .animate().scale(begin: const Offset(0.5, 0.5), duration: 500.ms, curve: Curves.easeOutBack),
                    const SizedBox(height: 24),
                    Text(title, style: AppTypography.displayMedium(text), textAlign: TextAlign.center)
                        .animate().fadeIn(delay: 200.ms).slideY(begin: 0.2),
                    const SizedBox(height: 12),
                    Text(desc, style: AppTypography.bodyLarge(muted), textAlign: TextAlign.center)
                        .animate().fadeIn(delay: 300.ms),
                    const SizedBox(height: 48),

                    // Lobby match setup
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: surface,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: border),
                      ),
                      child: Column(
                        children: [
                          Text('Apuesta (Opcional)', style: AppTypography.labelLarge(text)),
                          const SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _BetChip(label: '0', isDark: isDark, accent: accent, selected: true),
                              const SizedBox(width: 12),
                              _BetChip(label: '10', isDark: isDark, accent: accent, selected: false),
                              const SizedBox(width: 12),
                              _BetChip(label: '50', isDark: isDark, accent: accent, selected: false),
                            ],
                          ),
                        ],
                      ),
                    ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.1),
                    
                    const SizedBox(height: 48),
                    
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: accent,
                          padding: const EdgeInsets.symmetric(vertical: 20),
                        ),
                        onPressed: () {
                          // TODO: load actual minigame canvas
                        },
                        child: Text(
                          'Jugar ahora',
                          style: AppTypography.labelLarge(isDark ? JuegaColors.darkPrimary : JuegaColors.lightBackground),
                        ),
                      ),
                    ).animate().fadeIn(delay: 500.ms),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BetChip extends StatelessWidget {
  final String label;
  final bool isDark;
  final Color accent;
  final bool selected;

  const _BetChip({required this.label, required this.isDark, required this.accent, required this.selected});

  @override
  Widget build(BuildContext context) {
    final surface = isDark ? JuegaColors.darkSurface   : JuegaColors.lightSurface;
    final border  = isDark ? JuegaColors.darkBorder    : JuegaColors.lightBorder;
    final muted   = isDark ? JuegaColors.darkTextMuted : JuegaColors.lightTextMuted;
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: selected ? accent.withValues(alpha: 0.2) : surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: selected ? accent : border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label, style: AppTypography.labelLarge(selected ? accent : muted)),
          if (label != '0') ...[
            const SizedBox(width: 4),
            const Text('💎', style: TextStyle(fontSize: 14)),
          ],
        ],
      ),
    );
  }
}
