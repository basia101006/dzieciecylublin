import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/session/presentation/cubit/session_cubit.dart';
import '../../../../core/di/injection.dart';
import '../../../../l10n/l10n.dart';
import '../../../../shared/error_messages.dart';
import '../cubit/login_cubit.dart';
import '../cubit/welcome_cubit.dart';
import '../widgets/auth_form.dart';
import '../widgets/auth_scaffold.dart';
import '../widgets/auth_warning_card.dart';
import 'forgot_password_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<SessionCubit>.value(value: getIt<SessionCubit>()),
        BlocProvider<LoginCubit>(create: (_) => getIt<LoginCubit>()),
        BlocProvider<WelcomeCubit>(create: (_) => getIt<WelcomeCubit>()),
      ],
      child: const _LoginView(),
    );
  }
}

class _LoginView extends StatefulWidget {
  const _LoginView();

  @override
  State<_LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<_LoginView> {
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  late final FocusNode _emailFocusNode;
  late final FocusNode _passwordFocusNode;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _emailFocusNode = FocusNode();
    _passwordFocusNode = FocusNode();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final session = context.watch<SessionCubit>().state;
    final l10n = context.l10n;

    // No local popUntil-root listener here: a successful login is an identity
    // change, and SessionNavigationObserver clears the pushed stack centrally
    // (sessionIdentityChanged also covers authenticated -> authenticated
    // account switches).
    return AuthScaffold(
      appBarTitle: l10n.loginScreenTitle,
      children: [
        if (session.isAuthenticated && session.isAnonymousUser) ...[
          AuthWarningCard(
            title: l10n.switchAccountWarningTitle,
            body: l10n.switchAccountWarningBody,
          ),
          const SizedBox(height: 24),
        ],
        AuthHeader(
          title: l10n.loginExistingAccountTitle,
          body: l10n.loginExistingAccountBody,
        ),
        const SizedBox(height: 24),
        BlocBuilder<LoginCubit, LoginState>(
          builder: (context, state) {
            final isLoading = state.isLoading;

            return AuthFormCard(
              children: [
                AuthTextField(
                  controller: _emailController,
                  focusNode: _emailFocusNode,
                  label: l10n.emailFieldLabel,
                  enabled: !isLoading,
                  keyboardType: TextInputType.emailAddress,
                  autofillHints: const [AutofillHints.email],
                  textInputAction: TextInputAction.next,
                  onSubmitted: (_) => _passwordFocusNode.requestFocus(),
                ),
                const SizedBox(height: 16),
                AuthTextField(
                  controller: _passwordController,
                  focusNode: _passwordFocusNode,
                  label: l10n.passwordFieldLabel,
                  enabled: !isLoading,
                  keyboardType: TextInputType.visiblePassword,
                  autofillHints: const [AutofillHints.password],
                  obscureText: true,
                  textInputAction: TextInputAction.done,
                  onSubmitted: (_) => _submit(context),
                ),
                const SizedBox(height: 4),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: isLoading
                        ? null
                        : () => Navigator.of(context).push<void>(
                            MaterialPageRoute<void>(
                              builder: (_) => const ForgotPasswordScreen(),
                            ),
                          ),
                    style: TextButton.styleFrom(
                      foregroundColor: authAccent,
                      textStyle: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    child: Text(l10n.forgotPasswordButtonLabel),
                  ),
                ),
                if (state.errorKey != null) ...[
                  const SizedBox(height: 8),
                  AuthInlineError(
                    message: messageForErrorKey(l10n, state.errorKey),
                  ),
                ],
                const SizedBox(height: 20),
                AuthPrimaryButton(
                  label: l10n.loginButtonLabel,
                  isLoading: isLoading,
                  onPressed: () => _submit(context),
                ),
              ],
            );
          },
        ),
        if (!session.isAuthenticated) ...[
          const SizedBox(height: 16),
          AuthSecondaryButton(
            label: l10n.registerButtonLabel,
            onPressed: () => Navigator.of(context).push<void>(
              MaterialPageRoute<void>(builder: (_) => const RegisterScreen()),
            ),
          ),
          const SizedBox(height: 8),
          _ContinueAsGuestButton(
            loginIsLoading: context.select<LoginCubit, bool>(
              (cubit) => cubit.state.isLoading,
            ),
          ),
        ],
      ],
    );
  }

  void _submit(BuildContext context) {
    FocusScope.of(context).unfocus();
    context.read<LoginCubit>().login(
      email: _emailController.text,
      password: _passwordController.text,
    );
  }
}

class _ContinueAsGuestButton extends StatelessWidget {
  const _ContinueAsGuestButton({required this.loginIsLoading});

  final bool loginIsLoading;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocBuilder<WelcomeCubit, WelcomeState>(
      builder: (context, state) {
        final isBusy = loginIsLoading || state.isLoading;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (state.errorKey != null) ...[
              AuthInlineError(
                message: messageForErrorKey(l10n, state.errorKey!),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
            ],
            SizedBox(
              height: 48,
              child: TextButton(
                onPressed: isBusy
                    ? null
                    : () => context.read<WelcomeCubit>().continueAsGuest(),
                style: TextButton.styleFrom(
                  foregroundColor: Colors.black87,
                  textStyle: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                child: state.isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(l10n.continueAsGuestButtonLabel),
              ),
            ),
          ],
        );
      },
    );
  }
}
