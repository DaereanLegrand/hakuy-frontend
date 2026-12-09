import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../../core/extensions/hakuy_theme_context.dart';
import '../../../core/extensions/error_mapper.dart';
import '../../../core/design_tokens/app_spacing.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/router/app_router.dart';
import '../../../core/utils/app_logger.dart';
import '../../../generated/l10n/app_localizations.dart';
import '../providers/auth_provider.dart';
import '../services/social_auth_service.dart';
import 'verify_email_screen.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _log = AppLogger('LoginScreen');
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

  Future<void> _submitEmail() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() { _loading = true; _error = null; });
    try {
      final auth = ref.read(authProvider.notifier);
      if (_isLogin) {
        await auth.signOut();
        await auth.signInWithEmail(_emailCtrl.text.trim(), _passCtrl.text);
        final route = await AuthNotifier.routeAfterAuth();
        if (route != null && mounted) context.go(route);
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
    } catch (e, st) {
      _log.error('Auth action failed', e, st);
      if (!mounted) return;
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

  // [AUTH-016] Social sign-in. A dismissed provider sheet is a no-op.
  Future<void> _runSocial(Future<void> Function() action, String label) async {
    setState(() { _loading = true; _error = null; });
    try {
      await action();
      if (!mounted) return;
      final route = await AuthNotifier.routeAfterAuth();
      if (route != null && mounted) context.go(route);
    } catch (e, st) {
      if (SocialAuthService.isCancellation(e)) return;
      _log.error(label, e, st);
      if (mounted) setState(() => _error = e.toAppError().message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Widget _socialIconButton({
    required String label,
    required VoidCallback? onPressed,
    required Widget child,
  }) {
    final colors = context.hakuyColors;
    return Semantics(
      button: true,
      enabled: !_loading,
      label: label,
      child: Tooltip(
        message: label,
        child: SizedBox(
          width: 44,
          height: 44,
          child: TextButton(
            onPressed: onPressed,
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              shape: const CircleBorder(),
              foregroundColor: colors.primary,
              backgroundColor: HakuyColors.transparent,
              overlayColor: colors.primary,
            ),
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 150),
              opacity: _loading ? 0.4 : 1,
              child: child,
            ),
          ),
        ),
      ),
    );
  }

  Widget _googleSignInButton(AppLocalizations l10n) {
    return _socialIconButton(
      label: l10n.authContinueWithGoogle,
      onPressed: _loading
          ? null
          : () => _runSocial(
                () => ref.read(authProvider.notifier).signInWithGoogle(),
                'Google sign-in failed',
              ),
      child: Container(
        width: 44,
        height: 44,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
        ),
        child: Image.asset(
          'assets/icons/google.png',
          width: 18,
          height: 18,
          filterQuality: FilterQuality.high,
        ),
      ),
    );
  }

  Widget _appleSignInButton(AppLocalizations l10n) {
    return _socialIconButton(
      label: l10n.authContinueWithApple,
      onPressed: _loading
          ? null
          : () => _runSocial(
                () => ref.read(authProvider.notifier).signInWithApple(),
                'Apple sign-in failed',
              ),
      child: Container(
        width: 44,
        height: 44,
        alignment: Alignment.center,
        clipBehavior: Clip.antiAlias,
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
        ),
        child: Transform.scale(
          scale: 56 / 44,
          child: SvgPicture.asset(
            'assets/icons/apple_logo_only.svg',
            width: 44,
            height: 44,
            excludeFromSemantics: true,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.hakuyColors;
    final l10n = AppLocalizations.of(context);
    final showGoogle = SocialAuthService.isGoogleConfigured;
    final showApple = SocialAuthService.isAppleConfigured;
    final showSocial = showGoogle || showApple;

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
                    if (_isLogin)
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () => context.push(Routes.forgotPassword),
                          child: Text(
                            l10n.forgotPassword,
                            style: AppTypography.labelSmall(colors.textMuted),
                          ),
                        ),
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
                        child: Text(_error!, style: AppTypography.bodySmall(HakuyColors.error)),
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

              if (showSocial) ...[
                const SizedBox(height: AppSpacing.lg),
                _OrDivider(label: l10n.authOrDivider),
                const SizedBox(height: AppSpacing.lg),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (showApple) _appleSignInButton(l10n),
                    if (showApple && showGoogle) const SizedBox(width: 16),
                    if (showGoogle) _googleSignInButton(l10n),
                  ],
                ),
              ],

              const SizedBox(height: AppSpacing.md + 4),
              Center(
                child: TextButton(
                  onPressed: () => setState(() => _isLogin = !_isLogin),
                  child: Text(
                    _isLogin ? l10n.toggleSignUp : l10n.toggleSignIn,
                    style: AppTypography.labelMedium(colors.accent),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// "or" rule between the primary CTA and the icon-only social controls.
class _OrDivider extends StatelessWidget {
  const _OrDivider({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = context.hakuyColors;
    return Row(
      children: [
        Expanded(child: Divider(color: colors.border, thickness: 1)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          child: Text(
            label,
            style: AppTypography.labelSmall(colors.textMuted),
          ),
        ),
        Expanded(child: Divider(color: colors.border, thickness: 1)),
      ],
    );
  }
}
