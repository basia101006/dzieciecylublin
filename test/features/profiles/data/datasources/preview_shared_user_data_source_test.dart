import 'package:flutter_test/flutter_test.dart';
import 'package:myapp/features/profiles/data/datasources/shared_user_apps_data_source.dart';
import 'package:myapp/features/profiles/data/datasources/shared_user_data_source.dart';

void main() {
  group('PreviewSharedUserDataSource', () {
    test('starts the preview guest with a local first name', () async {
      final dataSource = PreviewSharedUserDataSource();

      final sharedUser = await dataSource.getSharedUser('preview-guest-user');

      expect(sharedUser, {
        'id': 'preview-guest-user',
        'first_name': 'Preview',
      });
    });

    test('upsertSharedUser updates the local value', () async {
      final dataSource = PreviewSharedUserDataSource();

      await dataSource.upsertSharedUser({
        'id': 'preview-guest-user',
        'first_name': 'Adam',
      });

      final sharedUser = await dataSource.getSharedUser('preview-guest-user');
      expect(sharedUser?['first_name'], 'Adam');
    });
  });

  group('PreviewSharedUserAppsDataSource', () {
    test('is configured and returns fake app metadata', () async {
      final dataSource = PreviewSharedUserAppsDataSource();

      final otherApps = await dataSource.getOtherApps();

      expect(dataSource.isConfigured, isTrue);
      expect(dataSource.appId, 'preview-app');
      expect(dataSource.appName, 'Preview App');
      expect(otherApps, isNotEmpty);
    });
  });
}
