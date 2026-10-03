import 'package:flutter_test/flutter_test.dart';
import 'package:myapp/core/di/injection.dart';
import 'package:myapp/features/auth/data/datasources/auth_data_source.dart';
import 'package:myapp/features/profiles/data/datasources/shared_user_apps_data_source.dart';
import 'package:myapp/features/profiles/data/datasources/shared_user_data_source.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  tearDown(() async {
    await getIt.reset();
  });

  test('registers preview data sources when Supabase keys are missing', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});

    await configureDependencies();

    expect(getIt<AuthDataSource>(), isA<PreviewAuthDataSource>());
    expect(getIt<SharedUserDataSource>(), isA<PreviewSharedUserDataSource>());
    expect(
      getIt<SharedUserAppsDataSource>(),
      isA<PreviewSharedUserAppsDataSource>(),
    );
  });
}
