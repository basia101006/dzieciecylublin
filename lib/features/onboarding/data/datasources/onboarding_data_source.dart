import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class OnboardingDataSource {
  Future<bool> isCompleted();

  Future<void> markCompleted();
}

@LazySingleton(as: OnboardingDataSource)
class OnboardingDataSourceImpl implements OnboardingDataSource {
  static const _completedKey = 'dzieciecylublin__onboarding_completed';

  @override
  Future<bool> isCompleted() async {
    final preferences = await SharedPreferences.getInstance();
    return preferences.getBool(_completedKey) ?? false;
  }

  @override
  Future<void> markCompleted() async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setBool(_completedKey, true);
  }
}
