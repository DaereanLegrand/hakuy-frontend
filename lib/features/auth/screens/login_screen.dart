import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/router/app_router.dart';
import '../../../shared/services/supabase_config.dart';
import '../providers/auth_provider.dart';
import 'verify_email_screen.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey   = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passCtrl  = TextEditingController();
  final _passConfirmationCtrl = TextEditingController();
  bool _isLogin    = true;
  bool _loading    = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    debugPrint('[JUEGA][SCREEN]: LoginScreen loaded');
  }

  @override
  void dispose() {
    debugPrint('[JUEGA][SCREEN]: LoginScreen destroyed');
    _emailCtrl.dispose();
    _passCtrl.dispose();
    _passConfirmationCtrl.dispose();
    super.dispose();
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
      if (mounted) context.go(done ? Routes.map : Routes.onboarding);
    } catch (_) {
      if (mounted) context.go(Routes.onboarding);
    }
  }

  Future<void> _submitEmail() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() { _loading = true; _error = null; });
    try {
      final auth = ref.read(authProvider.notifier);
      if (_isLogin) {
        try {
          await auth.signInWithEmail(_emailCtrl.text.trim(), _passCtrl.text);
          await _routeAfterAuth();
        } catch (e) {
          if (AuthNotifier.isEmailNotConfirmed(e)) {
            await _showUnverifiedDialog();
          } else {
            rethrow;
          }
        }
      } else {
        await auth.sendOtp(_emailCtrl.text.trim());
        if (mounted) {
          await Navigator.of(context).push<dynamic>(
            MaterialPageRoute(
              builder: (_) => OtpVerificationScreen(
                email: _emailCtrl.text.trim(),
                password: _passCtrl.text,
              ),
            ),
          );
        }
      }
    } catch (e) {
      debugPrint('[JUEGA][ERROR]: ${e.toString()}');
      if (AuthNotifier.isRateLimitError(e)) {
        setState(() => _error =
            'Intentaste registrate recientemente, inténtalo en un par de minutos.');
      } else if (AuthNotifier.isInvalidCredentialsError(e)) {
        setState(() => _error =
            'Las credenciales ingresadas no son válidas.');
      } else {
        setState(() => _error = e.toString());
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _showUnverifiedDialog() async {
    final shouldVerify = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Email no verificado'),
        content: const Text(
          'Tu correo aún no ha sido verificado. '
          '¿Deseas recibir un código de verificación?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('No'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Sí, verificar'),
          ),
        ],
      ),
    );

    if (shouldVerify == true && mounted) {
      final auth = ref.read(authProvider.notifier);
      setState(() => _error = null);
      try {
        await auth.sendOtp(_emailCtrl.text.trim());
        if (mounted) {
          await Navigator.of(context).push<dynamic>(
            MaterialPageRoute(
              builder: (_) => OtpVerificationScreen(
                email: _emailCtrl.text.trim(),
                password: _passCtrl.text,
              ),
            ),
          );
        }
      } catch (e) {
        if (mounted) setState(() => _error = e.toString());
      }
    }
  }

  Future<void> _signInGoogle() async {
    setState(() { _loading = true; _error = null; });
    try {
      await ref.read(authProvider.notifier).signInWithGoogle();
      await _routeAfterAuth();
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _signInApple() async {
    setState(() { _loading = true; _error = null; });
    try {
      await ref.read(authProvider.notifier).signInWithApple();
      await _routeAfterAuth();
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme  = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final bg     = isDark ? JuegaColors.darkBackground : JuegaColors.lightBackground;
    final text   = isDark ? JuegaColors.darkPrimary    : JuegaColors.lightPrimary;
    final muted  = isDark ? JuegaColors.darkTextMuted  : JuegaColors.lightTextMuted;
    final accent = isDark ? JuegaColors.darkAccentBright : JuegaColors.lightAccent;

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 48),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Header ────────────────────────────────────
              Text('Juega!', style: AppTypography.displayLarge(accent))
                  .animate().fadeIn(duration: 500.ms).slideY(begin: -0.2),
              const SizedBox(height: 6),
              Text(
                _isLogin ? 'Bienvenido de vuelta.' : 'Crea tu cuenta.',
                style: AppTypography.bodyLarge(muted),
              ).animate(delay: 100.ms).fadeIn(),

              const SizedBox(height: 48),

              // ── Form ──────────────────────────────────────
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: _emailCtrl,
                      keyboardType: TextInputType.emailAddress,
                      style: AppTypography.bodyMedium(text),
                      decoration: const InputDecoration(labelText: 'Correo electrónico'),
                      validator: (v) =>
                          v == null || !v.contains('@') ? 'Correo inválido' : null,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _passCtrl,
                      obscureText: true,
                      style: AppTypography.bodyMedium(text),
                      decoration: const InputDecoration(labelText: 'Contraseña'),
                      validator: (v) =>
                          v == null || v.length < 6 ? 'Mínimo 6 caracteres' : null,
                    ),
                    if (!_isLogin) ...[
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _passConfirmationCtrl,
                        obscureText: true,
                        style: AppTypography.bodyMedium(text),
                        decoration: const InputDecoration(labelText: 'Repite la contraseña'),
                        validator: (v) =>
                            v == _passCtrl.text ? null : 'Las contraseñas no coinciden',
                      ),
                    ],
                    const SizedBox(height: 8),
                    if (_error != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Text(_error!, style: AppTypography.bodySmall(JuegaColors.error)),
                      ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _loading ? null : _submitEmail,
                        child: _loading
                            ? const SizedBox(height: 20, width: 20,
                                child: CircularProgressIndicator(strokeWidth: 2))
                            : Text(_isLogin ? 'Iniciar sesión' : 'Registrarse'),
                      ),
                    ),
                  ],
                ),
              ).animate(delay: 200.ms).fadeIn(duration: 400.ms).slideY(begin: 0.1),

              const SizedBox(height: 20),

              // ── Toggle ────────────────────────────────────
              Center(
                child: TextButton(
                  onPressed: () => setState(() => _isLogin = !_isLogin),
                  child: Text(
                    _isLogin
                        ? '¿Sin cuenta? Regístrate'
                        : '¿Ya tienes cuenta? Inicia sesión',
                    style: AppTypography.labelMedium(accent),
                  ),
                ),
              ),

              const SizedBox(height: 32),

              // ── Divider ───────────────────────────────────
              Row(children: [
                Expanded(child: Divider(color: isDark ? JuegaColors.darkBorder : JuegaColors.lightBorder)),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text('o', style: AppTypography.bodySmall(muted)),
                ),
                Expanded(child: Divider(color: isDark ? JuegaColors.darkBorder : JuegaColors.lightBorder)),
              ]).animate(delay: 350.ms).fadeIn(),

              const SizedBox(height: 24),

              // ── Social Auth ───────────────────────────────
              Column(
                children: [
                  _SocialButton(
                    label: 'Continuar con Google',
                    icon: Icons.g_mobiledata,
                    onTap: _signInGoogle,
                    isDark: isDark,
                  ),
                  const SizedBox(height: 12),
                  _SocialButton(
                    label: 'Continuar con Apple',
                    icon: Icons.apple,
                    onTap: _signInApple,
                    isDark: isDark,
                  ),
                ],
              ).animate(delay: 400.ms).fadeIn(duration: 400.ms),
            ],
          ),
        ),
      ),
    );
  }
}

class _SocialButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;
  final bool isDark;

  const _SocialButton({
    required this.label,
    required this.icon,
    required this.onTap,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final bg       = isDark ? JuegaColors.darkSurface    : JuegaColors.lightSurface;
    final border   = isDark ? JuegaColors.darkBorder     : JuegaColors.lightBorder;
    final text     = isDark ? JuegaColors.darkPrimary    : JuegaColors.lightPrimary;

    return OutlinedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 20, color: text),
      label: Text(label),
      style: OutlinedButton.styleFrom(
        backgroundColor: bg,
        foregroundColor: text,
        side: BorderSide(color: border),
        minimumSize: const Size(double.infinity, 52),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle: AppTypography.labelMedium(text),
      ),
    );
  }
}
