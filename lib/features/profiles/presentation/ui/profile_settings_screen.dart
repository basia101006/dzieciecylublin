import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/locale/models/app_locale_option_model.dart';
import '../../../../app/locale/presentation/cubit/app_locale_cubit.dart';
import '../../../../core/di/injection.dart';
import '../../../../features/notifications/models/notification_channel.dart';
import '../../../../features/notifications/presentation/cubit/notification_preferences_cubit.dart';
import '../../../../l10n/l10n.dart';
import '../../../../shared/error_messages.dart';
import 'widgets/profile_section_card.dart';

class ProfileSettingsScreen extends StatelessWidget {
  const ProfileSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AppLocaleCubit>.value(value: getIt<AppLocaleCubit>()),
        BlocProvider<NotificationPreferencesCubit>(
          create: (_) => getIt<NotificationPreferencesCubit>(),
        ),
      ],
      child: const _ProfileSettingsView(),
    );
  }
}

class _ProfileSettingsView extends StatelessWidget {
  const _ProfileSettingsView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.profileSettings)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ProfileSectionCard(
                    title: l10n.profileLanguageSectionTitle,
                    child: const _AppLanguageDropdown(isEnabled: true),
                  ),
                  const SizedBox(height: 16),
                  ProfileSectionCard(
                    title: l10n.notificationsSettingsTitle,
                    child: const _NotificationSettings(isEnabled: true),
                  ),
                ],
              ),
            ),
          ),
        ),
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
