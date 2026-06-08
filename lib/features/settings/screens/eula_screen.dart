import 'package:flutter/material.dart';

import 'legal_text_screen.dart';
import 'package:juega/generated/l10n/app_localizations.dart';

class EulaScreen extends StatelessWidget {
  const EulaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return LegalTextScreen(
      title: l10n.eulaTitle,
      assetPath: 'assets/legal/eula.txt',
      errorMessage: l10n.eulaLoadError,
    );
  }
}
