import 'package:flutter_test/flutter_test.dart';
import 'package:myapp/features/auth/data/datasources/auth_data_source.dart';

void main() {
  group('PreviewAuthDataSource', () {
    test('starts as an authenticated guest', () async {
      final dataSource = PreviewAuthDataSource();

      expect(dataSource.currentPrincipal, {
        'user_id': 'preview-guest-user',
        'email': null,
        'is_anonymous': true,
      });
    });

    test('signOut clears the current principal', () async {
      final dataSource = PreviewAuthDataSource();

      await dataSource.signOut();

      expect(dataSource.currentPrincipal, isNull);
    });

    test('signInAnonymously restores the preview guest', () async {
      final dataSource = PreviewAuthDataSource();

      await dataSource.signOut();
      await dataSource.signInAnonymously();

      expect(dataSource.currentPrincipal, {
        'user_id': 'preview-guest-user',
        'email': null,
        'is_anonymous': true,
      });
    });

    test('upgradeAnonymousWithEmail keeps the same user id', () async {
      final dataSource = PreviewAuthDataSource();

      await dataSource.upgradeAnonymousWithEmail(
        email: 'preview@example.com',
        password: 'password',
      );

      expect(dataSource.currentPrincipal, {
        'user_id': 'preview-guest-user',
        'email': 'preview@example.com',
        'is_anonymous': false,
      });
    });
  });
}
