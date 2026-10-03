import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class SharedUserAppsDataSource {
  /// Whether the app identity placeholders have been replaced.
  bool get isConfigured;

  /// The current app's unique identifier.
  String get appId;

  /// The current app's display name.
  String get appName;

  Future<void> upsertCurrentApp({required String userId});

  Future<List<Map<String, dynamic>>> getOtherApps();
}

class SupabaseSharedUserAppsDataSource implements SharedUserAppsDataSource {
  SupabaseSharedUserAppsDataSource(this._supabaseClient);

  final SupabaseClient _supabaseClient;

  // Provided during setup.
  static const _appId = 'dzieciecylublin';
  static const _appName = 'Dziecięcy Lublin';

  @override
  bool get isConfigured => _appId != '<app_id>' && _appName != '<app_name>';

  @override
  String get appId => _appId;

  @override
  String get appName => _appName;

  @override
  Future<void> upsertCurrentApp({required String userId}) async {
    debugPrint(
      'ℹ️ [SharedUserAppsDataSource] upsertCurrentApp userId=$userId appId=$_appId',
    );
    await _supabaseClient.from('shared_user_apps').upsert({
      'user_id': userId,
      'app_id': _appId,
      'app_name': _appName,
      'last_seen_at': DateTime.now().toUtc().toIso8601String(),
    });
    debugPrint('✅ [SharedUserAppsDataSource] upsertCurrentApp succeeded');
  }

  @override
  Future<List<Map<String, dynamic>>> getOtherApps() async {
    debugPrint(
      'ℹ️ [SharedUserAppsDataSource] getOtherApps currentAppId=$_appId',
    );
    final response = await _supabaseClient
        .from('shared_user_apps')
        .select()
        .neq('app_id', _appId);

    debugPrint(
      '✅ [SharedUserAppsDataSource] getOtherApps count=${response.length}',
    );
    return List<Map<String, dynamic>>.from(
      response.map((row) => Map<String, dynamic>.from(row as Map)),
    );
  }
}

class PreviewSharedUserAppsDataSource implements SharedUserAppsDataSource {
  @override
  bool get isConfigured => true;

  @override
  String get appId => 'preview-app';

  @override
  String get appName => 'Preview App';

  @override
  Future<void> upsertCurrentApp({required String userId}) async {
    debugPrint(
      'ℹ️ [PreviewSharedUserAppsDataSource] upsertCurrentApp no-op userId=$userId',
    );
  }

  @override
  Future<List<Map<String, dynamic>>> getOtherApps() async {
    final now = DateTime.now().toUtc().toIso8601String();
    return [
      {
        'app_id': 'preview-other-app-1',
        'app_name': 'Preview Tracker',
        'last_seen_at': now,
      },
      {
        'app_id': 'preview-other-app-2',
        'app_name': 'Preview Notes',
        'last_seen_at': now,
      },
    ];
  }
}
