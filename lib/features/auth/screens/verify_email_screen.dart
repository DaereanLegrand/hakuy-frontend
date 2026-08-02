import 'dart:async';
import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/extensions/juega_theme_context.dart';
import '../../../core/extensions/error_mapper.dart';
import '../../../core/design_tokens/app_spacing.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/config/app_config.dart';
import '../../../core/utils/app_logger.dart';
import '../../../generated/l10n/app_localizations.dart';
import '../providers/auth_provider.dart';
import '../../../core/constants/shared_prefs_keys.dart';

class OtpVerificationScreen extends ConsumerStatefulWidget {
  final String email;
  final String password;

  const OtpVerificationScreen({
    super.key,
    required this.email,
    required this.password,
  });

  /// [S-CQ-005] Pure guard for OTP auto-submit: only true when the field
  /// crosses the boundary INTO 6 characters (prevLength < 6 → newLength == 6)
  /// and no verify is in flight and the user is not rate-limit blocked.
  static bool shouldAutoVerify({
    required int prevLength,
    required int newLength,
    required bool loading,
    required bool blocked,
  }) =>
      newLength == 6 && prevLength < 6 && !loading && !blocked;

  @override
  ConsumerState<OtpVerificationScreen> createState() =>
      _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends ConsumerState<OtpVerificationScreen>
    with SingleTickerProviderStateMixin {
  final _log = AppLogger('OtpVerificationScreen');
  static const _cooldownDuration = AppConfig.otpResendCooldownSec;

  final _codeCtrl = TextEditingController();
  bool _loading = false;
  bool _resending = false;
  String? _error;
  late final AnimationController _cooldownController;

  // [S-CQ-005] Length of the OTP field on the previous onChanged callback,
  // used to detect the transition INTO 6 chars (typing/paste) so auto-verify
  // never fires on backspace or re-entry at 6 chars.
  int _lastLength = 0;

  static const int _maxAttempts = AppConfig.otpRateLimitMaxAttempts;
  static const int _cooldownSeconds = AppConfig.otpRateLimitCooldownSec;
  static const String _prefAttemptsPrefix = SharedPrefsKeys.otpAttemptsPrefix;
  static const String _prefBlockedPrefix = SharedPrefsKeys.otpBlockedPrefix;

  int _attempts = 0;
  int? _blockedUntilEpochMs;
  int _cooldownRemainingSec = 0;
  Timer? _cooldownTimer;
  bool _hasPressedResend = false;

  String get _hashedEmail => sha256.convert(utf8.encode(widget.email)).toString();

  String get _prefAttemptsKey =>
      '${_prefAttemptsPrefix}$_hashedEmail';
  String get _prefBlockedKey =>
      '${_prefBlockedPrefix}$_hashedEmail';

  bool get _isBlocked =>
      _blockedUntilEpochMs != null &&
      DateTime.now().millisecondsSinceEpoch < _blockedUntilEpochMs!;

  int get _remainingAttempts => _maxAttempts - _attempts;

  @override
  void initState() {
    super.initState();
    _log.info('loaded');
    _cooldownController = AnimationController(
      duration: const Duration(seconds: _cooldownDuration),
      vsync: this,
    );
    _cooldownController.addListener(() => setState(() {}));
    _loadRateLimit();
    _startCooldown();
  }

  @override
  void dispose() {
    _log.info('destroyed');
    _codeCtrl.dispose();
    _cooldownController.dispose();
    _cooldownTimer?.cancel();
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

  Future<void> _loadRateLimit() async {
    final prefs = await SharedPreferences.getInstance();
    final attempts = prefs.getInt(_prefAttemptsKey) ?? 0;
    final blockedUntil = prefs.getInt(_prefBlockedKey);

    if (blockedUntil != null &&
        blockedUntil > DateTime.now().millisecondsSinceEpoch) {
      setState(() {
        _attempts = attempts;
        _blockedUntilEpochMs = blockedUntil;
      });
      _startCooldownTimer();
    } else {
      if (blockedUntil != null) {
        await prefs.remove(_prefBlockedKey);
        await prefs.remove(_prefAttemptsKey);
      }
      setState(() => _attempts = 0);
    }
  }

  void _startCooldownTimer() {
    _cooldownTimer?.cancel();
    _tickCooldown();
    _cooldownTimer =
        Timer.periodic(const Duration(seconds: 1), (_) => _tickCooldown());
  }

  void _tickCooldown() {
    if (!mounted) {
      _cooldownTimer?.cancel();
      return;
    }
    if (_blockedUntilEpochMs == null) return;
    final remaining =
        _blockedUntilEpochMs! - DateTime.now().millisecondsSinceEpoch;
    if (remaining <= 0) {
      _cooldownTimer?.cancel();
      setState(() {
        _blockedUntilEpochMs = null;
        _attempts = 0;
        _cooldownRemainingSec = 0;
      });
      _clearRateLimitPrefs();
      return;
    }
    setState(() => _cooldownRemainingSec = (remaining / 1000).ceil());
  }

  Future<void> _clearRateLimitPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_prefAttemptsKey);
    await prefs.remove(_prefBlockedKey);
  }

  Future<void> _registerFailedAttempt() async {
    final prefs = await SharedPreferences.getInstance();
    final newAttempts = _attempts + 1;
    await prefs.setInt(_prefAttemptsKey, newAttempts);
    setState(() => _attempts = newAttempts);

    if (newAttempts >= _maxAttempts) {
      final blockedMs =
          DateTime.now().millisecondsSinceEpoch + (_cooldownSeconds * 1000);
      await prefs.setInt(_prefBlockedKey, blockedMs);
      setState(() => _blockedUntilEpochMs = blockedMs);
      _startCooldownTimer();
    }
  }

  String _formatCooldown(int sec) {
    final m = (sec ~/ 60).toString().padLeft(2, '0');
    final s = (sec % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  Future<void> _verify() async {
    final code = _codeCtrl.text.trim();
    final l10n = AppLocalizations.of(context);
    if (code.length != 6) {
      setState(() => _error = l10n.otpRequired);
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
      await _clearRateLimitPrefs();
      final route = await AuthNotifier.routeAfterAuth();
      if (route != null && mounted) {
        Navigator.of(context).pop();
        context.go(route);
      }
    } catch (e) {
      _log.error('OTP verify failed', e);
      final isRateLimit = AuthNotifier.isRateLimitError(e);
      if (isRateLimit) {
        final blockedMs =
            DateTime.now().millisecondsSinceEpoch + (_cooldownSeconds * 1000);
        final prefs = await SharedPreferences.getInstance();
        await prefs.setInt(_prefBlockedKey, blockedMs);
        setState(() {
          _blockedUntilEpochMs = blockedMs;
        });
        _startCooldownTimer();
      } else {
        await _registerFailedAttempt();
      }
      if (!_isBlocked && !isRateLimit) {
        setState(() {
          _error = AppLocalizations.of(context).otpIncorrect;
        });
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _resend() async {
    if (_isBlocked || _resending) return;

    if (_isOnCooldown) {
      setState(() => _hasPressedResend = true);
      return;
    }

    setState(() {
      _resending = true;
      _error = null;
      _hasPressedResend = false;
    });

    try {
      await ref.read(authProvider.notifier).resendOtp(widget.email);
      _startCooldown();
      await _clearRateLimitPrefs();
      if (mounted) {
        setState(() {
          _attempts = 0;
          _codeCtrl.clear();
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context).otpResent),
            behavior: SnackBarBehavior.floating,
          ),
        );
        // [S-CQ-005] controller.clear() is programmatic — onChanged does not
        // fire, so reset the transition tracker manually.
        _lastLength = 0;
      }
    } catch (e) {
      if (mounted) {
        if (AuthNotifier.isRateLimitError(e)) {
          final blockedMs =
              DateTime.now().millisecondsSinceEpoch + (_cooldownSeconds * 1000);
          final prefs = await SharedPreferences.getInstance();
          await prefs.setInt(_prefBlockedKey, blockedMs);
          setState(() {
            _blockedUntilEpochMs = blockedMs;
            _hasPressedResend = true;
          });
          _startCooldownTimer();
        } else {
          setState(() => _error = e.toAppError().message);
        }
      }
    } finally {
      if (mounted) setState(() => _resending = false);
    }
  }

  Future<void> _back() async {
    await ref.read(authProvider.notifier).signOut();
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.juegaColors;
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 48),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.pin_outlined, size: 64, color: colors.accent)
                    .animate()
                    .scale(
                      begin: const Offset(0.6, 0.6),
                      duration: 600.ms,
                      curve: Curves.easeOutBack,
                    ),

                const SizedBox(height: 32),

                Text(
                  l10n.verifyEmailTitle,
                  style: AppTypography.headlineMedium(colors.primary),
                  textAlign: TextAlign.center,
                ).animate(delay: 200.ms).fadeIn(),

                const SizedBox(height: AppSpacing.md),

                Text(
                  '${l10n.otpSentMessage}\n${widget.email}',
                  style: AppTypography.bodyMedium(colors.textMuted),
                  textAlign: TextAlign.center,
                ).animate(delay: 400.ms).fadeIn(),

                const SizedBox(height: 6),

                Text(
                  l10n.otpExpiresIn,
                  style: AppTypography.bodySmall(colors.textMuted),
                  textAlign: TextAlign.center,
                ).animate(delay: 450.ms).fadeIn(),

                const SizedBox(height: 40),

                SizedBox(
                  width: 200,
                  child: TextFormField(
                    controller: _codeCtrl,
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    maxLength: 6,
                    enabled: !_isBlocked,
                    style: AppTypography.otpInputText(colors.primary),
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                    ],
                    decoration: const InputDecoration(
                      counterText: '',
                    ),
                    onChanged: (value) {
                      // [S-CQ-005] Fire only on the transition into 6 chars,
                      // never on backspace (7→6), re-typing at 6, while a
                      // verify is in flight, or while rate-limit blocked.
                      final prevLength = _lastLength;
                      _lastLength = value.length;
                      if (OtpVerificationScreen.shouldAutoVerify(
                        prevLength: prevLength,
                        newLength: value.length,
                        loading: _loading,
                        blocked: _isBlocked,
                      )) {
                        _verify();
                      }
                    },
                  ),
                ).animate(delay: 600.ms).fadeIn(),

                if (!_isBlocked && _attempts > 0) ...[
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    l10n.otpAttemptsRemaining('$_remainingAttempts'),
                    style: AppTypography.bodySmall(
                      _remainingAttempts <= 1
                          ? JuegaColors.error
                          : colors.textMuted,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],

                if (_isBlocked) ...[
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    l10n.otpTooManyAttempts(_formatCooldown(_cooldownRemainingSec)),
                    style: AppTypography.bodySmall(JuegaColors.warning),
                    textAlign: TextAlign.center,
                  ),
                ],

                if (_error != null) ...[
                  const SizedBox(height: AppSpacing.sm + 4),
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
                    onPressed: _loading || _isBlocked ? null : _verify,
                    child: _loading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Text(l10n.verify),
                  ),
                ).animate(delay: 700.ms).fadeIn(),

                const SizedBox(height: AppSpacing.md),

                if (_hasPressedResend && _isOnCooldown)
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                    child: Text(
                      l10n.otpResendLimit(_cooldownLabel),
                      style: AppTypography.bodySmall(JuegaColors.warning),
                      textAlign: TextAlign.center,
                    ),
                  ),

                TextButton(
                  onPressed: (_resending || _isBlocked) ? null : _resend,
                  child: _resending
                      ? const SizedBox(
                          height: 16,
                          width: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(
                          l10n.resendCode,
                          style: AppTypography.labelMedium(
                            _isBlocked ? colors.textMuted : colors.accent,
                          ),
                        ),
                ),

                TextButton(
                  onPressed: _back,
                  child:                   Text(
                    l10n.backToLogin,
                    style: AppTypography.labelMedium(colors.textMuted),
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
