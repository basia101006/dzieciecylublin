import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../features/profiles/models/shared_user_model.dart';
import 'user_tier.dart';

part 'user_session_model.freezed.dart';

@freezed
abstract class UserSessionModel with _$UserSessionModel {
  const UserSessionModel._();

  const factory UserSessionModel({
    required String userId,
    required String? email,
    required bool isAnonymous,
    required SharedUserModel? sharedUser,

    /// Tri-state Pro entitlement: `true`/`false` once the subscription fetch
    /// resolved, `null` while it is still in flight. The `null` window must
    /// render neutrally — neither free-tier CTAs nor Pro banners.
    required bool? isPro,
  }) = _UserSessionModel;

  AccountKind get accountKind {
    if (isAnonymous) return AccountKind.guest;
    return AccountKind.registered;
  }

  /// `null` while the Pro entitlement is still undetermined — limit gates and
  /// labels must treat it as a neutral loading state, not as a free tier.
  LimitAccessState? get limitAccessState {
    return switch (isPro) {
      null => null,
      true => LimitAccessState.pro,
      false => switch (accountKind) {
        AccountKind.guest => LimitAccessState.guest,
        AccountKind.registered => LimitAccessState.registered,
      },
    };
  }

  bool get shouldShowRegisterCTA => isAnonymous;

  bool get shouldShowProtectProBanner => isAnonymous && isPro == true;

  String? get displayNameOrNull {
    final firstName = sharedUser?.firstName;
    if (firstName != null && firstName.isNotEmpty) return firstName;
    if (email != null && email!.isNotEmpty) return email!;
    return null;
  }
}
