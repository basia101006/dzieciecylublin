import 'package:flutter/foundation.dart';

import 'api_keys.dart';

abstract final class AppConfig {
  static bool get hasSupabaseKeys =>
      ApiKeys.supabaseUrl.trim().isNotEmpty &&
      ApiKeys.supabasePublishableKey.trim().isNotEmpty;

  /// Preview data sources exist only for local UI work in debug builds.
  /// Release builds must never silently fall back to preview data.
  static bool get usesPreviewDataSources => kDebugMode && !hasSupabaseKeys;

  /// Release build without keys must stop before touching Supabase, RevenueCat
  /// or dependency injection because none of them is configured.
  static bool get requiresSupabaseSetup => !hasSupabaseKeys && !kDebugMode;

  static String get maskedSupabaseUrl {
    if (!hasSupabaseKeys) return '';
    if (ApiKeys.supabaseUrl.length <= 24) return ApiKeys.supabaseUrl;

    return '${ApiKeys.supabaseUrl.substring(0, 24)}...';
  }
}
