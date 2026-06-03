import 'package:flutter/material.dart';

import 'legal_text_screen.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) => const LegalTextScreen(
    title: 'Política de Privacidad',
    assetPath: 'assets/legal/privacy_policy.txt',
    errorMessage: 'No se pudo cargar la política de privacidad.',
  );
}
