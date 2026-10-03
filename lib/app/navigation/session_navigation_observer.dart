import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../session/presentation/cubit/session_cubit.dart';

/// True when the session identity changed: a different auth status kind
/// (signed in <-> signed out <-> session error), or both states authenticated
/// but for a DIFFERENT userId (e.g. a guest logging into an existing account).
///
/// A guest upgrade keeps the same userId (only `isAnonymous` flips), so it is
/// NOT an identity change — nothing may be popped or torn down for it.
/// `initial` transitions are ignored: the gate is still resolving the session
/// and there is nothing meaningful to clean up yet.
///
/// Pure and top-level so the navigation-reset rule is unit-testable; used as
/// `listenWhen` of [SessionNavigationObserver] and mirrored by the
/// `ValueKey(userId)` subtree teardown in AppGate.
bool sessionIdentityChanged(SessionState previous, SessionState current) {
  if (previous.isInitial || current.isInitial) return false;

  if (previous.isAuthenticated && current.isAuthenticated) {
    return previous.userIdOrNull != current.userIdOrNull;
  }

  // Different status kinds (unauthenticated / authenticated / error) mean the
  // root screen under the pushed stack is about to be swapped by AppGate.
  return previous.isAuthenticated != current.isAuthenticated ||
      previous.isUnauthenticated != current.isUnauthenticated;
}

class SessionNavigationObserver extends StatelessWidget {
  const SessionNavigationObserver({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return BlocListener<SessionCubit, SessionState>(
      // AppGate swaps the root screen, while this observer clears pushed
      // routes above it, so an identity change cannot leave screens of the
      // previous user (or auth flow) visible. Covers signed in/out AND
      // authenticated -> authenticated account switches, which previously
      // relied on a local listener inside LoginScreen.
      listenWhen: sessionIdentityChanged,
      listener: (context, state) {
        debugPrint(
          'ℹ️ [SessionNavigationObserver] Popping to root currentUserId=${state.userIdOrNull ?? "-"} authenticated=${state.isAuthenticated}',
        );
        Navigator.of(
          context,
          rootNavigator: true,
        ).popUntil((route) => route.isFirst);
      },
      child: child,
    );
  }
}
