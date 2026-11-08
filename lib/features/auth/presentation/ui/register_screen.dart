import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/session/presentation/cubit/session_cubit.dart';
import '../../../../core/di/injection.dart';
import '../../../../l10n/l10n.dart';
import '../../../../shared/error_messages.dart';
import '../cubit/register_cubit.dart';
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
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          appBar: AppBar(
            title: Text(l10n.registerScreenTitle),
            backgroundColor: Colors.transparent,
            elevation: 0,
            foregroundColor: Theme.of(context).colorScheme.onSurface,
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: BlocBuilder<RegisterCubit, RegisterState>(
                    builder: (context, state) {
                      final isLoading = state.isLoading;

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const SizedBox(height: 60),
                          _PandaHeader(),
                          const SizedBox(height: 32),
                          Text(
                            isGuestUpgrade
                                ? l10n.secureGuestAccountTitle
                                : l10n.createAccountTitle,
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            isGuestUpgrade
                                ? l10n.secureGuestAccountBody
                                : l10n.createAccountBody,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          const SizedBox(height: 24),
                          _CloudCategories(),
                          const SizedBox(height: 24),
                          TextField(
                            controller: _emailController,
                            focusNode: _emailFocusNode,
                            enabled: !isLoading,
                            keyboardType: TextInputType.emailAddress,
                            textCapitalization: TextCapitalization.none,
                            autofillHints: const [AutofillHints.email],
                            decoration: InputDecoration(
                              labelText: l10n.emailFieldLabel,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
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
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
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
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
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
                            if (state.errorKey ==
                                'email_already_registered') ...[
                              const SizedBox(height: 8),
                              const _LoginInsteadAction(),
                            ],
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
                                : Text(l10n.registerButtonLabel),
                          ),
                        ],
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
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton(
            onPressed: () => Navigator.of(context).push<void>(
              MaterialPageRoute<void>(builder: (_) => const LoginScreen()),
            ),
            child: Text(l10n.registerLoginInsteadButtonLabel),
          ),
        ),
      ],
    );
  }
}

/// Header with two pandas holding balloons
class _PandaHeader extends StatelessWidget {
  const _PandaHeader();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _PandaChild(
            size: 140,
            color: theme.colorScheme.primary,
            balloonColor: Color(0xFFFFC8A8),
          ),
          const SizedBox(width: 24),
          _PandaChild(
            size: 100,
            color: Color(0xFFFFB6C1),
            balloonColor: Color(0xFF81D4FA),
          ),
        ],
      ),
    );
  }
}

class _PandaChild extends StatelessWidget {
  const _PandaChild({
    required this.size,
    required this.color,
    required this.balloonColor,
  });

  final double size;
  final Color color;
  final Color balloonColor;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            _Balloon(color: balloonColor),
            const SizedBox(width: 8),
            _Balloon(color: Color(0xFFC8E6C9)),
            const SizedBox(width: 8),
            _Balloon(color: Color(0xFFFDE57B)),
          ],
        ),
      ],
    );
  }
}

class _Balloon extends StatelessWidget {
  const _Balloon({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

/// Clouds with categories around the pand a
class _CloudCategories extends StatelessWidget {
  const _CloudCategories();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final categories = [
      (label: l10n.homeCategorySalesPlatform, color: const Color(0xFF66BB6A)),
      (label: l10n.homeCategoryHealthcare, color: const Color(0xFF42A5F5)),
      (label: l10n.homeCategoryNannies, color: const Color(0xFFFB8C00)),
      (label: l10n.homeCategoryAttractions, color: const Color(0xFFAB47BC)),
      (label: l10n.homeCategoryExtracurricular, color: const Color(0xFF00BCD4)),
      (label: l10n.homeCategoryStationaryShops, color: const Color(0xFFFFC107)),
      (label: l10n.homeCategoryTutoring, color: const Color(0xFF7E57C2)),
      (label: l10n.homeCategoryChatter, color: const Color(0xFFFF5722)),
      (label: l10n.homeCategoryEvents, color: const Color(0xFF26A69A)),
      (label: l10n.homeCategoryEducation, color: const Color(0xFFEF9A9A)),
    ];

    return Center(
      child: Wrap(
        spacing: 8.0,
        runSpacing: 8.0,
        alignment: WrapAlignment.center,
        children: categories
            .map(
              (category) =>
                  _CategoryChip(label: category.label, color: category.color),
            )
            .toList(),
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.5)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
