import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/session/presentation/cubit/session_cubit.dart';
import '../../../../core/di/injection.dart';
import '../../../../l10n/l10n.dart';
import '../../../../shared/error_messages.dart';
import '../cubit/reset_password_cubit.dart';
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
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          appBar: AppBar(title: Text(l10n.resetPasswordScreenTitle)),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: BlocBuilder<ResetPasswordCubit, ResetPasswordState>(
                    builder: (context, state) {
                      final isLoading = state.isLoading;

                      return PopScope(
                        canPop: !isLoading,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            if (session.isAuthenticated &&
                                session.isAnonymousUser) ...[
                              const GuestPasswordResetWarning(),
                              const SizedBox(height: 24),
                            ],
                            Text(
                              l10n.resetPasswordTitle,
                              style: Theme.of(context).textTheme.headlineSmall,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              l10n.resetPasswordBody(widget.email),
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                            const SizedBox(height: 24),
                            TextField(
                              controller: _codeController,
                              focusNode: _codeFocusNode,
                              enabled: !isLoading,
                              keyboardType: TextInputType.text,
                              textCapitalization: TextCapitalization.none,
                              autofillHints: const [AutofillHints.oneTimeCode],
                              decoration: InputDecoration(
                                labelText: l10n.resetCodeFieldLabel,
                              ),
                              textInputAction: TextInputAction.next,
                              onSubmitted: (_) =>
                                  _passwordFocusNode.requestFocus(),
                            ),
                            const SizedBox(height: 16),
                            TextField(
                              controller: _passwordController,
                              focusNode: _passwordFocusNode,
                              enabled: !isLoading,
                              keyboardType: TextInputType.visiblePassword,
                              textCapitalization: TextCapitalization.none,
                              autofillHints: const [AutofillHints.newPassword],
                              obscureText: true,
                              decoration: InputDecoration(
                                labelText: l10n.passwordFieldLabel,
                              ),
                              textInputAction: TextInputAction.next,
                              onSubmitted: (_) =>
                                  _confirmPasswordFocusNode.requestFocus(),
                            ),
                            const SizedBox(height: 16),
                            TextField(
                              controller: _confirmPasswordController,
                              focusNode: _confirmPasswordFocusNode,
                              enabled: !isLoading,
                              keyboardType: TextInputType.visiblePassword,
                              textCapitalization: TextCapitalization.none,
                              autofillHints: const [AutofillHints.newPassword],
                              obscureText: true,
                              decoration: InputDecoration(
                                labelText: l10n.confirmPasswordFieldLabel,
                              ),
                              textInputAction: TextInputAction.done,
                              onSubmitted: (_) => _submit(context),
                            ),
                            if (state.errorKey != null) ...[
                              const SizedBox(height: 16),
                              SelectableText(
                                messageForErrorKey(l10n, state.errorKey),
                                style: TextStyle(
                                  color: Theme.of(context).colorScheme.error,
                                ),
                              ),
                            ],
                            const SizedBox(height: 24),
                            FilledButton(
                              onPressed: isLoading
                                  ? null
                                  : () => _submit(context),
                              child: isLoading
                                  ? const SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : Text(l10n.resetPasswordButtonLabel),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        ),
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
