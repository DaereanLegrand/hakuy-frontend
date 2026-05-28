import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/router/app_router.dart';
import '../providers/auth_provider.dart';

class VerifyEmailScreen extends ConsumerStatefulWidget {
  const VerifyEmailScreen({super.key});

  @override
  ConsumerState<VerifyEmailScreen> createState() => _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends ConsumerState<VerifyEmailScreen> {
  Timer? _pollTimer;
  bool _resending = false;

  @override
  void initState() {
    super.initState();
    _startPolling();
  }

  @override
  void dispose() {
    _pollTimer?.cancel();
    super.dispose();
  }

  void _startPolling() {
    _pollTimer?.cancel();
    _pollTimer = Timer.periodic(const Duration(seconds: 5), (_) => _checkConfirmation());
  }

  Future<void> _checkConfirmation() async {
    if (!mounted) return;
    final confirmed = await ref.read(authProvider.notifier).checkEmailConfirmed();
    if (confirmed && mounted) {
      _pollTimer?.cancel();
      context.go(Routes.onboarding);
    }
  }

  Future<void> _resend() async {
    setState(() => _resending = true);
    try {
      await ref.read(authProvider.notifier).resendVerificationEmail();
    } catch (_) {}
    if (mounted) setState(() => _resending = false);
  }

  Future<void> _signOut() async {
    _pollTimer?.cancel();
    await ref.read(authProvider.notifier).signOut();
    if (mounted) context.go(Routes.login);
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final email = authState.user?.email ?? 'tu correo';
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final bg = isDark ? JuegaColors.darkBackground : JuegaColors.lightBackground;
    final text = isDark ? JuegaColors.darkPrimary : JuegaColors.lightPrimary;
    final muted = isDark ? JuegaColors.darkTextMuted : JuegaColors.lightTextMuted;
    final accent = isDark ? JuegaColors.darkAccentBright : JuegaColors.lightAccent;

    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: bg,
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 48),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.mark_email_unread_outlined,
                    size: 72,
                    color: accent,
                  ).animate().scale(
                        begin: const Offset(0.6, 0.6),
                        duration: 600.ms,
                        curve: Curves.easeOutBack,
                      ),

                  const SizedBox(height: 32),

                  Text(
                    'Verifica tu correo',
                    style: AppTypography.headlineMedium(text),
                    textAlign: TextAlign.center,
                  ).animate(delay: 200.ms).fadeIn(),

                  const SizedBox(height: 16),

                  Text(
                    'Enviamos un enlace de confirmacion a\n$email\n\nAbre el enlace para activar tu cuenta.',
                    style: AppTypography.bodyMedium(muted),
                    textAlign: TextAlign.center,
                  ).animate(delay: 400.ms).fadeIn(),

                  const SizedBox(height: 48),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _resending ? null : _resend,
                      child: _resending
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Text('Reenviar enlace'),
                    ),
                  ).animate(delay: 600.ms).fadeIn(),

                  const SizedBox(height: 20),

                  TextButton(
                    onPressed: _signOut,
                    child: Text(
                      'Volver al inicio de sesion',
                      style: AppTypography.labelMedium(accent),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
