import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/session/presentation/cubit/session_cubit.dart';
import '../../../../core/di/injection.dart';
import '../../../../l10n/l10n.dart';
import '../../../../shared/error_messages.dart';
import '../cubit/reset_password_cubit.dart';
import '../widgets/auth_form.dart';
import '../widgets/auth_scaffold.dart';
import '../widgets/guest_password_reset_warning.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({required this.email, super.key});

  final String email;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<SessionCubit>.value(value: getIt<SessionCubit>()),
        BlocProvider<ResetPasswordCubit>(
          create: (_) => getIt<ResetPasswordCubit>(),
        ),
      ],
      child: _ResetPasswordView(email: email),
    );
  }
}

class _ResetPasswordView extends StatefulWidget {
  const _ResetPasswordView({required this.email});

  final String email;

  @override
  State<_ResetPasswordView> createState() => _ResetPasswordViewState();
}

class _ResetPasswordViewState extends State<_ResetPasswordView> {
  late final TextEditingController _codeController;
  late final TextEditingController _passwordController;
  late final TextEditingController _confirmPasswordController;
  late final FocusNode _codeFocusNode;
  late final FocusNode _passwordFocusNode;
  late final FocusNode _confirmPasswordFocusNode;

  @override
  void initState() {
    super.initState();
    _codeController = TextEditingController();
    _passwordController = TextEditingController();
    _confirmPasswordController = TextEditingController();
    _codeFocusNode = FocusNode();
    _passwordFocusNode = FocusNode();
    _confirmPasswordFocusNode = FocusNode();
  }

  @override
  void dispose() {
    _codeController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _codeFocusNode.dispose();
    _passwordFocusNode.dispose();
    _confirmPasswordFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final session = context.watch<SessionCubit>().state;
    final l10n = context.l10n;

    return BlocListener<ResetPasswordCubit, ResetPasswordState>(
      listener: (context, state) {
        if (state.successKey != 'password_reset_completed') return;

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.passwordResetSuccessSnackbar)),
        );
        context.read<ResetPasswordCubit>().clearFeedback();
      },
      child: BlocBuilder<ResetPasswordCubit, ResetPasswordState>(
        builder: (context, state) {
          final isLoading = state.isLoading;

          return PopScope(
            canPop: !isLoading,
            child: AuthScaffold(
              appBarTitle: l10n.resetPasswordScreenTitle,
              children: [
                if (session.isAuthenticated && session.isAnonymousUser) ...[
                  const GuestPasswordResetWarning(),
                  const SizedBox(height: 24),
                ],
                AuthHeader(
                  title: l10n.resetPasswordTitle,
                  body: l10n.resetPasswordBody(widget.email),
                ),
                const SizedBox(height: 24),
                AuthFormCard(
                  children: [
                    AuthTextField(
                      controller: _codeController,
                      focusNode: _codeFocusNode,
                      label: l10n.resetCodeFieldLabel,
                      enabled: !isLoading,
                      keyboardType: TextInputType.text,
                      autofillHints: const [AutofillHints.oneTimeCode],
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
                    ],
                    const SizedBox(height: 20),
                    AuthPrimaryButton(
                      label: l10n.resetPasswordButtonLabel,
                      isLoading: isLoading,
                      onPressed: () => _submit(context),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _submit(BuildContext context) {
    FocusScope.of(context).unfocus();
    context.read<ResetPasswordCubit>().resetPassword(
      email: widget.email,
      code: _codeController.text,
      newPassword: _passwordController.text,
      confirmPassword: _confirmPasswordController.text,
    );
  }
}
