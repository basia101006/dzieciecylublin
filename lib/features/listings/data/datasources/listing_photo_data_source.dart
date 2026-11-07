import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Uploads listing photos and returns public URLs. Preview mode keeps the
/// bytes inline as data URIs so newly created listings render without a
/// backend.
abstract class ListingPhotoDataSource {
  Future<List<String>> uploadPhotos({
    required String userId,
    required List<Uint8List> photos,
  });
}

class SupabaseListingPhotoDataSource implements ListingPhotoDataSource {
  SupabaseListingPhotoDataSource(this._supabaseClient);

  static const _bucket = 'dzieciecylublin__listing-photos';

  final SupabaseClient _supabaseClient;

  @override
  Future<List<String>> uploadPhotos({
    required String userId,
    required List<Uint8List> photos,
  }) async {
    if (photos.isEmpty) return const [];
    try {
      final storage = _supabaseClient.storage.from(_bucket);
      final urls = <String>[];
      final stamp = DateTime.now().microsecondsSinceEpoch;
      for (var index = 0; index < photos.length; index++) {
        final path = '$userId/${stamp}_$index.jpg';
        await storage.uploadBinary(
          path,
          photos[index],
          fileOptions: const FileOptions(contentType: 'image/jpeg'),
        );
        urls.add(storage.getPublicUrl(path));
      }
      return urls;
    } catch (error) {
      debugPrint('❌ [ListingPhotoDataSource] uploadPhotos error: $error');
      rethrow;
    }
  }
}

class PreviewListingPhotoDataSource implements ListingPhotoDataSource {
  @override
  Future<List<String>> uploadPhotos({
    required String userId,
    required List<Uint8List> photos,
  }) async {
    if (photos.isEmpty) return const [];
    return photos
        .map((bytes) => 'data:image/jpeg;base64,${base64Encode(bytes)}')
        .toList(growable: false);
  }
}
