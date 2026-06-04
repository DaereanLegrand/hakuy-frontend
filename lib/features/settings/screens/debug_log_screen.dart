import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';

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
    debugPrint('[JUEGA][SCREEN]: DebugLogScreen loaded');
    _loadLog();
  }

  @override
  void dispose() {
    debugPrint('[JUEGA][SCREEN]: DebugLogScreen destroyed');
    super.dispose();
  }

  Future<void> _loadLog() async {
    setState(() => _loading = true);
    try {
      final dir = await getApplicationDocumentsDirectory();
      final file = File('${dir.path}/juega_debug.log');
      if (await file.exists()) {
        _content = await file.readAsString();
      } else {
        _content = 'No hay registros todavía.\n';
      }
    } catch (e) {
      _content = 'Error al leer el registro: $e';
    }
    if (mounted) setState(() => _loading = false);
  }

  Future<void> _exportLog() async {
    try {
      final dir = await getApplicationDocumentsDirectory();
      final file = File('${dir.path}/juega_debug.log');
      if (await file.exists()) {
        final content = await file.readAsString();
        await Clipboard.setData(ClipboardData(text: content));
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Registro copiado al portapapeles')),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error al exportar: $e')),
        );
      }
    }
  }

  Future<void> _clearLog() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: JuegaColors.darkSurface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('Limpiar registro',
          style: AppTypography.headlineSmall(JuegaColors.darkPrimary)),
        content: Text('¿Eliminar todo el historial de depuración?',
          style: AppTypography.bodyMedium(JuegaColors.darkTextMuted)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text('Cancelar',
              style: AppTypography.labelMedium(JuegaColors.darkTextMuted)),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text('Limpiar',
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
      setState(() => _content = 'Registro limpiado.\n');
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error al limpiar: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg     = isDark ? JuegaColors.darkBackground : JuegaColors.lightBackground;
    final text   = isDark ? JuegaColors.darkPrimary : JuegaColors.lightPrimary;
    final accent = isDark ? JuegaColors.darkAccentBright : JuegaColors.lightAccent;

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: bg,
        title: Text('Registro de depuración', style: AppTypography.headlineSmall(text)),
        actions: [
          IconButton(
            icon: Icon(Icons.share_outlined, color: accent),
            tooltip: 'Exportar',
            onPressed: _content.isNotEmpty ? _exportLog : null,
          ),
          IconButton(
            icon: Icon(Icons.delete_outline, color: JuegaColors.error),
            tooltip: 'Limpiar',
            onPressed: _content.isNotEmpty ? _clearLog : null,
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: SelectableText(
                _content,
                style: TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 11,
                  color: text,
                  height: 1.5,
                ),
              ),
            ),
      floatingActionButton: FloatingActionButton.small(
        backgroundColor: accent,
        onPressed: _loadLog,
        child: const Icon(Icons.refresh, color: JuegaColors.darkPrimary),
      ),
    );
  }
}
