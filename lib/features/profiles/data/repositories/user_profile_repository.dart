import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import '../../models/user_profile_model.dart';
import '../datasources/user_profile_data_source.dart';

abstract class UserProfileRepository {
  Stream<UserProfileModel> watchProfile(String userId);

  Future<void> saveProfile({
    required String userId,
    required String lastName,
    required String district,
    required String phone,
    required String childrenInfo,
    required String avatarEmoji,
    required String gender,
  });
}

@LazySingleton(as: UserProfileRepository)
class UserProfileRepositoryImpl implements UserProfileRepository {
  UserProfileRepositoryImpl(this._dataSource);

  final UserProfileDataSource _dataSource;

  @override
  Stream<UserProfileModel> watchProfile(String userId) {
    return _dataSource.watchProfile(userId).map(
      (rawProfile) => _mapProfile(userId, rawProfile),
    );
  }

  @override
  Future<void> saveProfile({
    required String userId,
    required String lastName,
    required String district,
    required String phone,
    required String childrenInfo,
    required String avatarEmoji,
    required String gender,
  }) async {
    try {
      await _dataSource.upsertProfile({
        'user_id': userId,
        'last_name': lastName.trim(),
        'district': district.trim(),
        'phone': phone.trim(),
        'children_info': childrenInfo.trim(),
        'avatar_emoji': avatarEmoji,
        'gender': gender,
      });
    } catch (error) {
      debugPrint('❌ [UserProfileRepository] saveProfile error: $error');
      rethrow;
    }
  }

  UserProfileModel _mapProfile(String userId, Map<String, dynamic>? raw) {
    if (raw == null) return UserProfileModel(userId: userId);

    return UserProfileModel(
      userId: userId,
      lastName: raw['last_name'] as String? ?? '',
      district: raw['district'] as String? ?? '',
      phone: raw['phone'] as String? ?? '',
      childrenInfo: raw['children_info'] as String? ?? '',
      avatarEmoji: raw['avatar_emoji'] as String? ?? '',
      gender: raw['gender'] as String? ?? '',
    );
  }
}
