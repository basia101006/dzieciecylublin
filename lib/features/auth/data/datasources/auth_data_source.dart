import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:rxdart/rxdart.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class AuthDataSource {
  Stream<Map<String, dynamic>?> watchPrincipal();

  Map<String, dynamic>? get currentPrincipal;

  Future<void> sendPasswordResetCode({required String email});

  Future<void> resetPasswordWithOtp({
    required String email,
    required String code,
    required String newPassword,
  });

  Future<void> signInAnonymously();

  Future<void> signInWithEmail({
    required String email,
    required String password,
  });

  Future<void> signUpWithEmail({
    required String email,
    required String password,
  });

  Future<void> upgradeAnonymousWithEmail({
    required String email,
    required String password,
  });

  Future<void> deleteAccount();

  Future<void> signOut();
}

class SupabaseAuthDataSource implements AuthDataSource {
  SupabaseAuthDataSource(this._supabaseClient);

  final SupabaseClient _supabaseClient;
  final PublishSubject<Map<String, dynamic>?> _manualPrincipalEvents =
      PublishSubject<Map<String, dynamic>?>();
  bool _suspendAuthStateEvents = false;

  @override
  Stream<Map<String, dynamic>?> watchPrincipal() {
    final initialSession = _supabaseClient.auth.currentSession;
    final initialPrincipal = _mapUser(_supabaseClient.auth.currentUser);
    debugPrint(
      'ℹ️ [AuthDataSource] watchPrincipal subscribed '
      'initial=${_describeAuthSnapshot(initialPrincipal, initialSession)}',
    );

    return Rx.merge<Map<String, dynamic>?>([
      _supabaseClient.auth.onAuthStateChange
          .where((_) => !_suspendAuthStateEvents)
          .map((authState) {
            final principal = _mapUser(authState.session?.user);
            debugPrint(
              'ℹ️ [AuthDataSource] auth event=${authState.event} '
              'principal=${_describeAuthSnapshot(principal, authState.session)}',
            );
            return principal;
          }),
      _manualPrincipalEvents,
    ]).startWith(initialPrincipal);
  }

  @override
  Map<String, dynamic>? get currentPrincipal =>
      _mapUser(_supabaseClient.auth.currentUser);

  @override
  Future<void> sendPasswordResetCode({required String email}) async {
    debugPrint(
      'ℹ️ [AuthDataSource] sendPasswordResetCode started email=$email',
    );
    await _supabaseClient.auth.resetPasswordForEmail(email);
    debugPrint(
      '✅ [AuthDataSource] sendPasswordResetCode succeeded email=$email',
    );
  }

  /// Verifies the recovery OTP and sets the new password as one atomic
  /// operation. Auth state events stay suspended for the whole operation so
  /// the app never observes the intermediate recovery session; only the final
  /// principal is emitted manually at the end.
  @override
  Future<void> resetPasswordWithOtp({
    required String email,
    required String code,
    required String newPassword,
  }) async {
    debugPrint('ℹ️ [AuthDataSource] resetPasswordWithOtp started email=$email');
    _suspendAuthStateEvents = true;
    var shouldEmitPrincipal = false;
    // When the updateUser step fails the app must end signed out, so the final
    // emission is forced to null instead of re-reading currentUser (which could
    // still resolve to the recovered principal if sign-out did not fully clear
    // the local session).
    var forceSignedOutEmission = false;

    try {
      final response = await _supabaseClient.auth.verifyOTP(
        email: email,
        token: code,
        type: OtpType.recovery,
      );

      if (response.session == null &&
          _supabaseClient.auth.currentSession == null) {
        throw StateError('password_reset_session_missing');
      }

      // verifyOTP replaced the previous (possibly anonymous) session with the
      // recovery session, so the final principal must be emitted from here on.
      shouldEmitPrincipal = true;

      try {
        await _supabaseClient.auth.updateUser(
          UserAttributes(password: newPassword),
        );
      } catch (error) {
        // Never leave a half-completed recovery session behind: the user
        // still cannot log in with a new password, yet the session already
        // points at the recovered account. Sign out so the app lands in a
        // predictable signed-out state instead.
        debugPrint(
          '❌ [AuthDataSource] resetPasswordWithOtp updateUser error: $error',
        );
        // The recovery principal must never leak, even if sign-out itself
        // fails: force the final emission to null on this path.
        forceSignedOutEmission = true;
        await _signOutForceLocal();
        rethrow;
      }

      debugPrint(
        '✅ [AuthDataSource] resetPasswordWithOtp succeeded email=$email',
      );
    } finally {
      _suspendAuthStateEvents = false;

      if (shouldEmitPrincipal) {
        // Fire-and-forget on purpose: the emission is deferred past the
        // current frame so it lands after _suspendAuthStateEvents is lifted;
        // awaiting it here would defeat the deferral.
        final emitNull = forceSignedOutEmission;
        unawaited(
          Future<void>.microtask(() {
            _manualPrincipalEvents.add(
              emitNull ? null : _mapUser(_supabaseClient.auth.currentUser),
            );
          }),
        );
      }
    }
  }

  @override
  Future<void> signInAnonymously() async {
    debugPrint('ℹ️ [AuthDataSource] signInAnonymously started');
    await _supabaseClient.auth.signInAnonymously();
    debugPrint('✅ [AuthDataSource] signInAnonymously succeeded');
  }

  @override
  Future<void> signInWithEmail({
    required String email,
    required String password,
  }) async {
    debugPrint('ℹ️ [AuthDataSource] signInWithEmail started email=$email');
    await _supabaseClient.auth.signInWithPassword(
      email: email,
      password: password,
    );
    debugPrint('✅ [AuthDataSource] signInWithEmail succeeded email=$email');
  }

  /// Creates a brand-new account straight from the signed-out login flow.
  /// Guest upgrades use [upgradeAnonymousWithEmail] instead so their data is
  /// kept. A missing session means the project requires e-mail confirmation;
  /// the app has no confirmation screen, so surface that as an error.
  @override
  Future<void> signUpWithEmail({
    required String email,
    required String password,
  }) async {
    debugPrint('🔵 [AuthDataSource] signUpWithEmail started email=$email');
    final response = await _supabaseClient.auth.signUp(
      email: email,
      password: password,
    );

    if (response.session == null &&
        _supabaseClient.auth.currentSession == null) {
      throw StateError('email_confirmation_required');
    }

    await _sendWelcomeEmail();
    debugPrint('✅ [AuthDataSource] signUpWithEmail succeeded email=$email');
  }

  /// Best effort: the account already exists, so a mail outage must not fail
  /// registration. The edge function reads the recipient from the session and
  /// keeps its own provider credentials, so no address is sent from here.
  Future<void> _sendWelcomeEmail() async {
    try {
      await _supabaseClient.functions.invoke('send-welcome-email');
    } catch (error) {
      debugPrint('❌ [AuthDataSource] sendWelcomeEmail error: $error');
    }
  }

  @override
  Future<void> upgradeAnonymousWithEmail({
    required String email,
    required String password,
  }) async {
    debugPrint(
      'ℹ️ [AuthDataSource] upgradeAnonymousWithEmail started email=$email',
    );
    await _supabaseClient.auth.updateUser(
      UserAttributes(email: email, password: password),
    );
    debugPrint(
      '✅ [AuthDataSource] upgradeAnonymousWithEmail succeeded email=$email',
    );
  }

  @override
  Future<void> deleteAccount() async {
    debugPrint('ℹ️ [AuthDataSource] deleteAccount started');

    try {
      final response = await _supabaseClient.functions.invoke('delete-account');
      debugPrint(
        '✅ [AuthDataSource] deleteAccount succeeded status=${response.status}',
      );
    } on FunctionException catch (error) {
      debugPrint('❌ [AuthDataSource] deleteAccount error: $error');

      if (error.status == 404) {
        throw StateError('delete_account_setup_required');
      }

      if (error.details is Map &&
          (error.details as Map)['error'] == 'delete_account_failed') {
        throw StateError('delete_account_failed');
      }

      throw StateError('delete_account_failed');
    }
  }

  @override
  Future<void> signOut() async {
    debugPrint('ℹ️ [AuthDataSource] signOut started');
    await _supabaseClient.auth.signOut();
    debugPrint('✅ [AuthDataSource] signOut succeeded');
  }

  /// Signs out and, if the default sign-out throws (e.g. the network call to
  /// revoke the session fails), falls back to a local-scope sign-out so the
  /// local session is force-cleared. Both failures are swallowed: the caller
  /// already forces a signed-out emission, so a stale local session must never
  /// surface as a recovered principal.
  Future<void> _signOutForceLocal() async {
    try {
      await _supabaseClient.auth.signOut();
    } catch (error) {
      debugPrint(
        '❌ [AuthDataSource] signOut failed, forcing local-scope sign-out: '
        '$error',
      );
      try {
        await _supabaseClient.auth.signOut(scope: SignOutScope.local);
      } catch (localError) {
        debugPrint(
          '❌ [AuthDataSource] local-scope sign-out also failed: $localError',
        );
      }
    }
  }

  Map<String, dynamic>? _mapUser(User? user) {
    if (user == null) return null;

    return {
      'user_id': user.id,
      'email': user.email,
      'is_anonymous': user.isAnonymous,
    };
  }

  String _describeRawPrincipal(Map<String, dynamic>? rawPrincipal) {
    if (rawPrincipal == null) return 'none';

    return 'userId=${rawPrincipal['user_id']} email=${rawPrincipal['email'] ?? "-"} anonymous=${rawPrincipal['is_anonymous'] ?? false}';
  }

  String _describeAuthSnapshot(
    Map<String, dynamic>? rawPrincipal,
    Session? session,
  ) {
    final expiresAt = session?.expiresAt;
    final expiresAtDateTime = expiresAt == null
        ? null
        : DateTime.fromMillisecondsSinceEpoch(expiresAt * 1000);
    final secondsUntilExpiry = expiresAtDateTime?.difference(DateTime.now());
    final token = session?.accessToken;
    final tokenTail = token == null || token.isEmpty
        ? '-'
        : token.substring(token.length > 8 ? token.length - 8 : 0);

    return '${_describeRawPrincipal(rawPrincipal)} '
        'expiresAt=${expiresAtDateTime?.toIso8601String() ?? "-"} '
        'secondsUntilExpiry=${secondsUntilExpiry?.inSeconds ?? "-"} '
        'isExpired=${session?.isExpired ?? false} '
        'tokenTail=$tokenTail';
  }
}

class PreviewAuthDataSource implements AuthDataSource {
  PreviewAuthDataSource();

  static const _guestUserId = 'preview-guest-user';

  // Preview starts signed out, mirroring a real first launch without a
  // persisted session: the app opens on the auth screen and the guest preview
  // user is only created after "Continue as guest".
  final BehaviorSubject<Map<String, dynamic>?> _principalController =
      BehaviorSubject<Map<String, dynamic>?>.seeded(null);

  static Map<String, dynamic> get _guestPrincipal => {
    'user_id': _guestUserId,
    'email': null,
    'is_anonymous': true,
  };

  @override
  Stream<Map<String, dynamic>?> watchPrincipal() {
    debugPrint(
      'ℹ️ [PreviewAuthDataSource] watchPrincipal subscribed '
      'initial=${_describeRawPrincipal(currentPrincipal)}',
    );
    return _principalController.stream.distinct(_samePrincipal);
  }

  @override
  Map<String, dynamic>? get currentPrincipal => _principalController.value;

  @override
  Future<void> sendPasswordResetCode({required String email}) async {
    debugPrint(
      'ℹ️ [PreviewAuthDataSource] sendPasswordResetCode no-op email=$email',
    );
  }

  @override
  Future<void> resetPasswordWithOtp({
    required String email,
    required String code,
    required String newPassword,
  }) async {
    debugPrint(
      'ℹ️ [PreviewAuthDataSource] resetPasswordWithOtp no-op email=$email',
    );
  }

  @override
  Future<void> signInAnonymously() async {
    debugPrint('ℹ️ [PreviewAuthDataSource] signInAnonymously started');
    _setPrincipal(_guestPrincipal);
    debugPrint('✅ [PreviewAuthDataSource] signInAnonymously succeeded');
  }

  @override
  Future<void> signInWithEmail({
    required String email,
    required String password,
  }) async {
    debugPrint(
      'ℹ️ [PreviewAuthDataSource] signInWithEmail started email=$email',
    );
    _setPrincipal({
      'user_id': 'preview-email-user',
      'email': email,
      'is_anonymous': false,
    });
    debugPrint('✅ [PreviewAuthDataSource] signInWithEmail succeeded');
  }

  @override
  Future<void> signUpWithEmail({
    required String email,
    required String password,
  }) async {
    debugPrint(
      '🔵 [PreviewAuthDataSource] signUpWithEmail started email=$email',
    );
    _setPrincipal({
      'user_id': 'preview-registered-user',
      'email': email,
      'is_anonymous': false,
    });
    debugPrint('✅ [PreviewAuthDataSource] signUpWithEmail succeeded');
  }

  @override
  Future<void> upgradeAnonymousWithEmail({
    required String email,
    required String password,
  }) async {
    debugPrint(
      'ℹ️ [PreviewAuthDataSource] upgradeAnonymousWithEmail started email=$email',
    );
    _setPrincipal({
      'user_id': currentPrincipal?['user_id'] as String? ?? _guestUserId,
      'email': email,
      'is_anonymous': false,
    });
    debugPrint('✅ [PreviewAuthDataSource] upgradeAnonymousWithEmail succeeded');
  }

  @override
  Future<void> deleteAccount() async {
    debugPrint('ℹ️ [PreviewAuthDataSource] deleteAccount started');
    _setPrincipal(null);
    debugPrint('✅ [PreviewAuthDataSource] deleteAccount succeeded');
  }

  @override
  Future<void> signOut() async {
    debugPrint('ℹ️ [PreviewAuthDataSource] signOut started');
    _setPrincipal(null);
    debugPrint('✅ [PreviewAuthDataSource] signOut succeeded');
  }

  void _setPrincipal(Map<String, dynamic>? principal) {
    _principalController.add(principal);
  }

  bool _samePrincipal(
    Map<String, dynamic>? previous,
    Map<String, dynamic>? next,
  ) {
    return previous?['user_id'] == next?['user_id'] &&
        previous?['email'] == next?['email'] &&
        previous?['is_anonymous'] == next?['is_anonymous'];
  }

  String _describeRawPrincipal(Map<String, dynamic>? rawPrincipal) {
    if (rawPrincipal == null) return 'none';

    return 'userId=${rawPrincipal['user_id']} email=${rawPrincipal['email'] ?? "-"} anonymous=${rawPrincipal['is_anonymous'] ?? false}';
  }
}
