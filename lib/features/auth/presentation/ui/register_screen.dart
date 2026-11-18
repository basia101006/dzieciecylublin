import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/session/presentation/cubit/session_cubit.dart';
import '../../../../core/di/injection.dart';
import '../../../../l10n/l10n.dart';
import '../../../../shared/error_messages.dart';
import '../cubit/register_cubit.dart';
import '../widgets/auth_form.dart';
import '../widgets/auth_scaffold.dart';
import 'login_screen.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<SessionCubit>.value(value: getIt<SessionCubit>()),
        BlocProvider<RegisterCubit>(create: (_) => getIt<RegisterCubit>()),
      ],
      child: const _RegisterView(),
    );
  }
}

class _RegisterView extends StatefulWidget {
  const _RegisterView();

  @override
  State<_RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<_RegisterView> {
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  late final TextEditingController _confirmPasswordController;
  late final FocusNode _emailFocusNode;
  late final FocusNode _passwordFocusNode;
  late final FocusNode _confirmPasswordFocusNode;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _confirmPasswordController = TextEditingController();
    _emailFocusNode = FocusNode();
    _passwordFocusNode = FocusNode();
    _confirmPasswordFocusNode = FocusNode();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
    _confirmPasswordFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isGuestUpgrade = context.watch<SessionCubit>().state.isAnonymousUser;

    return BlocListener<SessionCubit, SessionState>(
      listenWhen: (previous, current) =>
          previous.isAnonymousUser && !current.isAnonymousUser,
      listener: (context, state) {
        Navigator.of(context).pop(true);
      },
      child: AuthScaffold(
        appBarTitle: l10n.registerScreenTitle,
        children: [
          AuthHeader(
            title: isGuestUpgrade
                ? l10n.secureGuestAccountTitle
                : l10n.createAccountTitle,
            body: isGuestUpgrade
                ? l10n.secureGuestAccountBody
                : l10n.createAccountBody,
          ),
          const SizedBox(height: 24),
          BlocBuilder<RegisterCubit, RegisterState>(
            builder: (context, state) {
              final isLoading = state.isLoading;

              return AuthFormCard(
                children: [
                  AuthTextField(
                    key: const ValueKey('register-email'),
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
                    key: const ValueKey('register-password'),
                    controller: _passwordController,
                    focusNode: _passwordFocusNode,
                    label: l10n.passwordFieldLabel,
                    enabled: !isLoading,
                    keyboardType: TextInputType.visiblePassword,
                    autofillHints: const [AutofillHints.newPassword],
                    obscureText: true,
                    textInputAction: TextInputAction.next,
                    onSubmitted: (_) =>
                        _confirmPasswordFocusNode.requestFocus(),
                  ),
                  const SizedBox(height: 16),
                  AuthTextField(
                    controller: _confirmPasswordController,
                    focusNode: _confirmPasswordFocusNode,
                    label: l10n.confirmPasswordFieldLabel,
                    enabled: !isLoading,
                    keyboardType: TextInputType.visiblePassword,
                    autofillHints: const [AutofillHints.newPassword],
                    obscureText: true,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => _submit(context),
                  ),
                  if (state.errorKey != null) ...[
                    const SizedBox(height: 12),
                    AuthInlineError(
                      message: messageForErrorKey(l10n, state.errorKey),
                    ),
                    if (state.errorKey == 'email_already_registered') ...[
                      const SizedBox(height: 4),
                      const _LoginInsteadAction(),
                    ],
                  ],
                  const SizedBox(height: 20),
                  AuthPrimaryButton(
                    key: const ValueKey('register-submit'),
                    label: l10n.registerButtonLabel,
                    isLoading: isLoading,
                    onPressed: () => _submit(context),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  void _submit(BuildContext context) {
    FocusScope.of(context).unfocus();
    context.read<RegisterCubit>().register(
      email: _emailController.text,
      password: _passwordController.text,
    );
  }
}

class _LoginInsteadAction extends StatelessWidget {
  const _LoginInsteadAction();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.registerLoginInsteadHint,
          style: const TextStyle(color: Colors.grey, fontSize: 13, height: 1.4),
        ),
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton(
            onPressed: () => Navigator.of(context).push<void>(
              MaterialPageRoute<void>(builder: (_) => const LoginScreen()),
            ),
            style: TextButton.styleFrom(
              foregroundColor: authAccent,
              textStyle: const TextStyle(fontWeight: FontWeight.w600),
            ),
            child: Text(l10n.registerLoginInsteadButtonLabel),
          ),
        ),
      ],
    );
  }
}
