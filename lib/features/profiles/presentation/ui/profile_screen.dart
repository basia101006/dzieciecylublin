import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/developer/ui/developer_screen.dart';
import '../../../../app/locale/models/app_locale_option_model.dart';
import '../../../../app/locale/presentation/cubit/app_locale_cubit.dart';
import '../../../../app/paywall/presentation/paywall_presenter.dart';
import '../../../../app/profile/presentation/cubit/account_actions_cubit.dart';
import '../../../../app/profile/presentation/ui/delete_account_confirmation_screen.dart';
import '../../../../app/session/presentation/cubit/session_cubit.dart';
import '../../../../app/session/presentation/session_localizations.dart';
import '../../../../core/config/revenuecat_config.dart';
import '../../../../core/di/injection.dart';
import '../../../../features/notifications/models/notification_channel.dart';
import '../../../../features/notifications/presentation/cubit/notification_preferences_cubit.dart';
import '../../../../l10n/l10n.dart';
import '../../../../shared/error_messages.dart';
import '../../models/user_profile_model.dart';
import '../cubit/profile_cubit.dart';
import 'edit_profile_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AppLocaleCubit>.value(value: getIt<AppLocaleCubit>()),
        BlocProvider<SessionCubit>.value(value: getIt<SessionCubit>()),
        BlocProvider<ProfileCubit>.value(value: getIt<ProfileCubit>()),
        BlocProvider<AccountActionsCubit>(
          create: (_) => getIt<AccountActionsCubit>(),
        ),
        BlocProvider<NotificationPreferencesCubit>(
          create: (_) => getIt<NotificationPreferencesCubit>(),
        ),
      ],
      child: const _ProfileView(),
    );
  }
}

class _ProfileView extends StatefulWidget {
  const _ProfileView();

  @override
  State<_ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<_ProfileView> {
  @override
  Widget build(BuildContext context) {
    final session = context.watch<SessionCubit>().state;
    final firstName = session.sharedUserOrNull?.firstName ?? '';
    final l10n = context.l10n;

    return MultiBlocListener(
      listeners: [
        BlocListener<ProfileCubit, ProfileState>(
          listener: (context, state) {
            if (state.successKey == 'profile_saved') {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(l10n.profileSavedSnackbar)),
              );
              context.read<ProfileCubit>().clearFeedback();
            }
          },
        ),
        BlocListener<AccountActionsCubit, AccountActionsState>(
          listener: (context, state) async {
            if (state.successKey == 'pro_enabled') {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(l10n.proEnabledSnackbar)));
              context.read<AccountActionsCubit>().clearFeedback();
            }

            if (state.successKey == 'purchases_restored') {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(l10n.purchasesRestoredSnackbar)),
              );
              context.read<AccountActionsCubit>().clearFeedback();
            }

            final effect = state.effect;
            if (effect case AccountActionsEffectOpenPaywall()) {
              final result = await getIt<PaywallPresenter>().presentIfNeeded(
                context: context,
              );
              if (!context.mounted) return;
              switch (result) {
                case PaywallPresentationResult.purchased:
                case PaywallPresentationResult.restored:
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(l10n.proEnabledSnackbar)),
                  );
                case PaywallPresentationResult.error:
                  context.read<AccountActionsCubit>().setPaywallError(
                    'purchase_error',
                  );
                case PaywallPresentationResult.identityNotReady:
                  context.read<AccountActionsCubit>().setPaywallError(
                    'purchase_identity_not_ready',
                  );
                case PaywallPresentationResult.notPresented:
                case PaywallPresentationResult.cancelled:
                case PaywallPresentationResult.placeholderShown:
                  break;
              }
              context.read<AccountActionsCubit>().clearEffect();
            }
          },
        ),
      ],
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: Theme.of(context).colorScheme.surface,
            foregroundColor: Theme.of(context).colorScheme.onSurface,
            title: Text(
              l10n.profileTitle,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 520),
                  child: BlocBuilder<ProfileCubit, ProfileState>(
                    builder: (context, profileState) {
                      return BlocBuilder<
                        AccountActionsCubit,
                        AccountActionsState
                      >(
                        builder: (context, accountState) {
                          final isSavingName = profileState.isSaving;
                          final activeAccountAction = accountState.activeAction;
                          final isInteractionLocked =
                              isSavingName || activeAccountAction != null;
                          // Free-tier CTA gates on a RESOLVED `false` — the
                          // undetermined (`null`) window right after sign-in
                          // must show neither "Buy Pro" nor Pro-only UI.
                          final canBuyPro =
                              RevenueCatConfig.isEnabled &&
                              session.isProOrNull == false &&
                              session.userIdOrNull != null;
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              if (session.shouldShowProtectProBanner) ...[
                                const _ProtectProBanner(),
                                const SizedBox(height: 24),
                              ],
                              _ProfileHeader(
                                firstName: firstName,
                                profile: profileState.profile,
                                email: session.emailOrNull,
                                isEditEnabled:
                                    !profileState.isLoading &&
                                    !isInteractionLocked,
                                onEdit: () => Navigator.of(context).push<void>(
                                  MaterialPageRoute<void>(
                                    builder: (_) => const EditProfileScreen(),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 24),
                              if (profileState.errorKey != null) ...[
                                SelectableText(
                                  messageForErrorKey(
                                    l10n,
                                    profileState.errorKey,
                                  ),
                                  style: TextStyle(
                                    color: Theme.of(context).colorScheme.error,
                                  ),
                                ),
                                const SizedBox(height: 16),
                              ],
                              if (accountState.errorKey != null) ...[
                                const SizedBox(height: 16),
                                SelectableText(
                                  messageForErrorKey(
                                    l10n,
                                    accountState.errorKey,
                                  ),
                                  style: TextStyle(
                                    color: Theme.of(context).colorScheme.error,
                                  ),
                                ),
                              ],
                              const SizedBox(height: 24),
                              _ProfileSectionCard(
                                title: l10n.profileLanguageSectionTitle,
                                child: _AppLanguageDropdown(
                                  isEnabled: !isInteractionLocked,
                                ),
                              ),
                              const SizedBox(height: 16),
                              _ProfileSectionCard(
                                title: l10n.notificationsSettingsTitle,
                                child: _NotificationSettings(
                                  isEnabled: !isInteractionLocked,
                                ),
                              ),
                              const SizedBox(height: 32),
                              if (session.isAnonymousUser && canBuyPro) ...[
                                TextButton.icon(
                                  style: TextButton.styleFrom(
                                    minimumSize: const Size.fromHeight(56),
                                  ),
                                  onPressed: !isInteractionLocked
                                      ? () => context
                                            .read<AccountActionsCubit>()
                                            .requestProPurchase()
                                      : null,
                                  icon: const Icon(
                                    Icons.workspace_premium_outlined,
                                  ),
                                  label: Text(l10n.buyProButtonLabel),
                                ),
                                const SizedBox(height: 12),
                              ],
                              if (!session.isAnonymousUser) ...[
                                if (canBuyPro) ...[
                                  FilledButton.icon(
                                    style: FilledButton.styleFrom(
                                      minimumSize: const Size.fromHeight(60),
                                    ),
                                    onPressed: !isInteractionLocked
                                        ? () => context
                                              .read<AccountActionsCubit>()
                                              .requestProPurchase()
                                        : null,
                                    icon: const Icon(
                                      Icons.workspace_premium_outlined,
                                    ),
                                    label: Text(l10n.buyProButtonLabel),
                                  ),
                                  const SizedBox(height: 12),
                                ],
                                OutlinedButton(
                                  onPressed: !isInteractionLocked
                                      ? () => context
                                            .read<AccountActionsCubit>()
                                            .signOut()
                                      : null,
                                  child:
                                      activeAccountAction ==
                                          AccountAction.signOut
                                      ? const SizedBox(
                                          width: 20,
                                          height: 20,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                          ),
                                        )
                                      : Text(l10n.logoutButtonLabel),
                                ),
                                const SizedBox(height: 12),
                              ],
                              // Explicit restore mechanism (App Store
                              // Guideline 3.1.1) for users who reinstall and
                              // never open the paywall. Available to guests
                              // and registered users alike.
                              if (RevenueCatConfig.isEnabled) ...[
                                OutlinedButton.icon(
                                  onPressed: !isInteractionLocked
                                      ? () => context
                                            .read<AccountActionsCubit>()
                                            .restorePurchases(
                                              session.userIdOrNull,
                                            )
                                      : null,
                                  icon:
                                      activeAccountAction ==
                                          AccountAction.restorePurchases
                                      ? const SizedBox(
                                          width: 20,
                                          height: 20,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                          ),
                                        )
                                      : const Icon(Icons.restore),
                                  label: Text(l10n.restorePurchasesButtonLabel),
                                ),
                                const SizedBox(height: 12),
                              ],
                              const SizedBox(height: 8),
                              TextButton(
                                onPressed: !isInteractionLocked
                                    ? () => Navigator.of(context).push<void>(
                                        MaterialPageRoute<void>(
                                          builder: (_) =>
                                              const DeleteAccountConfirmationScreen(),
                                        ),
                                      )
                                    : null,
                                child: Text(l10n.deleteAccountButtonLabel),
                              ),
                              if (kDebugMode) ...[
                                const Divider(height: 48),
                                _ProfileSummary(session: session),
                                const SizedBox(height: 12),
                                OutlinedButton.icon(
                                  onPressed: !isInteractionLocked
                                      ? () => Navigator.of(context).push<void>(
                                          MaterialPageRoute<void>(
                                            builder: (_) =>
                                                const DeveloperScreen(),
                                          ),
                                        )
                                      : null,
                                  icon: const Icon(Icons.developer_mode),
                                  label: Text(l10n.developerToolsTitle),
                                ),
                              ],
                            ],
                          );
                        },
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
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader({
    required this.firstName,
    required this.profile,
    required this.email,
    required this.isEditEnabled,
    required this.onEdit,
  });

  final String firstName;
  final UserProfileModel? profile;
  final String? email;
  final bool isEditEnabled;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final lastName = profile?.lastName ?? '';
    final fullName = [
      firstName,
      lastName,
    ].where((part) => part.trim().isNotEmpty).join(' ');
    final avatar = _avatarText(
      firstName: firstName,
      lastName: lastName,
      emoji: profile?.avatarEmoji ?? '',
    );
    final notProvided = l10n.profileNotProvided;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Color(0x11000000),
            blurRadius: 16,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 40,
            backgroundColor: theme.colorScheme.primaryContainer,
            child: Text(avatar, style: const TextStyle(fontSize: 34)),
          ),
          const SizedBox(height: 12),
          Text(
            fullName.isEmpty ? notProvided : fullName,
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineSmall,
          ),
          const SizedBox(height: 16),
          _InfoRow(
            icon: Icons.email_outlined,
            label: l10n.emailFieldLabel,
            value: email ?? notProvided,
          ),
          _InfoRow(
            icon: Icons.phone_outlined,
            label: l10n.phoneFieldLabel,
            value: _orNotProvided(profile?.phone, notProvided),
          ),
          _InfoRow(
            icon: Icons.location_on_outlined,
            label: l10n.districtFieldLabel,
            value: _orNotProvided(profile?.district, notProvided),
          ),
          _InfoRow(
            icon: Icons.child_care_outlined,
            label: l10n.childrenFieldLabel,
            value: _orNotProvided(profile?.childrenInfo, notProvided),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: isEditEnabled ? onEdit : null,
            icon: const Icon(Icons.edit_outlined),
            label: Text(l10n.profileEditButtonLabel),
          ),
        ],
      ),
    );
  }

  String _orNotProvided(String? value, String fallback) {
    final trimmed = value?.trim() ?? '';
    return trimmed.isEmpty ? fallback : trimmed;
  }

  String _avatarText({
    required String firstName,
    required String lastName,
    required String emoji,
  }) {
    if (emoji.isNotEmpty) return emoji;

    final initials = [firstName, lastName]
        .where((part) => part.trim().isNotEmpty)
        .map((part) => part.trim()[0].toUpperCase())
        .join();

    return initials.isEmpty ? '👤' : initials;
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: theme.colorScheme.onSurfaceVariant),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                Text(value, style: theme.textTheme.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AppLanguageDropdown extends StatelessWidget {
  const _AppLanguageDropdown({required this.isEnabled});

  final bool isEnabled;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocBuilder<AppLocaleCubit, AppLocaleState>(
      builder: (context, state) {
        final isSelectionEnabled = isEnabled && !state.isSaving;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DropdownButtonFormField<AppLocaleOptionModel>(
              initialValue: state.selectedOption,
              decoration: InputDecoration(
                helperText: l10n.profileLanguageSectionDescription,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                labelStyle: TextStyle(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              items: [
                DropdownMenuItem(
                  value: AppLocaleOptionModel.system,
                  child: Text(l10n.languageOptionSystem),
                ),
                DropdownMenuItem(
                  value: AppLocaleOptionModel.polish,
                  child: Text(l10n.languageOptionPolish),
                ),
                DropdownMenuItem(
                  value: AppLocaleOptionModel.english,
                  child: Text(l10n.languageOptionEnglish),
                ),
              ],
              onChanged: isSelectionEnabled
                  ? (option) {
                      if (option == null) return;
                      context.read<AppLocaleCubit>().selectLocale(option);
                    }
                  : null,
            ),
            if (state.selectedOption == AppLocaleOptionModel.system) ...[
              const SizedBox(height: 4),
              Text(
                l10n.languageOptionSystemDescription,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
            if (state.errorKey != null) ...[
              const SizedBox(height: 8),
              SelectableText(
                messageForErrorKey(l10n, state.errorKey),
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
          ],
        );
      },
    );
  }
}

class _NotificationSettings extends StatelessWidget {
  const _NotificationSettings({required this.isEnabled});

  final bool isEnabled;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocBuilder<
      NotificationPreferencesCubit,
      NotificationPreferencesState
    >(
      builder: (context, state) {
        final canEdit = isEnabled && !state.isLoading && !state.isSaving;
        final cubit = context.read<NotificationPreferencesCubit>();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.notificationsSettingsDescription,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 12),
            _ChannelDropdown(
              label: l10n.notificationsMessagesLabel,
              value: state.preferences.messages,
              isEnabled: canEdit,
              onChanged: cubit.setMessages,
            ),
            const SizedBox(height: 12),
            _ChannelDropdown(
              label: l10n.notificationsListingsLabel,
              value: state.preferences.listings,
              isEnabled: canEdit,
              onChanged: cubit.setListings,
            ),
            const SizedBox(height: 12),
            _ChannelDropdown(
              label: l10n.notificationsWatchedLabel,
              value: state.preferences.watched,
              isEnabled: canEdit,
              onChanged: cubit.setWatched,
            ),
            const SizedBox(height: 12),
            _ChannelDropdown(
              label: l10n.notificationsReservationsLabel,
              value: state.preferences.reservations,
              isEnabled: canEdit,
              onChanged: cubit.setReservations,
            ),
            if (state.errorKey != null) ...[
              const SizedBox(height: 8),
              SelectableText(
                messageForErrorKey(l10n, state.errorKey!),
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
          ],
        );
      },
    );
  }
}

class _ChannelDropdown extends StatelessWidget {
  const _ChannelDropdown({
    required this.label,
    required this.value,
    required this.isEnabled,
    required this.onChanged,
  });

  final String label;
  final NotificationChannel value;
  final bool isEnabled;
  final ValueChanged<NotificationChannel> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return DropdownButtonFormField<NotificationChannel>(
      initialValue: value,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: Theme.of(context).colorScheme.primary),
        ),
      ),
      items: [
        DropdownMenuItem(
          value: NotificationChannel.inApp,
          child: Text(l10n.notificationChannelInApp),
        ),
        DropdownMenuItem(
          value: NotificationChannel.email,
          child: Text(l10n.notificationChannelEmail),
        ),
        DropdownMenuItem(
          value: NotificationChannel.both,
          child: Text(l10n.notificationChannelBoth),
        ),
        DropdownMenuItem(
          value: NotificationChannel.off,
          child: Text(l10n.notificationChannelOff),
        ),
      ],
      onChanged: isEnabled
          ? (channel) {
              if (channel == null) return;
              onChanged(channel);
            }
          : null,
    );
  }
}

class _ProfileSectionCard extends StatelessWidget {
  const _ProfileSectionCard({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(title, style: theme.textTheme.titleMedium),
            const SizedBox(height: 16),
            child,
          ],
        ),
      ),
    );
  }
}

class _ProfileSummary extends StatelessWidget {
  const _ProfileSummary({required this.session});

  final SessionState session;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.sessionDisplayName(session),
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 12),
            SelectableText(l10n.sessionUserId(session.userIdOrNull ?? '-')),
            const SizedBox(height: 8),
            SelectableText(l10n.sessionEmail(session.emailOrNull ?? '-')),
            const SizedBox(height: 8),
            SelectableText(
              l10n.sessionAccountType(context.accountTypeLabel(session)),
            ),
            const SizedBox(height: 8),
            SelectableText(
              l10n.sessionPro(
                context.optionalBooleanLabel(session.isProOrNull),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProtectProBanner extends StatelessWidget {
  const _ProtectProBanner();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colorScheme.errorContainer,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.protectProBannerTitle,
              style: theme.textTheme.titleMedium?.copyWith(
                color: theme.colorScheme.onErrorContainer,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.protectProBannerBody,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onErrorContainer,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
