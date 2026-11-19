import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

import '../features/connectivity/presentation/cubit/connectivity_cubit.dart';
import '../features/connectivity/presentation/widgets/connectivity_banner.dart';
import '../l10n/l10n.dart';
import 'locale/presentation/cubit/app_locale_cubit.dart';
import 'navigation/session_navigation_observer.dart';
import 'notifications/presentation/cubit/notifications_cubit.dart';
import 'router/app_gate.dart';
import 'session/presentation/cubit/session_cubit.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    // ConnectivityCubit is provided above MaterialApp so every screen in the
    // app can read the current connectivity state and the ConnectivityBanner
    // (placed inside MaterialApp) can show/hide the offline strip.
    return MultiBlocProvider(
      providers: [
        BlocProvider<AppLocaleCubit>.value(value: GetIt.I<AppLocaleCubit>()),
        BlocProvider<ConnectivityCubit>.value(
          value: GetIt.I<ConnectivityCubit>(),
        ),
        // Global and session-scoped: starts listening for new messages and
        // matched listings as soon as the app boots.
        BlocProvider<NotificationsCubit>.value(
          value: GetIt.I<NotificationsCubit>(),
        ),
      ],
      child: BlocBuilder<AppLocaleCubit, AppLocaleState>(
        builder: (context, state) {
          return MaterialApp(
            onGenerateTitle: (context) => context.l10n.appName,
            debugShowCheckedModeBanner: false,
            locale: state.localeOrNull,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(
                seedColor: const Color(0xFF2196F3),
              ),
              useMaterial3: true,
              appBarTheme: const AppBarTheme(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black87,
                elevation: 0,
                centerTitle: false,
                titleTextStyle: TextStyle(
                  color: Colors.black87,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              bottomNavigationBarTheme: const BottomNavigationBarThemeData(
                type: BottomNavigationBarType.fixed,
                selectedItemColor: Color(0xFF2196F3),
                unselectedItemColor: Colors.grey,
              ),
            ),
            // ConnectivityBanner sits between MaterialApp and the shell.
            // It shows a red strip at the top when offline and hides it
            // when the connection is restored. Does not block interaction.
            home: const ConnectivityBanner(child: _AppShell()),
          );
        },
      ),
    );
  }
}

class _AppShell extends StatelessWidget {
  const _AppShell();

  @override
  Widget build(BuildContext context) {
    return BlocProvider<SessionCubit>.value(
      value: GetIt.I<SessionCubit>(),
      // After a successful purchase or restore, the paywall may close
      // while the user is still on a Pro-only route. Once the session
      // flips to Pro, clear pushed routes so the user lands back on Home.
      child: BlocListener<SessionCubit, SessionState>(
        listenWhen: (previous, current) {
          if (!previous.isAuthenticated || !current.isAuthenticated) {
            return false;
          }

          return !previous.isProUser && current.isProUser;
        },
        listener: (context, state) async {
          // Let the paywall finish its own route dismissal first.
          await WidgetsBinding.instance.endOfFrame;
          if (!context.mounted) return;

          Navigator.of(
            context,
            rootNavigator: true,
          ).popUntil((route) => route.isFirst);
        },
        child: const SessionNavigationObserver(child: AppGate()),
      ),
    );
  }
}
