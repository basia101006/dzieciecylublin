import 'api_keys.dart';

abstract final class AppConfig {
  static bool get hasSupabaseKeys =>
      ApiKeys.supabaseUrl.trim().isNotEmpty &&
      ApiKeys.supabasePublishableKey.trim().isNotEmpty;

  static bool get usesPreviewDataSources => !hasSupabaseKeys;

  static String get maskedSupabaseUrl {
    if (!hasSupabaseKeys) return '';
    if (ApiKeys.supabaseUrl.length <= 24) return ApiKeys.supabaseUrl;

    return '${ApiKeys.supabaseUrl.substring(0, 24)}...';
  }
}
