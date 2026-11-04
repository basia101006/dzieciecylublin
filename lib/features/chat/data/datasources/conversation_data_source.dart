import 'package:flutter/foundation.dart';
import 'package:rxdart/rxdart.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Raw transport access to the current user's marketplace conversations.
/// Preview mode keeps the same row shape in memory so the UI works before the
/// `supabase` stage.
abstract class ConversationDataSource {
  Stream<List<Map<String, dynamic>>> watchConversations(String userId);

  Future<void> sendMessage({
    required String buyerId,
    required String sellerId,
    required String listingId,
    required String listingTitle,
    required String message,
  });
}

class SupabaseConversationDataSource implements ConversationDataSource {
  SupabaseConversationDataSource(this._supabaseClient);

  static const _table = 'dzieciecylublin__conversations';

  final SupabaseClient _supabaseClient;

  @override
  Stream<List<Map<String, dynamic>>> watchConversations(String userId) {
    debugPrint('ℹ️ [ConversationDataSource] watchConversations userId=$userId');
    return _supabaseClient
        .from(_table)
        .stream(primaryKey: ['id'])
        .eq('buyer_id', userId)
        .order('last_message_at', ascending: false)
        .map(
          (rows) => rows
              .map(Map<String, dynamic>.from)
              .toList(growable: false),
        );
  }

  @override
  Future<void> sendMessage({
    required String buyerId,
    required String sellerId,
    required String listingId,
    required String listingTitle,
    required String message,
  }) async {
    final now = DateTime.now().toUtc().toIso8601String();
    try {
      final existing = await _supabaseClient
          .from(_table)
          .select('id')
          .eq('buyer_id', buyerId)
          .eq('listing_id', listingId)
          .limit(1);

      if (existing.isNotEmpty) {
        await _supabaseClient
            .from(_table)
            .update({
              'last_message': message,
              'last_message_at': now,
              'is_archived': false,
            })
            .eq('id', existing.first['id']);
        return;
      }

      await _supabaseClient.from(_table).insert({
        'buyer_id': buyerId,
        'seller_id': sellerId,
        'listing_id': listingId,
        'peer_name': '',
        'listing_title': listingTitle,
        'last_message': message,
        'last_message_at': now,
        'unread_count': 0,
        'is_archived': false,
      });
    } catch (error) {
      debugPrint('❌ [ConversationDataSource] sendMessage error: $error');
      rethrow;
    }
  }
}

class PreviewConversationDataSource implements ConversationDataSource {
  final _controllers =
      <String, BehaviorSubject<List<Map<String, dynamic>>>>{};

  @override
  Stream<List<Map<String, dynamic>>> watchConversations(String userId) {
    debugPrint(
      'ℹ️ [PreviewConversationDataSource] watchConversations userId=$userId',
    );
    return _controllerFor(userId).stream;
  }

  @override
  Future<void> sendMessage({
    required String buyerId,
    required String sellerId,
    required String listingId,
    required String listingTitle,
    required String message,
  }) async {
    final controller = _controllerFor(buyerId);
    final rows = [...controller.value];
    final index = rows.indexWhere(
      (row) => row['buyer_id'] == buyerId && row['listing_id'] == listingId,
    );
    final now = DateTime.now().toIso8601String();

    if (index >= 0) {
      rows[index] = {
        ...rows[index],
        'last_message': message,
        'last_message_at': now,
        'is_archived': false,
      };
    } else {
      rows.insert(0, {
        'id': '$buyerId-$listingId',
        'buyer_id': buyerId,
        'seller_id': sellerId,
        'listing_id': listingId,
        'peer_name': '',
        'listing_title': listingTitle,
        'last_message': message,
        'last_message_at': now,
        'unread_count': 0,
        'is_archived': false,
      });
    }

    controller.add(rows);
  }

  BehaviorSubject<List<Map<String, dynamic>>> _controllerFor(String userId) {
    return _controllers.putIfAbsent(
      userId,
      () => BehaviorSubject<List<Map<String, dynamic>>>.seeded(
        _initialConversations(userId),
      ),
    );
  }

  List<Map<String, dynamic>> _initialConversations(String userId) {
    final now = DateTime.now();

    return [
      {
        'id': '$userId-conversation-1',
        'buyer_id': userId,
        'peer_name': 'Marta',
        'listing_title': 'Wózek dziecięcy 3w1',
        'last_message': 'Czy wózek jest jeszcze dostępny?',
        'last_message_at': now
            .subtract(const Duration(minutes: 12))
            .toIso8601String(),
        'unread_count': 2,
        'is_archived': false,
      },
      {
        'id': '$userId-conversation-2',
        'buyer_id': userId,
        'peer_name': 'Kasia',
        'listing_title': 'Klocki LEGO Duplo',
        'last_message': 'Dziękuję, odbieram w sobotę.',
        'last_message_at': now
            .subtract(const Duration(hours: 5))
            .toIso8601String(),
        'unread_count': 0,
        'is_archived': false,
      },
      {
        'id': '$userId-conversation-3',
        'buyer_id': userId,
        'peer_name': 'Ania',
        'listing_title': 'Fotelik samochodowy',
        'last_message': 'Super, do zobaczenia!',
        'last_message_at': now
            .subtract(const Duration(days: 3))
            .toIso8601String(),
        'unread_count': 0,
        'is_archived': true,
      },
    ];
  }
}
