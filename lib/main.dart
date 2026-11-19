// Copyright © 2026 Adam Smaka. All rights reserved.
// This source code is proprietary software.
// Unauthorized copying, sharing, redistribution, or use outside the licensed course is prohibited.
// See LICENSE.md for full terms.

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'app/app.dart';
import 'app/ui/missing_supabase_keys_app.dart';
import 'core/config/api_keys.dart';
import 'core/config/app_config.dart';
import 'core/config/revenuecat_config.dart';
import 'core/di/injection.dart';

void main() {
  // Global error capture. Deliberately log-only — no crash reporting service
  // is wired up; these two handlers are the single future hook point for one.
  // ensureInitialized and runApp must run in the same zone, so the whole
  // startup lives inside runZonedGuarded.
  runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();

      FlutterError.onError = (details) {
        // Keep the default red error rendering in debug consoles.
        FlutterError.presentError(details);
        debugPrint(
          '❌ [GlobalError] FlutterError: ${details.exception}\n${details.stack}',
        );
      };

      if (AppConfig.requiresSupabaseSetup) {
        runApp(const MissingSupabaseKeysApp());
        return;
      }

      if (AppConfig.hasSupabaseKeys) {
        await Supabase.initialize(
          url: ApiKeys.supabaseUrl,
          // Use the client-side publishable key. Legacy anon keys still work
          // in older projects, but new Supabase projects should use
          // sb_publishable_*.
          publishableKey: ApiKeys.supabasePublishableKey,
        );
        await _refreshExpiredSupabaseSessionIfNeeded();
      }

      await configureRevenueCat();
      await configureDependencies();
      runApp(const App());
    },
    (error, stackTrace) {
      debugPrint('❌ [GlobalError] Uncaught zone error: $error\n$stackTrace');
    },
  );
}

Future<void> _refreshExpiredSupabaseSessionIfNeeded() async {
  final session = Supabase.instance.client.auth.currentSession;
  if (session == null || !session.isExpired) return;

  try {
    debugPrint('ℹ️ [main] refreshing expired persisted Supabase session');
    await Supabase.instance.client.auth.refreshSession();
    debugPrint('✅ [main] expired persisted Supabase session refreshed');
  } catch (error) {
    // Non-blocking. SessionRepository still has a retry safety net for startup
    // races where Realtime subscribes before Supabase finishes token refresh.
    debugPrint('⚠️ [main] expired Supabase session refresh failed: $error');
  }
}
