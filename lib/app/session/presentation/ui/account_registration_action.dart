import 'package:flutter/material.dart';

import '../../../../features/auth/presentation/ui/register_screen.dart';

/// Opens account registration. Used by guest-mode gates so a guest can turn
/// the current anonymous account into a full account (same `user.id`).
Future<void> openAccountRegistration(BuildContext context) {
  return Navigator.of(context).push<void>(
    MaterialPageRoute(builder: (_) => const RegisterScreen()),
  );
}
