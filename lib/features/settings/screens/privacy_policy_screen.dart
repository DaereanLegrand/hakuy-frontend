import 'package:flutter/material.dart';

import 'legal_text_screen.dart';
import 'package:juega/generated/l10n/app_localizations.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return LegalTextScreen(
      title: l10n.privacyPolicyTitle,
      assetPath: 'assets/legal/privacy_policy.txt',
      errorMessage: l10n.privacyPolicyLoadError,
    );
  }
}
