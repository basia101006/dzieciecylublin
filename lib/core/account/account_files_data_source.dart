import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Removes files owned by a user from the buckets this app writes to.
abstract class AccountFilesDataSource {
  Future<void> deleteUserFiles(String userId);
}

class SupabaseAccountFilesDataSource implements AccountFilesDataSource {
  SupabaseAccountFilesDataSource(this._supabaseClient);

  static const _buckets = [
    'dzieciecylublin__listing-photos',
    'dzieciecylublin__chat-attachments',
  ];

  // Storage lists at most this many entries per request; larger folders need
  // pagination. The same size is the maximum chunk for a single remove call.
  static const _pageSize = 100;

  final SupabaseClient _supabaseClient;

  @override
  Future<void> deleteUserFiles(String userId) async {
    // Account deletion must keep going even if one bucket fails, so each bucket
    // is cleaned independently and the first error is rethrown at the end.
    Object? firstError;
    StackTrace? firstStackTrace;

    for (final bucket in _buckets) {
      try {
        final storage = _supabaseClient.storage.from(bucket);
        final paths = await _collectPaths(storage, userId);
        for (var start = 0; start < paths.length; start += _pageSize) {
          final end = (start + _pageSize).clamp(0, paths.length);
          await storage.remove(paths.sublist(start, end));
        }
      } catch (error, stackTrace) {
        debugPrint(
          '❌ [AccountFilesDataSource] deleteUserFiles error '
          'bucket=$bucket userId=$userId error=$error',
        );
        firstError ??= error;
        firstStackTrace ??= stackTrace;
      }
    }

    if (firstError != null) {
      Error.throwWithStackTrace(firstError, firstStackTrace!);
    }
  }

  Future<List<String>> _collectPaths(
    StorageFileApi storage,
    String folder,
  ) async {
    final paths = <String>[];
    for (final entry in await _listAll(storage, folder)) {
      final path = '$folder/${entry.name}';
      // Folders are listed without an id; files always have one.
      if (entry.id == null) {
        paths.addAll(await _collectPaths(storage, path));
      } else {
        paths.add(path);
      }
    }
    return paths;
  }

  Future<List<FileObject>> _listAll(
    StorageFileApi storage,
    String folder,
  ) async {
    final entries = <FileObject>[];
    var offset = 0;
    while (true) {
      final page = await storage.list(
        path: folder,
        searchOptions: SearchOptions(limit: _pageSize, offset: offset),
      );
      entries.addAll(page);
      if (page.length < _pageSize) break;
      offset += page.length;
    }
    return entries;
  }
}

class PreviewAccountFilesDataSource implements AccountFilesDataSource {
  @override
  Future<void> deleteUserFiles(String userId) async {}
}
