import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart' as ph;

/// Outcome of an OS permission request, collapsed to the three states the UI
/// needs to act on. Ported from the reference app's `permission_service.dart`.
enum PermissionOutcome { granted, denied, permanentlyDenied }

/// Injection seam for the `permission_handler` plugin (a MethodChannel plugin
/// that cannot run in widget tests): callers/tests substitute this function
/// instead of mocking the channel.
typedef PermissionRequester = Future<ph.PermissionStatus> Function(
  ph.Permission permission,
);

Future<ph.PermissionStatus> _defaultRequest(ph.Permission permission) =>
    permission.request();

Future<bool> _defaultOpenSettings() => ph.openAppSettings();

/// Minimal single seam for the QR scanner's camera permission. The full
/// rationale/denied/permanently-denied UX is [ensureWithPrompt]; both platform
/// calls are injectable so widget tests can pass a fake.
class PermissionService {
  PermissionService({
    PermissionRequester? request,
    Future<bool> Function()? openSettings,
  })  : _request = request ?? _defaultRequest,
        _openSettings = openSettings ?? _defaultOpenSettings;

  final PermissionRequester _request;
  final Future<bool> Function() _openSettings;

  /// Requests [permission] and collapses the plugin's statuses into
  /// [PermissionOutcome].
  Future<PermissionOutcome> ensure(ph.Permission permission) async {
    final status = await _request(permission);
    if (status.isGranted || status.isLimited || status.isProvisional) {
      return PermissionOutcome.granted;
    }
    if (status.isPermanentlyDenied) return PermissionOutcome.permanentlyDenied;
    return PermissionOutcome.denied;
  }

  /// Opens the OS app-settings page (the only way out of a permanent deny).
  Future<bool> openSettings() => _openSettings();

  /// Full permission UX for a feature entry point:
  ///
  /// 1. granted → returns true immediately.
  /// 2. denied → rationale [SnackBar], returns false.
  /// 3. permanently denied → settings [AlertDialog], returns false.
  Future<bool> ensureWithPrompt(
    BuildContext context, {
    required ph.Permission permission,
    required String rationale,
    required String settingsTitle,
    required String settingsBody,
    required String settingsAction,
    required String cancelAction,
  }) async {
    final outcome = await ensure(permission);
    if (outcome == PermissionOutcome.granted) return true;
    if (!context.mounted) return false;

    if (outcome == PermissionOutcome.denied) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(rationale)),
      );
      return false;
    }

    final shouldOpenSettings = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(settingsTitle),
        content: Text(settingsBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(cancelAction),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(settingsAction),
          ),
        ],
      ),
    );
    if (shouldOpenSettings == true) {
      await _openSettings();
    }
    return false;
  }
}
