import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../models/listing_categories.dart';

/// Talks to the `suggest-listing` edge function, which keeps the AI provider
/// key server-side. Returns the raw suggestion payload so the repository can
/// validate it against the local category taxonomy.
abstract class ListingSuggestionDataSource {
  Future<Map<String, dynamic>> suggest({
    required String title,
    required String mode,
  });
}

class SupabaseListingSuggestionDataSource
    implements ListingSuggestionDataSource {
  SupabaseListingSuggestionDataSource(this._supabaseClient);

  final SupabaseClient _supabaseClient;

  @override
  Future<Map<String, dynamic>> suggest({
    required String title,
    required String mode,
  }) async {
    try {
      final response = await _supabaseClient.functions.invoke(
        'suggest-listing',
        body: {
          'title': title,
          'mode': mode,
          // The taxonomy lives in the app, so the function only sees the
          // allowed paths and cannot invent subcategories.
          'subcategories': {
            for (final category in listingCategoryOptions)
              category: listingSubcategoryPaths(category),
          },
        },
      );
      final data = response.data;
      if (data is! Map) {
        throw StateError('invalid_suggestion_response');
      }
      return Map<String, dynamic>.from(data);
    } on FunctionException catch (error) {
      debugPrint('❌ [ListingSuggestionDataSource] suggest error: $error');
      if (error.status == 503) {
        throw StateError('suggestion_not_configured');
      }
      if (error.status == 429) {
        throw StateError('suggestion_rate_limited');
      }
      rethrow;
    } catch (error) {
      debugPrint('❌ [ListingSuggestionDataSource] suggest error: $error');
      rethrow;
    }
  }
}

/// Preview mode has no backend, so propose a deterministic draft that only
/// uses the title the user typed.
class PreviewListingSuggestionDataSource
    implements ListingSuggestionDataSource {
  @override
  Future<Map<String, dynamic>> suggest({
    required String title,
    required String mode,
  }) async {
    debugPrint('ℹ️ [PreviewListingSuggestionDataSource] suggest title=$title');
    final description = switch (mode) {
      'give' => '$title. Oddam za darmo, odbiór w Lublinie.',
      'buy' => 'Poszukuję: $title. Oferty z Lublina mile widziane.',
      _ => '$title. Stan dobry, odbiór w Lublinie.',
    };
    return {'category': 'other', 'subcategory': '', 'description': description};
  }
}
