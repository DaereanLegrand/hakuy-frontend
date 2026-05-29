import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/router/app_router.dart';
import '../../../shared/services/supabase_config.dart';
import '../providers/auth_provider.dart';

class OtpVerificationScreen extends ConsumerStatefulWidget {
  final String email;
  final String password;

  const OtpVerificationScreen({
    super.key,
    required this.email,
    required this.password,
  });

  @override
  ConsumerState<OtpVerificationScreen> createState() =>
      _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends ConsumerState<OtpVerificationScreen>
    with SingleTickerProviderStateMixin {
  static const _cooldownDuration = 120;

  final _codeCtrl = TextEditingController();
  bool _loading = false;
  bool _resending = false;
  String? _error;
  late final AnimationController _cooldownController;

  @override
  void initState() {
    super.initState();
    _cooldownController = AnimationController(
      duration: const Duration(seconds: _cooldownDuration),
      vsync: this,
    );
    _cooldownController.addListener(() => setState(() {}));
    _startCooldown();
  }

  @override
  void dispose() {
    _codeCtrl.dispose();
    _cooldownController.dispose();
    super.dispose();
  }

  void _startCooldown() {
    _cooldownController.reset();
    _cooldownController.forward();
  }

  bool get _isOnCooldown => !_cooldownController.isCompleted;

  int get _cooldownRemaining =>
      ((1.0 - _cooldownController.value) * _cooldownDuration).round();

  String get _cooldownLabel {
    final m = _cooldownRemaining ~/ 60;
    final s = _cooldownRemaining % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  Future<void> _verify() async {
    final code = _codeCtrl.text.trim();
    if (code.length != 6) {
      setState(() => _error = 'Ingresa el codigo de 6 digitos');
      return;
    }

    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      await ref
          .read(authProvider.notifier)
          .verifyOtp(widget.email, code, widget.password);
      await _routeAfterAuth();
    } catch (e) {
      setState(() => _error = 'Codigo invalido o expirado');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _resend() async {
    setState(() {
      _resending = true;
      _error = null;
    });
    try {
      await ref.read(authProvider.notifier).resendOtp(widget.email);
      _startCooldown();
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _resending = false);
    }
  }

  Future<void> _routeAfterAuth() async {
    final user = SupabaseConfig.currentUser;
    if (user == null) return;
    try {
      final profile = await SupabaseConfig.client
          .from('profiles')
          .select('onboarding_complete')
          .eq('id', user.id)
          .single();
      final done = (profile['onboarding_complete'] as bool?) ?? false;
      if (mounted) {
        Navigator.of(context).pop();
        context.go(done ? Routes.map : Routes.onboarding);
      }
    } catch (_) {
      if (mounted) {
        Navigator.of(context).pop();
        context.go(Routes.onboarding);
      }
    }
  }

  Future<void> _back() async {
    await ref.read(authProvider.notifier).signOut();
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final bg = isDark ? JuegaColors.darkBackground : JuegaColors.lightBackground;
    final text = isDark ? JuegaColors.darkPrimary : JuegaColors.lightPrimary;
    final muted =
        isDark ? JuegaColors.darkTextMuted : JuegaColors.lightTextMuted;
    final accent =
        isDark ? JuegaColors.darkAccentBright : JuegaColors.lightAccent;

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 48),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.pin_outlined, size: 64, color: accent)
                    .animate()
                    .scale(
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
                  'Enviamos un codigo de 6 digitos a\n${widget.email}',
                  style: AppTypography.bodyMedium(muted),
                  textAlign: TextAlign.center,
                ).animate(delay: 400.ms).fadeIn(),

                const SizedBox(height: 40),

                SizedBox(
                  width: 200,
                  child: TextFormField(
                    controller: _codeCtrl,
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    maxLength: 6,
                    style: AppTypography.hudLarge(text).copyWith(
                      letterSpacing: 12,
                    ),
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                    ],
                    decoration: const InputDecoration(
                      counterText: '',
                      hintText: '------',
                    ),
                    onChanged: (_) {
                      if (_codeCtrl.text.length == 6) _verify();
                    },
                  ),
                ).animate(delay: 600.ms).fadeIn(),

                if (_error != null) ...[
                  const SizedBox(height: 12),
                  Text(
                    _error!,
                    style: AppTypography.bodySmall(JuegaColors.error),
                    textAlign: TextAlign.center,
                  ),
                ],

                const SizedBox(height: 32),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _loading ? null : _verify,
                    child: _loading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text('Verificar'),
                  ),
                ).animate(delay: 700.ms).fadeIn(),

                const SizedBox(height: 16),

                if (_isOnCooldown)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text(
                      'Limite de envio alcanzado.\nEspera $_cooldownLabel e intenta de nuevo.',
                      style: AppTypography.bodySmall(JuegaColors.warning),
                      textAlign: TextAlign.center,
                    ),
                  ),

                TextButton(
                  onPressed: (_resending || _isOnCooldown) ? null : _resend,
                  child: _resending
                      ? const SizedBox(
                          height: 16,
                          width: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(
                          'Reenviar codigo',
                          style: AppTypography.labelMedium(accent),
                        ),
                ),

                TextButton(
                  onPressed: _back,
                  child: Text(
                    'Volver al inicio de sesion',
                    style: AppTypography.labelMedium(muted),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
