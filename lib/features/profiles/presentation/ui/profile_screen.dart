import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/admin/presentation/cubit/admin_access_cubit.dart';
import '../../../../app/admin/ui/admin_broadcast_screen.dart';
import '../../../../app/developer/ui/developer_screen.dart';
import '../../../../app/profile/presentation/cubit/account_actions_cubit.dart';
import '../../../../app/profile/presentation/ui/delete_account_confirmation_screen.dart';
import '../../../../app/session/presentation/cubit/session_cubit.dart';
import '../../../../app/session/presentation/session_localizations.dart';
import '../../../../core/di/injection.dart';
import '../../../../l10n/l10n.dart';
import '../../../../shared/error_messages.dart';
import '../../../auth/presentation/ui/register_screen.dart';
import '../../../chat/presentation/cubit/support_contact_cubit.dart';
import '../../../chat/presentation/ui/chat_thread_screen.dart';
import '../../../listings/presentation/ui/offers_screen.dart';
import '../../../listings/presentation/ui/purchases_screen.dart';
import '../../../listings/presentation/ui/reservation_requests_screen.dart';
import '../../models/user_profile_model.dart';
import '../cubit/profile_cubit.dart';
import 'edit_profile_screen.dart';
import 'profile_help_screen.dart';
import 'profile_info_screen.dart';
import 'profile_privacy_screen.dart';
import 'profile_settings_screen.dart';
import 'profile_terms_screen.dart';
import 'widgets/profile_surface.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<SessionCubit>.value(value: getIt<SessionCubit>()),
        BlocProvider<ProfileCubit>.value(value: getIt<ProfileCubit>()),
        BlocProvider<AccountActionsCubit>(
          create: (_) => getIt<AccountActionsCubit>(),
        ),
        BlocProvider<AdminAccessCubit>(
          create: (_) => getIt<AdminAccessCubit>(),
        ),
        BlocProvider<SupportContactCubit>(
          create: (_) => getIt<SupportContactCubit>(),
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
  Future<void> _openBroadcast(BuildContext context) async {
    final sent = await Navigator.of(context).push<bool>(
      MaterialPageRoute<bool>(builder: (_) => const AdminBroadcastScreen()),
    );
    if (!context.mounted || sent != true) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(context.l10n.adminBroadcastSuccess)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final session = context.watch<SessionCubit>().state;
    final firstName = session.sharedUserOrNull?.firstName ?? '';
    final l10n = context.l10n;
    return BlocListener<ProfileCubit, ProfileState>(
      listener: (context, state) {
        if (state.successKey == 'profile_saved') {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.profileSavedSnackbar)),
          );
          context.read<ProfileCubit>().clearFeedback();
        }
      },
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          backgroundColor: profileBackground,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            foregroundColor: Colors.black87,
            elevation: 0,
            scrolledUnderElevation: 0,
            title: Text(l10n.profileTitle),
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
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
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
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
                              if (profileState.errorKey != null) ...[
                                const SizedBox(height: 16),
                                ProfileInlineError(
                                  message: messageForErrorKey(
                                    l10n,
                                    profileState.errorKey,
                                  ),
                                ),
                              ],
                              if (accountState.errorKey != null) ...[
                                const SizedBox(height: 16),
                                ProfileInlineError(
                                  message: messageForErrorKey(
                                    l10n,
                                    accountState.errorKey,
                                  ),
                                ),
                              ],
                              const SizedBox(height: 20),
                              _ProfileMenuCard(
                                isEnabled: !isInteractionLocked,
                                isAnonymousUser: session.isAnonymousUser,
                                activeAccountAction: activeAccountAction,
                              ),
                              BlocBuilder<AdminAccessCubit, AdminAccessState>(
                                builder: (context, adminState) {
                                  if (!adminState.isAdmin) {
                                    return const SizedBox.shrink();
                                  }
                                  return Padding(
                                    padding: const EdgeInsets.only(top: 16),
                                    child: ProfileActionButton(
                                      key: const ValueKey(
                                        'profile-admin-broadcast',
                                      ),
                                      label: l10n.profileAdminBroadcast,
                                      icon: Icons.campaign_outlined,
                                      tone: ProfileActionTone.secondary,
                                      onPressed: !isInteractionLocked
                                          ? () => _openBroadcast(context)
                                          : null,
                                    ),
                                  );
                                },
                              ),
                              const SizedBox(height: 24),
                              SizedBox(
                                height: 48,
                                child: TextButton(
                                  key: const ValueKey('profile-delete'),
                                  onPressed: !isInteractionLocked
                                      ? () => Navigator.of(context).push<void>(
                                          MaterialPageRoute<void>(
                                            builder: (_) =>
                                                const DeleteAccountConfirmationScreen(),
                                          ),
                                        )
                                      : null,
                                  style: TextButton.styleFrom(
                                    foregroundColor: Theme.of(
                                      context,
                                    ).colorScheme.error,
                                    textStyle: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  child: Text(l10n.deleteAccountButtonLabel),
                                ),
                              ),
                              if (kDebugMode) ...[
                                const Divider(height: 48),
                                _ProfileSummary(session: session),
                                const SizedBox(height: 12),
                                ProfileActionButton(
                                  label: l10n.developerToolsTitle,
                                  icon: Icons.developer_mode,
                                  tone: ProfileActionTone.secondary,
                                  onPressed: !isInteractionLocked
                                      ? () => Navigator.of(context).push<void>(
                                          MaterialPageRoute<void>(
                                            builder: (_) =>
                                                const DeveloperScreen(),
                                          ),
                                        )
                                      : null,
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

    return ProfileCard(
      child: Column(
        children: [
          CircleAvatar(
            radius: 44,
            backgroundColor: Colors.blue.shade50,
            child: avatar.isEmpty
                ? Icon(Icons.person, size: 42, color: Colors.blue.shade300)
                : Text(avatar, style: const TextStyle(fontSize: 38)),
          ),
          const SizedBox(height: 12),
          Text(
            fullName.isEmpty ? notProvided : fullName,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.black87,
              fontSize: 22,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            email ?? notProvided,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.grey, fontSize: 13),
          ),
          const SizedBox(height: 20),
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
          ProfileActionButton(
            key: const ValueKey('profile-edit'),
            label: l10n.profileEditButtonLabel,
            icon: Icons.edit_outlined,
            tone: ProfileActionTone.secondary,
            onPressed: isEditEnabled ? onEdit : null,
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

    return initials;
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
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: Colors.grey),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    color: Colors.black87,
                    fontSize: 14,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileMenuCard extends StatelessWidget {
  const _ProfileMenuCard({
    required this.isEnabled,
    required this.isAnonymousUser,
    required this.activeAccountAction,
  });

  final bool isEnabled;
  final bool isAnonymousUser;
  final AccountAction? activeAccountAction;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return ProfileCard(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        children: [
          // Guests have no email/password yet - this is the only entry point
          // to the account upgrade that keeps the same `user.id`.
          if (isAnonymousUser)
            _ProfileMenuTile(
              key: const ValueKey('profile-register'),
              icon: Icons.verified_user_outlined,
              label: l10n.secureGuestAccountTitle,
              isEnabled: isEnabled,
              onTap: () => Navigator.of(context).push<void>(
                MaterialPageRoute<void>(
                  builder: (_) => const RegisterScreen(),
                ),
              ),
            ),
          _ProfileMenuTile(
            key: const ValueKey('profile-purchases'),
            icon: Icons.shopping_bag_outlined,
            label: l10n.profilePurchases,
            isEnabled: isEnabled,
            onTap: () => Navigator.of(context).push<void>(
              MaterialPageRoute<void>(
                builder: (_) => const PurchasesScreen(),
              ),
            ),
          ),
          _ProfileMenuTile(
            key: const ValueKey('profile-offers'),
            icon: Icons.local_offer_outlined,
            label: l10n.profileOffers,
            isEnabled: isEnabled,
            onTap: () => Navigator.of(context).push<void>(
              MaterialPageRoute<void>(
                builder: (_) => const OffersScreen(),
              ),
            ),
          ),
          _ProfileMenuTile(
            key: const ValueKey('profile-reservation-requests'),
            icon: Icons.event_available_outlined,
            label: l10n.profileReservationRequests,
            isEnabled: isEnabled,
            onTap: () => Navigator.of(context).push<void>(
              MaterialPageRoute(
                builder: (_) => const ReservationRequestsScreen(),
              ),
            ),
          ),
          _ProfileMenuTile(
            key: const ValueKey('profile-settings'),
            icon: Icons.settings_outlined,
            label: l10n.profileSettings,
            isEnabled: isEnabled,
            onTap: () => Navigator.of(context).push<void>(
              MaterialPageRoute<void>(
                builder: (_) => const ProfileSettingsScreen(),
              ),
            ),
          ),
          _ProfileMenuTile(
            key: const ValueKey('profile-help'),
            icon: Icons.help_outline,
            label: l10n.profileHelp,
            isEnabled: isEnabled,
            onTap: () => Navigator.of(context).push<void>(
              MaterialPageRoute<void>(
                builder: (_) => const ProfileHelpScreen(),
              ),
            ),
          ),
          _ContactTile(isEnabled: isEnabled),
          _ProfileMenuTile(
            key: const ValueKey('profile-terms'),
            icon: Icons.description_outlined,
            label: l10n.profileTerms,
            isEnabled: isEnabled,
            onTap: () => Navigator.of(context).push<void>(
              MaterialPageRoute<void>(
                builder: (_) => const ProfileTermsScreen(),
              ),
            ),
          ),
          _ProfileMenuTile(
            key: const ValueKey('profile-privacy'),
            icon: Icons.privacy_tip_outlined,
            label: l10n.profilePrivacy,
            isEnabled: isEnabled,
            onTap: () => Navigator.of(context).push<void>(
              MaterialPageRoute<void>(
                builder: (_) => const ProfilePrivacyScreen(),
              ),
            ),
          ),
          _ProfileMenuTile(
            key: const ValueKey('profile-about'),
            icon: Icons.info_outline,
            label: l10n.profileAbout,
            isEnabled: isEnabled,
            onTap: () => Navigator.of(context).push<void>(
              MaterialPageRoute<void>(
                builder: (_) => ProfileInfoScreen(
                  title: l10n.profileAbout,
                  body:
                      '${l10n.profileAboutBody}\n\n${l10n.profileAboutAuthor}',
                ),
              ),
            ),
          ),
          if (!isAnonymousUser)
            _ProfileMenuTile(
              key: const ValueKey('profile-logout'),
              icon: Icons.logout,
              label: l10n.profileLogout,
              isEnabled: isEnabled,
              isBusy: activeAccountAction == AccountAction.signOut,
              showChevron: false,
              onTap: () => context.read<AccountActionsCubit>().signOut(),
            ),
        ],
      ),
    );
  }
}

class _ContactTile extends StatelessWidget {
  const _ContactTile({required this.isEnabled});

  final bool isEnabled;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocBuilder<SupportContactCubit, SupportContactState>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _ProfileMenuTile(
              key: const ValueKey('profile-contact'),
              icon: Icons.support_agent_outlined,
              label: l10n.profileContact,
              isEnabled: isEnabled && !state.isOpening,
              onTap: () => _open(context),
            ),
            if (state.errorKey != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(48, 0, 16, 8),
                child: SelectableText(
                  messageForErrorKey(l10n, state.errorKey),
                  style: TextStyle(
                    fontSize: 12,
                    color: Theme.of(context).colorScheme.error,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  Future<void> _open(BuildContext context) async {
    final navigator = Navigator.of(context);
    final result = await context.read<SupportContactCubit>().open();
    if (!context.mounted || result == null) return;

    await navigator.push(
      MaterialPageRoute<void>(
        builder: (_) => ChatThreadScreen(
          conversation: result.conversation,
          peerId: result.peerId,
        ),
      ),
    );
  }
}

class _ProfileMenuTile extends StatelessWidget {
  const _ProfileMenuTile({
    required this.icon,
    required this.label,
    required this.isEnabled,
    required this.onTap,
    this.isBusy = false,
    this.showChevron = true,
    super.key,
  });

  final IconData icon;
  final String label;
  final bool isEnabled;
  final VoidCallback onTap;
  final bool isBusy;
  final bool showChevron;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16),
        minVerticalPadding: 12,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, size: 20, color: profileAccent),
        ),
        title: Text(
          label,
          style: const TextStyle(
            color: Colors.black87,
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
        ),
        trailing: isBusy
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : showChevron
            ? const Icon(Icons.chevron_right, color: Colors.grey)
            : null,
        onTap: isEnabled ? onTap : null,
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

    return ProfileCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.sessionDisplayName(session),
            style: const TextStyle(
              color: Colors.black87,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          SelectableText(l10n.sessionUserId(session.userIdOrNull ?? '-')),
          const SizedBox(height: 8),
          SelectableText(l10n.sessionEmail(session.emailOrNull ?? '-')),
          const SizedBox(height: 8),
          SelectableText(
            l10n.sessionAccountType(context.accountTypeLabel(session)),
          ),
        ],
      ),
    );
  }
}
