import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_profile_model.freezed.dart';

/// App-specific profile data kept outside the shared `shared_users` table.
/// The shared table only owns the cross-app contract (`id`, `first_name`).
@freezed
abstract class UserProfileModel with _$UserProfileModel {
  const factory UserProfileModel({
    required String userId,
    @Default('') String lastName,
    @Default('') String district,
    @Default('') String phone,
    @Default('') String childrenInfo,
    @Default('') String avatarEmoji,
    @Default('') String gender,
  }) = _UserProfileModel;
}
