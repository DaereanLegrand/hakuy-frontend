import 'package:flutter/material.dart';

import 'legal_text_screen.dart';

class EulaScreen extends StatelessWidget {
  const EulaScreen({super.key});

  @override
  Widget build(BuildContext context) => const LegalTextScreen(
    title: 'Términos de Uso',
    assetPath: 'assets/legal/eula.txt',
    errorMessage: 'No se pudo cargar los términos de uso.',
  );
}
