import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';

class EulaScreen extends StatefulWidget {
  const EulaScreen({super.key});

  @override
  State<EulaScreen> createState() => _EulaScreenState();
}

class _EulaScreenState extends State<EulaScreen> {
  String _eulaText = '';
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    debugPrint('[JUEGA][SCREEN]: EulaScreen loaded');
    _loadEula();
  }

  @override
  void dispose() {
    debugPrint('[JUEGA][SCREEN]: EulaScreen destroyed');
    super.dispose();
  }

  Future<void> _loadEula() async {
    try {
      _eulaText = await rootBundle.loadString('assets/legal/eula.txt');
    } catch (_) {
      _eulaText = 'No se pudo cargar los términos de uso.';
    }
    if (mounted) setState(() => _loading = false);
  }

  @override
  Widget build(BuildContext context) {
    final isDark  = Theme.of(context).brightness == Brightness.dark;
    final bg      = isDark ? JuegaColors.darkBackground : JuegaColors.lightBackground;
    final text    = isDark ? JuegaColors.darkPrimary    : JuegaColors.lightPrimary;

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        title: Text('Términos de Uso', style: AppTypography.labelLarge(text)),
        backgroundColor: Colors.transparent,
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Text(
                _eulaText,
                style: AppTypography.bodySmall(text),
              ),
            ),
    );
  }
}
