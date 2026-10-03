import 'package:flutter_test/flutter_test.dart';
import 'package:myapp/shared/error_messages.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() {
  group('mapErrorToKey', () {
    group('typed gotrue codes', () {
      // Neutral messages prove the typed code drives the mapping, not the
      // message heuristics.
      test('maps invalid_credentials', () {
        expect(
          mapErrorToKey(
            const AuthException('login failed', code: 'invalid_credentials'),
          ),
          'invalid_credentials',
        );
      });

      test('maps email_exists to email_already_registered', () {
        expect(
          mapErrorToKey(
            const AuthException('conflict', code: 'email_exists'),
          ),
          'email_already_registered',
        );
      });

      test('maps user_already_exists to email_already_registered', () {
        expect(
          mapErrorToKey(
            const AuthException('conflict', code: 'user_already_exists'),
          ),
          'email_already_registered',
        );
      });

      test('maps otp_expired', () {
        expect(
          mapErrorToKey(
            const AuthException('code rejected', code: 'otp_expired'),
          ),
          'password_reset_code_expired',
        );
      });

      test('maps weak_password', () {
        expect(
          mapErrorToKey(
            const AuthException('rejected', code: 'weak_password'),
          ),
          'password_too_short',
        );
      });

      test('maps same_password', () {
        expect(
          mapErrorToKey(
            const AuthException('rejected', code: 'same_password'),
          ),
          'password_error',
        );
      });

      test('maps anonymous_provider_disabled', () {
        expect(
          mapErrorToKey(
            const AuthException(
              'disabled',
              code: 'anonymous_provider_disabled',
            ),
          ),
          'anonymous_auth_disabled',
        );
      });
    });

    test('falls back to message heuristics for an unknown code', () {
      expect(
        mapErrorToKey(
          const AuthException(
            'Invalid login credentials',
            code: 'some_future_code',
          ),
        ),
        'invalid_credentials',
      );
    });

    test('falls back to message heuristics for AuthException without code', () {
      expect(
        mapErrorToKey(const AuthException('Email OTP has expired')),
        'password_reset_code_expired',
      );
    });

    test('maps legacy already-registered message without typed code', () {
      expect(
        mapErrorToKey(Exception('User already registered')),
        'email_already_registered',
      );
    });

    test('maps non-gotrue errors via heuristics', () {
      expect(
        mapErrorToKey(Exception('network request failed')),
        'network_error',
      );
    });

    test('returns unknown_error for unrecognized errors', () {
      expect(mapErrorToKey(Exception('boom')), 'unknown_error');
    });
  });
}
