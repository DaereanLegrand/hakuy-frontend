import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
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

class ResetPasswordScreen extends ConsumerStatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  ConsumerState<ResetPasswordScreen> createState() =>
      _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends ConsumerState<ResetPasswordScreen> {
  final _log = AppLogger('ResetPasswordScreen');
  final _formKey = GlobalKey<FormState>();
  final _passCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();
  bool _loading = false;
  String? _error;
  bool _success = false;

  @override
  void dispose() {
    _passCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  Future<void> _updatePassword() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() { _loading = true; _error = null; });
    try {
      await ref.read(authProvider.notifier).updatePassword(_passCtrl.text);
      if (mounted) {
        setState(() => _success = true);
      }
    } catch (e, st) {
      _log.error('updatePassword failed', e, st);
      if (mounted) {
        setState(() => _error = e.toAppError().message);
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.hakuyColors;
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: colors.primary),
          onPressed: () => context.pop(),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.resetPasswordTitle,
                style: AppTypography.displayLarge(colors.accent),
              ).animate().fadeIn(duration: 500.ms).slideY(begin: -0.2),

              const SizedBox(height: 40),

              if (!_success)
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _passCtrl,
                        obscureText: true,
                        style: AppTypography.bodyMedium(colors.primary),
                        decoration: InputDecoration(
                          labelText: l10n.newPasswordLabel,
                        ),
                        validator: (v) =>
                            v == null || v.length < 6
                                ? l10n.passwordMinLength
                                : null,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      TextFormField(
                        controller: _confirmCtrl,
                        obscureText: true,
                        style: AppTypography.bodyMedium(colors.primary),
                        decoration: InputDecoration(
                          labelText: l10n.confirmNewPasswordLabel,
                        ),
                        validator: (v) =>
                            v == _passCtrl.text
                                ? null
                                : l10n.passwordsDoNotMatch,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      if (_error != null)
                        Padding(
                          padding: const EdgeInsets.only(top: AppSpacing.sm),
                          child: Text(
                            _error!,
                            style: AppTypography.bodySmall(HakuyColors.error),
                          ),
                        ),
                      const SizedBox(height: AppSpacing.lg),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _loading ? null : _updatePassword,
                          child: _loading
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : Text(l10n.updatePassword),
                        ),
                      ),
                    ],
                  ),
                ).animate(delay: 200.ms).fadeIn(duration: 400.ms).slideY(begin: 0.1)
              else
                Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 32),
                    child: Column(
                      children: [
                        Icon(
                          Icons.check_circle_outline,
                          size: 64,
                          color: colors.accent,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          l10n.passwordResetSuccess,
                          style: AppTypography.bodyLarge(colors.primary),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () => context.go(Routes.map),
                            child: Text(l10n.continueAction),
                          ),
                        ),
                      ],
                    ),
                  ),
                ).animate().fadeIn().scale(
                  begin: const Offset(0.8, 0.8),
                  duration: 600.ms,
                  curve: Curves.easeOutBack,
                ),

              if (!_success) ...[
                const SizedBox(height: AppSpacing.md + 4),
                Center(
                  child: TextButton(
                    onPressed: () => context.pop(),
                    child: Text(
                      l10n.backToLogin,
                      style: AppTypography.labelMedium(colors.textMuted),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
