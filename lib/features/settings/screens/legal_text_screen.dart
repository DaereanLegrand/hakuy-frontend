import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';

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
    } catch (_) {
      _text = widget.errorMessage;
    }
    if (mounted) setState(() => _loading = false);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? JuegaColors.darkBackground : JuegaColors.lightBackground;
    final text = isDark ? JuegaColors.darkPrimary : JuegaColors.lightPrimary;

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        title: Text(widget.title, style: AppTypography.labelLarge(text)),
        backgroundColor: JuegaColors.transparent,
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Text(
                _text,
                style: AppTypography.bodySmall(text),
              ),
            ),
    );
  }
}
