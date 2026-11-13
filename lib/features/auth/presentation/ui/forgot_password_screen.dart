import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/session/presentation/cubit/session_cubit.dart';
import '../../../../core/di/injection.dart';
import '../../../../l10n/l10n.dart';
import '../../../../shared/error_messages.dart';
import '../cubit/forgot_password_cubit.dart';
import '../widgets/auth_form.dart';
import '../widgets/auth_scaffold.dart';
import '../widgets/guest_password_reset_warning.dart';
import 'reset_password_screen.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<SessionCubit>.value(value: getIt<SessionCubit>()),
        BlocProvider<ForgotPasswordCubit>(
          create: (_) => getIt<ForgotPasswordCubit>(),
        ),
      ],
      child: const _ForgotPasswordView(),
    );
  }
}

class _ForgotPasswordView extends StatefulWidget {
  const _ForgotPasswordView();

  @override
  State<_ForgotPasswordView> createState() => _ForgotPasswordViewState();
}

class _ForgotPasswordViewState extends State<_ForgotPasswordView> {
  late final TextEditingController _emailController;
  late final FocusNode _emailFocusNode;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _emailFocusNode = FocusNode();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _emailFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final session = context.watch<SessionCubit>().state;
    final l10n = context.l10n;

    return BlocListener<ForgotPasswordCubit, ForgotPasswordState>(
      listener: (context, state) {
        if (state.successKey != 'password_reset_code_sent') return;

        context.read<ForgotPasswordCubit>().clearFeedback();
        Navigator.of(context).push<void>(
          MaterialPageRoute<void>(
            builder: (_) => ResetPasswordScreen(
              email: state.submittedEmail ?? _emailController.text.trim(),
            ),
          ),
        );
      },
      child: AuthScaffold(
        appBarTitle: l10n.forgotPasswordScreenTitle,
        children: [
          if (session.isAuthenticated && session.isAnonymousUser) ...[
            const GuestPasswordResetWarning(),
            const SizedBox(height: 24),
          ],
          AuthHeader(
            title: l10n.forgotPasswordTitle,
            body: l10n.forgotPasswordBody,
          ),
          const SizedBox(height: 24),
          BlocBuilder<ForgotPasswordCubit, ForgotPasswordState>(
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
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => _submit(context),
                  ),
                  if (state.errorKey != null) ...[
                    const SizedBox(height: 12),
                    AuthInlineError(
                      message: messageForErrorKey(l10n, state.errorKey),
                    ),
                  ],
                  const SizedBox(height: 20),
                  AuthPrimaryButton(
                    label: l10n.sendResetCodeButtonLabel,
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
    context.read<ForgotPasswordCubit>().sendCode(email: _emailController.text);
  }
}
