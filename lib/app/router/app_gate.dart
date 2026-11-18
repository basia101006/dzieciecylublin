import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/di/injection.dart';
import '../../features/auth/presentation/ui/welcome_screen.dart';
import '../../features/chat/presentation/ui/chat_screen.dart';
import '../../features/home/ui/home_screen.dart';
import '../../features/listings/models/listing_mode.dart';
import '../../features/listings/presentation/ui/my_listings_screen.dart';
import '../../features/listings/presentation/ui/sell_screen.dart';
import '../../features/onboarding/presentation/cubit/onboarding_cubit.dart';
import '../../features/onboarding/presentation/ui/onboarding_screen.dart';
import '../../features/profiles/presentation/ui/profile_screen.dart';
import '../../l10n/l10n.dart';
import '../../shared/error_messages.dart';
import '../notifications/presentation/cubit/notifications_cubit.dart';
import '../notifications/ui/notifications_screen.dart';
import '../session/presentation/cubit/session_cubit.dart';
import '../ui/shared_users_setup_required_screen.dart';

/// AppGate decyduje który ekran pokazać na podstawie stanu sesji.
class AppGate extends StatelessWidget {
  const AppGate({super.key});

  @override
  Widget build(BuildContext context) {
    // Onboarding is device-scoped and runs before the session check: a restored
    // guest session must not hide the first-launch slides.
    return BlocProvider<OnboardingCubit>(
      create: (_) => getIt<OnboardingCubit>(),
      child: BlocBuilder<OnboardingCubit, OnboardingState>(
        builder: (context, onboarding) {
          if (onboarding.isLoading) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          if (onboarding.errorKey != null) {
            return _SessionErrorScreen(
              errorKey: onboarding.errorKey!,
              onRetry: () => context.read<OnboardingCubit>().retry(),
            );
          }

          if (!onboarding.isCompleted) {
            return const OnboardingScreen();
          }

          return BlocBuilder<SessionCubit, SessionState>(
            builder: (context, session) {
              if (session.isInitial) {
                return const Scaffold(
                  body: Center(child: CircularProgressIndicator()),
                );
              }

              if (session.isUnauthenticated) {
                return const WelcomeScreen();
              }

              if (session.errorKeyOrNull != null) {
                if (session.errorKeyOrNull == 'shared_users_setup_required') {
                  return const SharedUsersSetupRequiredScreen();
                }

                return _SessionErrorScreen(
                  errorKey: session.errorKeyOrNull!,
                  onRetry: () => context.read<SessionCubit>().refresh(),
                );
              }

              // ValueKey(userId): switching to a DIFFERENT account swaps the
              // key, so Flutter tears down the whole Home subtree and every
              // per-screen cubit/cache of the previous user dies naturally. A
              // guest upgrade keeps the same userId => same key => nothing is
              // torn down and the user stays exactly where they were.
              return KeyedSubtree(
                key: ValueKey(session.userIdOrNull),
                child: HomeScreen(
                  onOpenSales: () => _pushScreen(context, const _SalesScreen()),
                  onOpenGive: () => _pushScreen(
                    context,
                    const _SalesScreen(mode: ListingMode.give),
                  ),
                  onOpenBuy: () => _pushScreen(
                    context,
                    const _SalesScreen(mode: ListingMode.buy),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

/// Wraps the sales screen so the app layer can feed it the global unread
/// notification count without the listings feature importing notifications.
class _SalesScreen extends StatelessWidget {
  const _SalesScreen({this.mode = ListingMode.sell});

  final ListingMode mode;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotificationsCubit, NotificationsState>(
      builder: (context, notifications) {
        return SellScreen(
          mode: mode,
          unreadNotifications: notifications.unreadCount,
          onOpenNotifications: () =>
              _pushScreen(context, const NotificationsScreen()),
          onOpenProfile: () => _pushScreen(context, const ProfileScreen()),
          onOpenChat: () => _pushScreen(context, const ChatScreen()),
          onOpenMyListings: () =>
              _pushScreen(context, const MyListingsScreen()),
        );
      },
    );
  }
}

/// Pushes a feature screen on the root navigator so it covers the whole app.
void _pushScreen(BuildContext context, Widget screen) {
  Navigator.of(
    context,
    rootNavigator: true,
  ).push<void>(MaterialPageRoute<void>(builder: (_) => screen));
}

class _SessionErrorScreen extends StatelessWidget {
  const _SessionErrorScreen({required this.errorKey, required this.onRetry});

  final String errorKey;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    l10n.sessionErrorTitle,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 16),
                  SelectableText(
                    messageForErrorKey(l10n, errorKey),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  FilledButton(
                    onPressed: onRetry,
                    child: Text(l10n.retryButtonLabel),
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
