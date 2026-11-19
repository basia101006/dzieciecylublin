import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import 'missing_supabase_keys_screen.dart';

/// Self-contained app shown when a release build has no Supabase keys.
///
/// It deliberately avoids dependency injection, session cubits and the
/// connectivity banner because none of those can be constructed without a
/// configured Supabase client.
class MissingSupabaseKeysApp extends StatelessWidget {
  const MissingSupabaseKeysApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (context) => context.l10n.appName,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2196F3)),
        useMaterial3: true,
      ),
      home: const MissingSupabaseKeysScreen(),
    );
  }
}
