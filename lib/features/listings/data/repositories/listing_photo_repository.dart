import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import '../datasources/listing_photo_data_source.dart';

abstract class ListingPhotoRepository {
  Future<List<String>> uploadPhotos({
    required String userId,
    required List<Uint8List> photos,
  });

  Future<void> deletePhotos(List<String> urls);
}

@LazySingleton(as: ListingPhotoRepository)
class ListingPhotoRepositoryImpl implements ListingPhotoRepository {
  ListingPhotoRepositoryImpl(this._dataSource);

  final ListingPhotoDataSource _dataSource;

  @override
  Future<List<String>> uploadPhotos({
    required String userId,
    required List<Uint8List> photos,
  }) async {
    try {
      return await _dataSource.uploadPhotos(userId: userId, photos: photos);
    } catch (error) {
      debugPrint('❌ [ListingPhotoRepository] uploadPhotos error: $error');
      rethrow;
    }
  }

  @override
  Future<void> deletePhotos(List<String> urls) async {
    try {
      await _dataSource.deletePhotos(urls);
    } catch (error) {
      debugPrint('❌ [ListingPhotoRepository] deletePhotos error: $error');
      rethrow;
    }
  }
}
