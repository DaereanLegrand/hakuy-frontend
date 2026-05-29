import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/router/app_router.dart';
import '../../../shared/services/supabase_config.dart';
import '../../../core/config/app_config.dart';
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
  static const _cooldownDuration = AppConfig.otpResendCooldownSec;

  final _codeCtrl = TextEditingController();
  bool _loading = false;
  bool _resending = false;
  String? _error;
  late final AnimationController _cooldownController;

  static const int _maxAttempts = AppConfig.otpRateLimitMaxAttempts;
  static const int _cooldownSeconds = AppConfig.otpRateLimitCooldownSec;
  static const String _prefAttemptsPrefix = 'otp_attempts_';
  static const String _prefBlockedPrefix = 'otp_blocked_until_';

  int _attempts = 0;
  int? _blockedUntilEpochMs;
  int _cooldownRemainingSec = 0;
  Timer? _cooldownTimer;
  bool _hasPressedResend = false;

  String get _prefAttemptsKey =>
      '${_prefAttemptsPrefix}${widget.email}';
  String get _prefBlockedKey =>
      '${_prefBlockedPrefix}${widget.email}';

  bool get _isBlocked =>
      _blockedUntilEpochMs != null &&
      DateTime.now().millisecondsSinceEpoch < _blockedUntilEpochMs!;

  int get _remainingAttempts => _maxAttempts - _attempts;

  @override
  void initState() {
    super.initState();
    debugPrint('[JUEGA][SCREEN]: OtpVerificationScreen loaded');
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
    debugPrint('[JUEGA][SCREEN]: OtpVerificationScreen destroyed');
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
      await _clearRateLimitPrefs();
      await _routeAfterAuth();
    } catch (e) {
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
      final isExpired = AuthNotifier.isExpiredOtpError(e);
      setState(() {
        if (_isBlocked) {
          _error =
              'Demasiados intentos. Intenta de nuevo en ${_formatCooldown(_cooldownRemainingSec)}.';
        } else if (isRateLimit) {
          _error =
              'Limite alcanzado. Intenta de nuevo en ${_formatCooldown(_cooldownRemainingSec)}.';
        } else if (isExpired) {
          _error = 'El codigo ha expirado. Solicita uno nuevo.';
        } else {
          _error = 'Codigo incorrecto.';
        }
      });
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
          const SnackBar(
            content: Text('Nuevo codigo enviado a tu correo'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        if (AuthNotifier.isRateLimitError(e)) {
          setState(() => _error =
              'Limite de envio alcanzado. Espera unos minutos e intenta de nuevo.');
        } else {
          setState(() => _error = e.toString());
        }
      }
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

                const SizedBox(height: 6),

                Text(
                  'El codigo expira en 1 hora',
                  style: AppTypography.bodySmall(muted),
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

                // Attempts remaining indicator
                if (!_isBlocked && _attempts > 0) ...[
                  const SizedBox(height: 8),
                  Text(
                    '$_remainingAttempts intento${_remainingAttempts == 1 ? '' : 's'} restante${_remainingAttempts == 1 ? '' : 's'}',
                    style: AppTypography.bodySmall(
                      _remainingAttempts <= 1
                          ? JuegaColors.error
                          : muted,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],

                // Cooldown indicator
                if (_isBlocked) ...[
                  const SizedBox(height: 8),
                  Text(
                    'Demasiados intentos. Intenta de nuevo en ${_formatCooldown(_cooldownRemainingSec)}.',
                    style: AppTypography.bodySmall(JuegaColors.warning),
                    textAlign: TextAlign.center,
                  ),
                ],

                // Error message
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
                    onPressed: _loading || _isBlocked ? null : _verify,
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

                if (_hasPressedResend && _isOnCooldown)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text(
                      'Limite de envio alcanzado.\nEspera $_cooldownLabel e intenta de nuevo.',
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
                          'Reenviar codigo',
                          style: AppTypography.labelMedium(
                            _isBlocked ? muted : accent,
                          ),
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
