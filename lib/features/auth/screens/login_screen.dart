import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/extensions/juega_theme_context.dart';
import '../../../core/extensions/error_mapper.dart';
import '../../../core/design_tokens/app_spacing.dart';
import '../../../core/design_tokens/app_radius.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/router/app_router.dart';
import '../../../generated/l10n/app_localizations.dart';
import '../../../shared/services/supabase_config.dart';
import '../providers/auth_provider.dart';
import 'verify_email_screen.dart';
import '../../../core/constants/supabase_schema.dart';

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
  void dispose() {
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
          .from(SupabaseSchema.profiles)
          .select(SupabaseSchema.colOnboardingComplete)
          .eq(SupabaseSchema.colId, user.id)
          .single();
      final done = (profile[SupabaseSchema.colOnboardingComplete] as bool?) ?? false;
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
        await auth.signInWithEmail(_emailCtrl.text.trim(), _passCtrl.text);
        await _routeAfterAuth();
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
      debugPrint('[JUEGA][AUTH] login error — type: ${e.runtimeType}, toString: $e');
      final l10n = AppLocalizations.of(context);
      if (AuthNotifier.isRateLimitError(e)) {
        setState(() => _error = l10n.rateLimitError);
      } else if (AuthNotifier.isInvalidCredentialsError(e)) {
        setState(() => _error = l10n.invalidCredentials);
      } else {
        setState(() => _error = e.toAppError().message);
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _signInGoogle() async {
    setState(() { _loading = true; _error = null; });
    try {
      await ref.read(authProvider.notifier).signInWithGoogle();
      await _routeAfterAuth();
    } catch (e) {
      setState(() => _error = e.toAppError().message);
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
      setState(() => _error = e.toAppError().message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.juegaColors;
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 48),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.appName, style: AppTypography.displayLarge(colors.accent))
                  .animate().fadeIn(duration: 500.ms).slideY(begin: -0.2),
              const SizedBox(height: 6),
              Text(
                _isLogin ? l10n.welcomeBack : l10n.createAccount,
                style: AppTypography.bodyLarge(colors.textMuted),
              ).animate(delay: 100.ms).fadeIn(),

              const SizedBox(height: 48),

              Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: _emailCtrl,
                      keyboardType: TextInputType.emailAddress,
                      style: AppTypography.bodyMedium(colors.primary),
                      decoration: InputDecoration(labelText: l10n.emailLabel),
                      validator: (v) =>
                          v == null || !v.contains('@') ? l10n.emailInvalid : null,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    TextFormField(
                      controller: _passCtrl,
                      obscureText: true,
                      style: AppTypography.bodyMedium(colors.primary),
                      decoration: InputDecoration(labelText: l10n.passwordLabel),
                      validator: (v) =>
                          v == null || v.length < 6 ? l10n.passwordMinLength : null,
                    ),
                    if (!_isLogin) ...[
                      const SizedBox(height: AppSpacing.md),
                      TextFormField(
                        controller: _passConfirmationCtrl,
                        obscureText: true,
                        style: AppTypography.bodyMedium(colors.primary),
                        decoration: InputDecoration(labelText: l10n.confirmPasswordLabel),
                        validator: (v) =>
                            v == _passCtrl.text ? null : l10n.passwordsDoNotMatch,
                      ),
                    ],
                    const SizedBox(height: AppSpacing.sm),
                    if (_error != null)
                      Padding(
                        padding: const EdgeInsets.only(top: AppSpacing.sm),
                        child: Text(_error!, style: AppTypography.bodySmall(JuegaColors.error)),
                      ),
                    const SizedBox(height: AppSpacing.lg),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _loading ? null : _submitEmail,
                        child: _loading
                            ? const SizedBox(height: 20, width: 20,
                                child: CircularProgressIndicator(strokeWidth: 2))
                            : Text(_isLogin ? l10n.signIn : l10n.signUp),
                      ),
                    ),
                  ],
                ),
              ).animate(delay: 200.ms).fadeIn(duration: 400.ms).slideY(begin: 0.1),

              const SizedBox(height: AppSpacing.md + 4),

              Center(
                child: TextButton(
                  onPressed: () => setState(() => _isLogin = !_isLogin),
                  child: Text(
                    _isLogin
                        ? l10n.toggleSignUp
                        : l10n.toggleSignIn,
                    style: AppTypography.labelMedium(colors.accent),
                  ),
                ),
              ),

              const SizedBox(height: 32),

              Row(children: [
                Expanded(child: Divider(color: colors.border)),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                  child: Text(l10n.orDivider, style: AppTypography.bodySmall(colors.textMuted)),
                ),
                Expanded(child: Divider(color: colors.border)),
              ]).animate(delay: 350.ms).fadeIn(),

              const SizedBox(height: AppSpacing.lg),

              Column(
                children: [
                  _SocialButton(
                    label: l10n.continueWithGoogle,
                    icon: Icons.g_mobiledata,
                    onTap: _signInGoogle,
                  ),
                  const SizedBox(height: AppSpacing.sm + 4),
                  _SocialButton(
                    label: l10n.continueWithApple,
                    icon: Icons.apple,
                    onTap: _signInApple,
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

  const _SocialButton({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.juegaColors;

    return OutlinedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 20, color: colors.primary),
      label: Text(label),
      style: OutlinedButton.styleFrom(
        backgroundColor: colors.surface,
        foregroundColor: colors.primary,
        side: BorderSide(color: colors.border),
        minimumSize: const Size(double.infinity, 52),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.md)),
        textStyle: AppTypography.labelMedium(colors.primary),
      ),
    );
  }
}
