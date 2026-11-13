import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection.dart';
import '../../../../features/profiles/models/shared_user_app_model.dart';
import '../../../../features/profiles/presentation/ui/widgets/profile_surface.dart';
import '../../../../l10n/l10n.dart';
import '../../../../shared/error_messages.dart';
import '../cubit/account_actions_cubit.dart';
import '../cubit/delete_account_preflight_cubit.dart';

class DeleteAccountConfirmationScreen extends StatelessWidget {
  const DeleteAccountConfirmationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<DeleteAccountPreflightCubit>(
          create: (_) => getIt<DeleteAccountPreflightCubit>(),
        ),
        BlocProvider<AccountActionsCubit>(
          create: (_) => getIt<AccountActionsCubit>(),
        ),
      ],
      child: const _ConfirmationView(),
    );
  }
}

class _ConfirmationView extends StatefulWidget {
  const _ConfirmationView();

  @override
  State<_ConfirmationView> createState() => _ConfirmationViewState();
}

class _ConfirmationViewState extends State<_ConfirmationView> {
  bool _checkboxChecked = false;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocListener<AccountActionsCubit, AccountActionsState>(
      listener: (context, state) {
        if (state.successKey == 'account_deleted') {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.deleteAccountSuccessSnackbar)),
          );
          Navigator.of(context).popUntil((route) => route.isFirst);
        }
      },
      child:
          BlocBuilder<DeleteAccountPreflightCubit, DeleteAccountPreflightState>(
            builder: (context, preflightState) {
              return switch (preflightState) {
                DeleteAccountPreflightLoading() => _LoadingScreen(
                  title: l10n.deleteAccountConfirmationTitle,
                ),
                // Do not silently present an empty apps list on failure. The
                // user still needs to know account deletion is global.
                DeleteAccountPreflightError(:final errorKey) => _DeleteContent(
                  otherApps: const [],
                  preflightErrorKey: errorKey,
                  checkboxChecked: _checkboxChecked,
                  onCheckboxChanged: (value) {
                    setState(() => _checkboxChecked = value ?? false);
                  },
                ),
                DeleteAccountPreflightLoaded(:final otherApps) =>
                  _DeleteContent(
                    otherApps: otherApps,
                    preflightErrorKey: null,
                    checkboxChecked: _checkboxChecked,
                    onCheckboxChanged: (value) {
                      setState(() => _checkboxChecked = value ?? false);
                    },
                  ),
              };
            },
          ),
    );
  }
}

class _LoadingScreen extends StatelessWidget {
  const _LoadingScreen({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: profileBackground,
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black87,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      body: const SafeArea(child: Center(child: CircularProgressIndicator())),
    );
  }
}

class _DeleteContent extends StatelessWidget {
  const _DeleteContent({
    required this.otherApps,
    required this.preflightErrorKey,
    required this.checkboxChecked,
    required this.onCheckboxChanged,
  });

  final List<SharedUserAppModel> otherApps;
  final String? preflightErrorKey;
  final bool checkboxChecked;
  final ValueChanged<bool?> onCheckboxChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final hasOtherApps = otherApps.isNotEmpty;
    final hasPreflightError = preflightErrorKey != null;
    final requiresAllAppsConfirmation = hasOtherApps || hasPreflightError;

    return ProfileContentScaffold(
      title: l10n.deleteAccountConfirmationTitle,
      children: [
        ProfileWarningCard(
          body: l10n.deleteAccountPermanentWarning,
          icon: Icons.delete_forever_outlined,
        ),
        if (hasPreflightError) ...[
          const SizedBox(height: 16),
          ProfileWarningCard(
            title: l10n.deleteAccountAppsCheckFailed,
            body: messageForErrorKey(l10n, preflightErrorKey!),
            selectable: true,
            icon: Icons.cloud_off_outlined,
          ),
        ],
        if (hasOtherApps) ...[
          const SizedBox(height: 16),
          _OtherAppsWarning(otherApps: otherApps),
        ],
        const SizedBox(height: 16),
        ProfileCard(
          padding: EdgeInsets.zero,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(profileCardRadius),
            child: CheckboxListTile(
              value: checkboxChecked,
              onChanged: onCheckboxChanged,
              controlAffinity: ListTileControlAffinity.leading,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 4,
              ),
              title: Text(
                requiresAllAppsConfirmation
                    ? l10n.deleteAccountCheckboxLabel
                    : l10n.deleteAccountCheckboxLabelSimple,
                style: const TextStyle(
                  color: Colors.black87,
                  fontSize: 14,
                  height: 1.4,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 24),
        BlocBuilder<AccountActionsCubit, AccountActionsState>(
          builder: (context, accountState) {
            final isDeleting =
                accountState.activeAction == AccountAction.deleteAccount;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ProfileActionButton(
                  label: l10n.deleteAccountConfirmButton,
                  tone: ProfileActionTone.destructive,
                  icon: Icons.delete_outline,
                  isLoading: isDeleting,
                  onPressed: checkboxChecked
                      ? () =>
                            context.read<AccountActionsCubit>().deleteAccount()
                      : null,
                ),
                if (accountState.errorKey != null) ...[
                  const SizedBox(height: 16),
                  ProfileInlineError(
                    message: messageForErrorKey(l10n, accountState.errorKey),
                  ),
                ],
              ],
            );
          },
        ),
      ],
    );
  }
}

class _OtherAppsWarning extends StatelessWidget {
  const _OtherAppsWarning({required this.otherApps});

  final List<SharedUserAppModel> otherApps;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return ProfileCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.deleteAccountOtherAppsWarning,
            style: const TextStyle(
              color: Colors.black87,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          ...otherApps.map((app) => _OtherAppRow(appName: app.appName)),
        ],
      ),
    );
  }
}

class _OtherAppRow extends StatelessWidget {
  const _OtherAppRow({required this.appName});

  final String appName;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          const Icon(Icons.apps, size: 18, color: Colors.grey),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              appName,
              style: const TextStyle(
                color: Colors.black87,
                fontSize: 14,
                height: 1.35,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
