import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';

import '../../../core/extensions/juega_theme_context.dart';
import '../../../core/extensions/error_mapper.dart';
import '../../../core/design_tokens/app_spacing.dart';
import '../../../core/design_tokens/app_radius.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import 'package:juega/generated/l10n/app_localizations.dart';

class DebugLogScreen extends StatefulWidget {
  const DebugLogScreen({super.key});

  @override
  State<DebugLogScreen> createState() => _DebugLogScreenState();
}

class _DebugLogScreenState extends State<DebugLogScreen> {
  String _content = '';
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadLog();
  }

  Future<void> _loadLog() async {
    final l10n = AppLocalizations.of(context);
    setState(() => _loading = true);
    try {
      final dir = await getApplicationDocumentsDirectory();
      final file = File('${dir.path}/juega_debug.log');
      if (await file.exists()) {
        _content = await file.readAsString();
      } else {
        _content = '${l10n.noLogs}\n';
      }
    } catch (e) {
      _content = 'Error al leer el registro: $e';
    }
    if (mounted) setState(() => _loading = false);
  }

  Future<void> _exportLog() async {
    final l10n = AppLocalizations.of(context);
    try {
      final dir = await getApplicationDocumentsDirectory();
      final file = File('${dir.path}/juega_debug.log');
      if (await file.exists()) {
        final content = await file.readAsString();
        await Clipboard.setData(ClipboardData(text: content));
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.logCopied)),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.logExportError(e.toAppError().message))),
        );
      }
    }
  }

  Future<void> _clearLog() async {
    final l10n = AppLocalizations.of(context);
    final colors = context.juegaColors;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: colors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.xl)),
        title: Text(l10n.clearLog,
          style: AppTypography.headlineSmall(colors.primary)),
        content: Text(l10n.confirmClearLog,
          style: AppTypography.bodyMedium(colors.textMuted)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.cancel,
              style: AppTypography.labelMedium(colors.textMuted)),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(l10n.clear,
              style: AppTypography.labelMedium(JuegaColors.error)),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    try {
      final dir = await getApplicationDocumentsDirectory();
      final file = File('${dir.path}/juega_debug.log');
      if (await file.exists()) {
        await file.delete();
      }
      setState(() => _content = '${l10n.logCleared}\n');
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.logClearError(e.toAppError().message))),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.juegaColors;

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        backgroundColor: colors.background,
        title: Text(l10n.debugLogTitle, style: AppTypography.headlineSmall(colors.primary)),
        actions: [
          IconButton(
            icon: Icon(Icons.share_outlined, color: colors.accent),
            tooltip: l10n.exportLog,
            onPressed: _content.isNotEmpty ? _exportLog : null,
          ),
          IconButton(
            icon: Icon(Icons.delete_outline, color: JuegaColors.error),
            tooltip: l10n.clear,
            onPressed: _content.isNotEmpty ? _clearLog : null,
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: SelectableText(
                _content,
                style: TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 11,
                  color: colors.primary,
                  height: 1.5,
                ),
              ),
            ),
      floatingActionButton: FloatingActionButton.small(
        backgroundColor: colors.accent,
        onPressed: _loadLog,
        child: const Icon(Icons.refresh, color: JuegaColors.darkPrimary),
      ),
    );
  }
}
