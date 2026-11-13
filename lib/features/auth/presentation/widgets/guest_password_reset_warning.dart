import 'package:flutter/material.dart';

import '../../../../l10n/l10n.dart';
import 'auth_warning_card.dart';

/// Warns a guest on the password reset screens that completing the reset
/// switches the session away from the guest account; guest data and Pro are
/// not merged. Mirrors the guest switch warning on the login screen.
class GuestPasswordResetWarning extends StatelessWidget {
  const GuestPasswordResetWarning({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return AuthWarningCard(
      title: l10n.passwordResetGuestWarningTitle,
      body: l10n.passwordResetGuestWarningBody,
    );
  }
}
