import 'package:supabase_flutter/supabase_flutter.dart';

import '../l10n/l10n.dart';

String mapErrorToKey(Object error) {
  // gotrue errors carry stable typed codes; prefer them over message
  // heuristics so a backend copy change cannot silently break the mapping.
  if (error is AuthException) {
    final keyForCode = _keyForAuthErrorCode(error.code);
    if (keyForCode != null) return keyForCode;
  }

  // Fallback heuristics for non-gotrue errors and for AuthExceptions
  // without a recognized code.
  final message = error.toString().toLowerCase();

  if (message.contains('realtimesubscribeexception') &&
      message.contains('invalidjwttoken')) {
    return 'unknown_error';
  }

  if (message.contains('otp has expired')) {
    return 'password_reset_code_expired';
  }

  if (message.contains('otp provided is invalid or has expired') ||
      message.contains('token verification') ||
      ((message.contains('otp') || message.contains('token')) &&
          message.contains('invalid'))) {
    return 'password_reset_code_invalid';
  }

  if (message.contains('weak password') ||
      message.contains('password too weak') ||
      message.contains('password is too weak')) {
    return 'password_too_short';
  }

  if (message.contains('invalid login credentials')) {
    return 'invalid_credentials';
  }

  if (message.contains('anonymous sign-ins are disabled')) {
    return 'anonymous_auth_disabled';
  }

  // Legacy gotrue copy ("User already registered") predates typed codes and
  // must win over the generic email heuristic below.
  if (message.contains('already registered')) {
    return 'email_already_registered';
  }

  if (message.contains('email')) {
    return 'email_error';
  }

  if (message.contains('password')) {
    return 'password_error';
  }

  if (message.contains('network')) {
    return 'network_error';
  }

  if (message.contains('message_blocked_by_recipient')) {
    return 'message_blocked_by_recipient';
  }

  if (message.contains('purchase_not_authenticated')) {
    return 'purchase_session_missing';
  }

  if (message.contains('purchase_own_listing')) {
    return 'purchase_own_listing';
  }

  if (message.contains('purchase_wanted_listing')) {
    return 'purchase_wanted_listing';
  }

  if (message.contains('listing_unavailable')) {
    return 'listing_unavailable';
  }

  if (message.contains('purchase_not_found')) {
    return 'purchase_not_found';
  }

  if (message.contains('listing_not_found')) {
    return 'listing_not_found';
  }

  if (message.contains('offer_not_authenticated')) {
    return 'offer_session_missing';
  }

  if (message.contains('offer_own_listing')) {
    return 'offer_own_listing';
  }

  if (message.contains('offer_not_wanted_listing')) {
    return 'offer_not_wanted_listing';
  }

  if (message.contains('offer_invalid_status')) {
    return 'offer_invalid_status';
  }

  if (message.contains('offer_not_found')) {
    return 'offer_not_found';
  }

  if (message.contains('reservation_not_authenticated')) {
    return 'reservation_session_missing';
  }

  if (message.contains('reservation_own_listing')) {
    return 'reservation_own_listing';
  }

  if (message.contains('reservation_not_allowed')) {
    return 'reservation_not_allowed';
  }

  if (message.contains('reservation_exists')) {
    return 'reservation_exists';
  }

  if (message.contains('reservation_invalid_status')) {
    return 'reservation_invalid_status';
  }

  if (message.contains('reservation_not_pending')) {
    return 'reservation_not_pending';
  }

  if (message.contains('reservation_not_found')) {
    return 'reservation_not_found';
  }

  if (message.contains('support_not_authenticated')) {
    return 'support_session_missing';
  }

  if (message.contains('support_unavailable')) {
    return 'support_unavailable';
  }

  if (message.contains('support_own_account')) {
    return 'support_own_account';
  }

  if (message.contains('delete_account_setup_required')) {
    return 'delete_account_setup_required';
  }

  if (message.contains('delete_account_failed')) {
    return 'delete_account_failed';
  }

  if ((message.contains('shared_users') || message.contains('profiles')) &&
      (message.contains('schema cache') ||
          message.contains('column') ||
          message.contains('relation'))) {
    return 'shared_users_setup_required';
  }

  return 'unknown_error';
}

/// Maps typed Supabase Auth error codes to error keys. Codes are sent by the
/// server in the `error_code` response field (see
/// https://supabase.com/docs/guides/auth/debugging/error-codes); only codes
/// with a matching user-facing message are mapped, the rest fall back to the
/// message heuristics in [mapErrorToKey].
String? _keyForAuthErrorCode(String? code) {
  return switch (code) {
    'invalid_credentials' => 'invalid_credentials',
    'email_exists' || 'user_already_exists' => 'email_already_registered',
    'otp_expired' => 'password_reset_code_expired',
    'weak_password' => 'password_too_short',
    'same_password' => 'password_error',
    'anonymous_provider_disabled' => 'anonymous_auth_disabled',
    _ => null,
  };
}

String messageForErrorKey(AppLocalizations l10n, String? errorKey) {
  return switch (errorKey) {
    'invalid_credentials' => l10n.errorInvalidCredentials,
    'anonymous_auth_disabled' => l10n.errorAnonymousAuthDisabled,
    'email_already_registered' => l10n.errorEmailAlreadyRegistered,
    'email_error' => l10n.errorEmail,
    'password_error' => l10n.errorPassword,
    'password_reset_code_required' => l10n.errorPasswordResetCodeRequired,
    'password_reset_code_invalid' => l10n.errorPasswordResetCodeInvalid,
    'password_reset_code_expired' => l10n.errorPasswordResetCodeExpired,
    'password_too_short' => l10n.errorPasswordTooShort,
    'passwords_do_not_match' => l10n.errorPasswordsDoNotMatch,
    'network_error' => l10n.errorNetwork,
    'delete_account_setup_required' => l10n.errorDeleteAccountSetupRequired,
    'delete_account_failed' => l10n.errorDeleteAccountFailed,
    'shared_users_setup_required' => l10n.errorSharedUsersSetupRequired,
    'delete_account_not_implemented' => l10n.errorDeleteAccountNotImplemented,
    'profile_session_missing' => l10n.errorProfileSessionMissing,
    'report_session_missing' => l10n.errorProfileSessionMissing,
    'chat_thread_session_missing' => l10n.errorProfileSessionMissing,
    'message_blocked_by_recipient' => l10n.errorMessageBlocked,
    'chat_attachment_upload_failed' => l10n.chatAttachmentUploadFailed,
    'listing_contact_session_missing' => l10n.errorListingContactSessionMissing,
    'listing_contact_own_listing' => l10n.errorListingContactOwnListing,
    'purchase_session_missing' => l10n.errorPurchaseSessionMissing,
    'purchase_own_listing' => l10n.errorPurchaseOwnListing,
    'purchase_wanted_listing' => l10n.errorPurchaseWantedListing,
    'listing_unavailable' => l10n.errorListingUnavailable,
    'purchase_not_found' => l10n.errorPurchaseNotFound,
    'listing_not_found' => l10n.errorListingNotFound,
    'offer_session_missing' => l10n.errorOfferSessionMissing,
    'offer_own_listing' => l10n.errorOfferOwnListing,
    'offer_not_wanted_listing' => l10n.errorOfferNotWantedListing,
    'offer_invalid_status' => l10n.errorOfferInvalidStatus,
    'offer_not_found' => l10n.errorOfferNotFound,
    'offer_target_missing' => l10n.errorOfferTargetMissing,
    'reservation_session_missing' => l10n.errorReservationSessionMissing,
    'reservation_own_listing' => l10n.errorReservationOwnListing,
    'reservation_not_allowed' => l10n.errorReservationNotAllowed,
    'reservation_exists' => l10n.errorReservationExists,
    'reservation_invalid_status' => l10n.errorReservationInvalidStatus,
    'reservation_not_pending' => l10n.errorReservationNotPending,
    'reservation_not_found' => l10n.errorReservationNotFound,
    'guest_action_requires_account' => l10n.guestActionRequiresAccount,
    'support_session_missing' => l10n.errorSupportSessionMissing,
    'support_unavailable' => l10n.errorSupportUnavailable,
    'support_own_account' => l10n.errorSupportOwnAccount,
    'listing_form_title_required' => l10n.listingFormErrorTitleRequired,
    'listing_form_category_required' => l10n.listingFormErrorCategoryRequired,
    'listing_form_condition_required' => l10n.listingFormErrorConditionRequired,
    'listing_form_brand_required' => l10n.listingFormErrorBrandRequired,
    'listing_form_district_required' => l10n.listingFormErrorDistrictRequired,
    'listing_form_phone_required' => l10n.listingFormErrorPhoneRequired,
    'listing_form_price_required' => l10n.listingFormErrorPriceRequired,
    'listing_form_price_invalid' => l10n.listingFormErrorPriceInvalid,
    'listing_form_suggestion_unavailable' =>
      l10n.listingFormSuggestionUnavailable,
    'listing_form_suggestion_rate_limited' =>
      l10n.listingFormSuggestionRateLimited,
    'admin_broadcast_forbidden' => l10n.adminBroadcastForbidden,
    'admin_broadcast_message_required' => l10n.adminBroadcastMessageRequired,
    'admin_broadcast_audience_required' => l10n.adminBroadcastAudienceRequired,
    'unknown_error' || null => l10n.errorUnknown,
    _ => l10n.errorWithKey(errorKey),
  };
}
