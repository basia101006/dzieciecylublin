import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection.dart';
import '../../../../l10n/l10n.dart';
import '../../../../shared/error_messages.dart';
import '../cubit/welcome_cubit.dart';
import '../widgets/auth_form.dart';
import '../widgets/auth_scaffold.dart';
import 'login_screen.dart';
import 'register_screen.dart';

/// Entry point without a session: log in, create a new account, or continue
/// as a guest. Guests can also upgrade their account later from the profile.
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<WelcomeCubit>(
      create: (_) => getIt<WelcomeCubit>(),
      child: const _WelcomeView(),
    );
  }
}

class _WelcomeView extends StatelessWidget {
  const _WelcomeView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocBuilder<WelcomeCubit, WelcomeState>(
      builder: (context, state) {
        final isLoading = state.isLoading;
        final errorKey = state.errorKey;

        return AuthScaffold(
          appBarTitle: l10n.welcomeTitle,
          children: [
            AuthHeader(title: l10n.welcomeTitle, body: l10n.welcomeBody),
            const SizedBox(height: 28),
            AuthPrimaryButton(
              key: const ValueKey('welcome-login'),
              label: l10n.loginButtonLabel,
              onPressed: isLoading
                  ? null
                  : () => Navigator.of(context).push<void>(
                      MaterialPageRoute<void>(
                        builder: (_) => const LoginScreen(),
                      ),
                    ),
            ),
            const SizedBox(height: 12),
            AuthSecondaryButton(
              key: const ValueKey('welcome-guest'),
              label: l10n.continueAsGuestButtonLabel,
              isLoading: isLoading,
              onPressed: isLoading
                  ? null
                  : () => context.read<WelcomeCubit>().continueAsGuest(),
            ),
            const SizedBox(height: 12),
            TextButton(
              key: const ValueKey('welcome-register'),
              onPressed: isLoading
                  ? null
                  : () => Navigator.of(context).push<void>(
                      MaterialPageRoute<void>(
                        builder: (_) => const RegisterScreen(),
                      ),
                    ),
              style: TextButton.styleFrom(
                foregroundColor: authAccent,
                textStyle: const TextStyle(fontWeight: FontWeight.w600),
              ),
              child: Text(l10n.createAccountButtonLabel),
            ),
            if (errorKey != null) ...[
              const SizedBox(height: 16),
              AuthInlineError(message: messageForErrorKey(l10n, errorKey)),
            ],
          ],
        );
      },
    );
  }
}
