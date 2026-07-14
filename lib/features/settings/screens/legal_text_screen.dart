import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;

import '../../../core/extensions/juega_theme_context.dart';
import '../../../core/design_tokens/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/app_logger.dart';

class LegalTextScreen extends StatefulWidget {
  final String title;
  final String assetPath;
  final String errorMessage;

  const LegalTextScreen({
    super.key,
    required this.title,
    required this.assetPath,
    required this.errorMessage,
  });

  @override
  State<LegalTextScreen> createState() => _LegalTextScreenState();
}

class _LegalTextScreenState extends State<LegalTextScreen> {
  final _log = AppLogger('LegalTextScreen');
  String _text = '';
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      _text = await rootBundle.loadString(widget.assetPath);
    } catch (e, st) {
      _log.error('Failed to load ${widget.assetPath}', e, st);
      _text = widget.errorMessage;
    }
    if (mounted) setState(() => _loading = false);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.juegaColors;

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        title: Text(widget.title, style: AppTypography.labelLarge(colors.primary)),
        backgroundColor: Colors.transparent,
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.lg - 4),
              child: Text(
                _text,
                style: AppTypography.bodySmall(colors.primary),
              ),
            ),
    );
  }
}
