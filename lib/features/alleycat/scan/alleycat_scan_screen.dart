import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:permission_handler/permission_handler.dart' show Permission;

import '../../../core/design_tokens/app_radius.dart';
import '../../../core/design_tokens/app_spacing.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/app_logger.dart';
import '../../../generated/l10n/app_localizations.dart';
import '../../../shared/widgets/hakuy_error_view.dart';
import '../qr/alleycat_qr_service.dart';
import 'alleycat_scan_providers.dart';
import 'qr_permission_service.dart';

final _log = AppLogger('AlleyCatScan');

/// Matches the server's accepted code shape (`^[0-9a-f]{24}$`) case-
/// insensitively, so an uppercase payload can be lowercased into validity.
final _scanCodeHex24 = RegExp(r'^[0-9a-fA-F]{24}$');

/// Normalizes a scanned payload before it reaches `alleycat_scan_checkpoint`:
/// trims accidental surrounding whitespace/newlines, then lowercases the value
/// when it is 24 hex digits — the exact shape the server accepts. Anything
/// else is only trimmed, so garbage is still forwarded (and rejected as
/// `invalid_code` server-side) rather than silently transformed.
String normalizeAlleyCatScanCode(String raw) {
  final trimmed = raw.trim();
  return _scanCodeHex24.hasMatch(trimmed) ? trimmed.toLowerCase() : trimmed;
}

/// Camera-widget seam for tests: `mobile_scanner` is a platform plugin that
/// cannot run in widget tests, so the screen accepts an injectable builder.
/// The builder receives the on-detect callback and returns the camera widget.
typedef QrScannerViewBuilder =
    Widget Function({required ValueChanged<String> onDetect});

enum _CameraStatus { checking, granted, denied, unavailable }

/// Result banner state after a scan attempt.
sealed class _ScanBanner {
  const _ScanBanner();
}

class _Processing extends _ScanBanner {
  const _Processing();
}

class _Outcome extends _ScanBanner {
  const _Outcome(this.result);

  final AlleyCatScanResult result;
}

class _Failure extends _ScanBanner {
  const _Failure(this.message);

  final String message;
}

/// QRSC — staff checkpoint scanner (ported from the reference app's `QrScannerScreen`).
///
/// Full-screen camera via `mobile_scanner`, white scan-frame overlay, the
/// event context and a "point at the participant's QR" hint. Camera access goes
/// through [PermissionService] with the rationale/settings UX; the torch toggle
/// is an overlay action.
///
/// On scan: a one-shot GPS fix, then `alleycat_scan_checkpoint` with the
/// scanned code and the [checkpointId] this screen was launched for. The server
/// resolves the run + staff identity; the client never supplies run ids.
///
/// [checkpointId] is REQUIRED because the backend RPC validates one specific
/// checkpoint. Staff/admin pick a checkpoint before scanning (route/param mode);
/// [eventId] is kept for display/context only.
class AlleyCatScanScreen extends ConsumerStatefulWidget {
  const AlleyCatScanScreen({
    super.key,
    required this.eventId,
    required this.checkpointId,
    this.checkpointName,
    this.phase = 'checkpoint',
    this.permissions,
    this.scannerBuilder,
  });

  /// Display/context only — the server derives the run from the scanned code.
  final String eventId;

  /// The checkpoint this scanner validates against (required by the RPC).
  final String checkpointId;

  /// Optional label shown in the overlay.
  final String? checkpointName;

  /// RPC phase hint: `'checkpoint'` for a station confirmation, `'finish'`
  /// for the start/finish gate. The server infers the rest.
  final String phase;

  /// Injectable for tests; defaults to the real service.
  final PermissionService? permissions;

  /// Injectable for tests; defaults to the real `mobile_scanner` widget.
  final QrScannerViewBuilder? scannerBuilder;

  @override
  ConsumerState<AlleyCatScanScreen> createState() => _AlleyCatScanScreenState();
}

class _AlleyCatScanScreenState extends ConsumerState<AlleyCatScanScreen> {
  late final PermissionService _permissions =
      widget.permissions ?? PermissionService();

  _CameraStatus _cameraStatus = _CameraStatus.checking;
  MobileScannerController? _scannerController;
  bool _torchOn = false;
  bool _scanning = false;
  String? _lastCode;
  _ScanBanner? _banner;
  Timer? _clearTimer;

  @override
  void initState() {
    super.initState();
    _requestCamera();
  }

  @override
  void dispose() {
    _clearTimer?.cancel();
    _scannerController?.dispose();
    super.dispose();
  }

  Future<void> _requestCamera() async {
    setState(() => _cameraStatus = _CameraStatus.checking);
    try {
      final outcome = await _permissions.ensure(Permission.camera);
      if (!mounted) return;
      if (outcome == PermissionOutcome.granted) {
        _startScanner();
        return;
      }
      // Localizations/context are read after the first await — never
      // synchronously in the initState path.
      final l10n = AppLocalizations.of(context);
      await _permissions.ensureWithPrompt(
        context,
        permission: Permission.camera,
        rationale: l10n.alleycatScanCameraRationale,
        settingsTitle: l10n.alleycatScanCameraSettingsTitle,
        settingsBody: l10n.alleycatScanCameraSettingsBody,
        settingsAction: l10n.alleycatScanCameraSettingsAction,
        cancelAction: l10n.cancel,
      );
      if (!mounted) return;
      setState(() => _cameraStatus = _CameraStatus.denied);
    } catch (e, st) {
      // Permission plugins cannot run in every environment (tests, desktop);
      // surface the retryable unavailable panel instead of crashing.
      _log.error('qr scanner camera permission', e, st);
      if (!mounted) return;
      setState(() => _cameraStatus = _CameraStatus.unavailable);
    }
  }

  void _startScanner() {
    // Never construct the platform controller when a test scanner widget was
    // injected — its dispose would touch the plugin channel.
    final controller =
        widget.scannerBuilder == null ? MobileScannerController() : null;
    setState(() {
      _cameraStatus = _CameraStatus.granted;
      _scannerController = controller;
    });
  }

  Future<void> _toggleTorch() async {
    final controller = _scannerController;
    if (controller == null) return;
    try {
      await controller.toggleTorch();
      if (mounted) setState(() => _torchOn = !_torchOn);
    } catch (_) {
      // Torch unsupported on this device/camera — the toggle stays off.
    }
  }

  /// Auto-return to the ready state after a business outcome (~2.5s).
  void _scheduleClear() {
    _clearTimer?.cancel();
    _clearTimer = Timer(const Duration(milliseconds: 2500), () {
      if (!mounted) return;
      setState(() {
        _banner = null;
        _scanning = false;
      });
    });
  }

  void _onScan(String code) {
    if (_scanning) return;
    final normalized = normalizeAlleyCatScanCode(code);
    if (normalized.isEmpty) return;
    _lastCode = normalized;
    _scanning = true;
    // Never log the code itself — only its normalized shape.
    _log.debug('scan code normalized (length=${normalized.length})');
    setState(() => _banner = const _Processing());
    _scan(normalized);
  }

  Future<void> _scan(String code) async {
    final l10n = AppLocalizations.of(context);
    try {
      final fix = await ref.read(alleycatFixResolverProvider)();
      if (!mounted) return;
      if (fix == null) {
        setState(() {
          _scanning = false;
          _banner = _Failure(l10n.alleycatScanLocationError);
        });
        return;
      }
      final data = await ref.read(alleycatQrServiceProvider).scanCheckpoint(
            checkpointId: widget.checkpointId,
            code: code,
            lat: fix.lat,
            lng: fix.lng,
            accuracyM: fix.accuracyM,
            phase: widget.phase,
          );
      if (!mounted) return;
      final result = alleycatScanResultFromMap(data);
      _log.info('scan_checkpoint result=${result.name}');
      setState(() {
        _scanning = false;
        _banner = _Outcome(result);
      });
      _scheduleClear();
    } catch (e, st) {
      // RPC missing (PGRST202) or transport failure: keep the retryable
      // banner until the user retries.
      _log.error('scan_checkpoint error', e, st);
      if (!mounted) return;
      setState(() {
        _scanning = false;
        _banner = _Failure(l10n.alleycatScanNetworkError);
      });
    }
  }

  void _retryLastScan() {
    final code = _lastCode;
    if (code != null) _onScan(code);
  }

  @override
  Widget build(BuildContext context) {
    // The scanner forces the dark palette on its body; SnackBars shown from
    // this subtree (e.g. the camera rationale) must match it instead of
    // inheriting the ambient theme's light M3 surface.
    final theme = Theme.of(context);
    return Theme(
      data: theme.copyWith(
        snackBarTheme: theme.snackBarTheme.copyWith(
          backgroundColor: HakuyColors.darkSurface,
          contentTextStyle:
              AppTypography.bodyMedium(HakuyColors.darkPrimary),
        ),
      ),
      child: Scaffold(
        backgroundColor: HakuyColors.darkBackground,
        body: SafeArea(
          child: Stack(
            fit: StackFit.expand,
            children: [
              _body(),
              _topBar(),
              if (_banner != null) _bannerView(_banner!),
            ],
          ),
        ),
      ),
    );
  }

  Widget _body() {
    final l10n = AppLocalizations.of(context);
    switch (_cameraStatus) {
      case _CameraStatus.checking:
        return const Center(
          child: CircularProgressIndicator(color: HakuyColors.darkPrimary),
        );
      case _CameraStatus.unavailable:
        return Center(
          child: HakuyErrorView(
            message: l10n.alleycatScanCameraUnavailable,
            onRetry: _requestCamera,
            colorScheme: HakuyColorScheme.dark,
          ),
        );
      case _CameraStatus.denied:
        return Center(
          child: HakuyErrorView(
            message: l10n.alleycatScanCameraDenied,
            onRetry: _requestCamera,
            colorScheme: HakuyColorScheme.dark,
          ),
        );
      case _CameraStatus.granted:
        return Stack(
          fit: StackFit.expand,
          children: [
            if (widget.scannerBuilder != null)
              widget.scannerBuilder!(onDetect: _onScan)
            else
              MobileScanner(
                controller: _scannerController,
                onDetect: (capture) {
                  for (final barcode in capture.barcodes) {
                    final raw = barcode.rawValue;
                    if (raw != null && raw.isNotEmpty) {
                      _onScan(raw);
                      return;
                    }
                  }
                },
                errorBuilder: (context, error, child) => Center(
                  child: HakuyErrorView(
                    message: l10n.alleycatScanCameraUnavailable,
                    onRetry: _requestCamera,
                    colorScheme: HakuyColorScheme.dark,
                  ),
                ),
              ),
            const IgnorePointer(child: Center(child: _ScanOverlay())),
          ],
        );
    }
  }

  Widget _topBar() {
    final l10n = AppLocalizations.of(context);
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.sm),
        child: Column(
          children: [
            Row(
              children: [
                IconButton(
                  tooltip: l10n.close,
                  icon: const Icon(Icons.arrow_back,
                      color: HakuyColors.darkPrimary),
                  onPressed: () => Navigator.of(context).maybePop(),
                ),
                const Spacer(),
                if (_cameraStatus == _CameraStatus.granted)
                  IconButton(
                    tooltip: _torchOn
                        ? l10n.alleycatScanTorchOff
                        : l10n.alleycatScanTorchOn,
                    icon: Icon(
                      _torchOn ? Icons.flash_on : Icons.flash_off,
                      color: HakuyColors.darkPrimary,
                    ),
                    onPressed: _toggleTorch,
                  ),
              ],
            ),
            Text(
              widget.checkpointName ?? l10n.alleycatScanPrompt,
              textAlign: TextAlign.center,
              style: AppTypography.headlineSmall(HakuyColors.darkPrimary),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              l10n.alleycatScanHint,
              textAlign: TextAlign.center,
              style: AppTypography.bodySmall(HakuyColors.darkSecondary),
            ),
          ],
        ),
      ),
    );
  }

  Widget _bannerView(_ScanBanner banner) {
    final l10n = AppLocalizations.of(context);
    return Positioned(
      left: AppSpacing.lg,
      right: AppSpacing.lg,
      bottom: AppSpacing.xxl,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: HakuyColors.darkSurface,
          border: Border.all(color: HakuyColors.darkBorder),
          borderRadius: BorderRadius.circular(AppRadius.card),
        ),
        child: switch (banner) {
          _Processing() => Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor:
                        AlwaysStoppedAnimation(HakuyColors.darkPrimary),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Text(
                  l10n.alleycatScanProcessing,
                  style: AppTypography.bodyMedium(HakuyColors.darkPrimary),
                ),
              ],
            ),
          _Outcome(result: final result) => Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (result == AlleyCatScanResult.confirmed)
                  const Icon(
                    Icons.check_circle,
                    size: 44,
                    color: HakuyColors.success,
                  ),
                if (result != AlleyCatScanResult.confirmed) ...[
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    alleycatScanResultText(result, l10n),
                    textAlign: TextAlign.center,
                    style: AppTypography.headlineSmall(
                      result == AlleyCatScanResult.alreadyConfirmed
                          ? HakuyColors.warning
                          : HakuyColors.error,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                ],
                if (result == AlleyCatScanResult.confirmed)
                  Text(
                    alleycatScanResultText(result, l10n),
                    textAlign: TextAlign.center,
                    style: AppTypography.headlineSmall(HakuyColors.darkPrimary),
                  ),
              ],
            ),
          _Failure(message: final message) => Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: AppTypography.bodyMedium(HakuyColors.error),
                ),
                const SizedBox(height: AppSpacing.md),
                OutlinedButton(
                  onPressed: _retryLastScan,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: HakuyColors.darkPrimary,
                    side: const BorderSide(color: HakuyColors.darkBorder),
                  ),
                  child: Text(l10n.retry),
                ),
              ],
            ),
        },
      ),
    );
  }
}

/// Scan-frame overlay (white outline, corner brackets) + the white scan line
/// sweeping top→bottom. Reduced motion → static line at the frame's vertical
/// center. Ported from the reference app's `_ScanOverlay`.
class _ScanOverlay extends StatefulWidget {
  const _ScanOverlay();

  @override
  State<_ScanOverlay> createState() => _ScanOverlayState();
}

class _ScanOverlayState extends State<_ScanOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _sweep = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2400),
  );

  Timer? _cycleTimer;
  static const Duration _rest = Duration(milliseconds: 600);
  Duration get _cyclePeriod => const Duration(milliseconds: 2400) + _rest;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final reduced = MediaQuery.disableAnimationsOf(context);
    if (reduced) {
      _cycleTimer?.cancel();
      _cycleTimer = null;
      _sweep.stop();
      _sweep.value = 0.5; // static center line
    } else if (_cycleTimer == null) {
      _cycleTimer = Timer.periodic(_cyclePeriod, (_) {
        if (!_sweep.isAnimating) {
          _sweep.forward(from: 0).then((_) {
            if (mounted && !MediaQuery.disableAnimationsOf(context)) {
              _sweep.value = 0;
            }
          });
        }
      });
      if (!_sweep.isAnimating) {
        _sweep.forward(from: 0).then((_) {
          if (mounted && !MediaQuery.disableAnimationsOf(context)) {
            _sweep.value = 0;
          }
        });
      }
    }
  }

  @override
  void dispose() {
    _cycleTimer?.cancel();
    _sweep.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 280,
      height: 280,
      child: AnimatedBuilder(
        animation: _sweep,
        builder: (context, _) =>
            CustomPaint(painter: _ScanFramePainter(progress: _sweep.value)),
      ),
    );
  }
}

/// White scan-frame guide with the white scan line at [progress].
class _ScanFramePainter extends CustomPainter {
  const _ScanFramePainter({required this.progress});

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final frame = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..color = HakuyColors.darkPrimary;
    const corner = 40.0;
    final r = Rect.fromLTWH(0, 0, size.width, size.height);
    canvas.drawPath(_cornerPath(r, corner), frame);

    final linePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..color = HakuyColors.darkPrimary;
    final inset = corner * 0.9;
    final y = inset + (size.height - 2 * inset) * progress;
    canvas.drawLine(Offset(inset, y), Offset(size.width - inset, y), linePaint);
  }

  Path _cornerPath(Rect r, double c) {
    return Path()
      ..moveTo(r.left, r.top + c)
      ..lineTo(r.left, r.top)
      ..lineTo(r.left + c, r.top)
      ..moveTo(r.right - c, r.top)
      ..lineTo(r.right, r.top)
      ..lineTo(r.right, r.top + c)
      ..moveTo(r.right, r.bottom - c)
      ..lineTo(r.right, r.bottom)
      ..lineTo(r.right - c, r.bottom)
      ..moveTo(r.left + c, r.bottom)
      ..lineTo(r.left, r.bottom)
      ..lineTo(r.left, r.bottom - c);
  }

  @override
  bool shouldRepaint(_ScanFramePainter oldDelegate) =>
      oldDelegate.progress != progress;
}
