import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:myapp/app/session/data/repositories/session_repository.dart';
import 'package:myapp/app/session/models/session_status_model.dart';
import 'package:myapp/app/session/models/user_session_model.dart';
import 'package:myapp/features/listings/data/repositories/saved_search_repository.dart';
import 'package:myapp/features/listings/models/listing_filters.dart';
import 'package:myapp/features/listings/models/saved_search_model.dart';
import 'package:myapp/features/listings/presentation/cubit/saved_searches_cubit.dart';

class _MockSessionRepository extends Mock implements SessionRepository {}

class _MockSavedSearchRepository extends Mock
    implements SavedSearchRepository {}

void main() {
  late SessionRepository sessionRepository;
  late SavedSearchRepository savedSearchRepository;
  late StreamController<SessionStatusModel> sessionController;
  late StreamController<List<SavedSearch>> searchesController;

  const userId = 'user-1';
  final session = UserSessionModel(
    userId: userId,
    email: null,
    isAnonymous: true,
    sharedUser: null,
    isPro: null,
  );
  final authenticated = SessionStatusModel.authenticated(session: session);
  final search = SavedSearch(
    id: 'search-1',
    userId: userId,
    query: 'wózek',
    createdAt: DateTime(2026, 10, 1),
  );

  setUpAll(() {
    registerFallbackValue(const ListingFilters());
  });

  setUp(() {
    sessionRepository = _MockSessionRepository();
    savedSearchRepository = _MockSavedSearchRepository();
    sessionController = StreamController<SessionStatusModel>.broadcast();
    searchesController = StreamController<List<SavedSearch>>.broadcast();

    when(
      () => sessionRepository.sessionStream,
    ).thenAnswer((_) => sessionController.stream);
    when(
      () => savedSearchRepository.watchSavedSearches(any()),
    ).thenAnswer((_) => searchesController.stream);
    when(
      () => savedSearchRepository.saveSearch(
        userId: any(named: 'userId'),
        query: any(named: 'query'),
        filters: any(named: 'filters'),
      ),
    ).thenAnswer((_) async {});
    when(
      () => savedSearchRepository.deleteSearch(any(), any()),
    ).thenAnswer((_) async {});
  });

  tearDown(() async {
    await sessionController.close();
    await searchesController.close();
  });

  SavedSearchesCubit buildCubit() =>
      SavedSearchesCubit(sessionRepository, savedSearchRepository);

  Future<void> signIn() async {
    sessionController.add(authenticated);
    await Future<void>.delayed(Duration.zero);
  }

  group('SavedSearchesCubit', () {
    blocTest<SavedSearchesCubit, SavedSearchesState>(
      'loads watched searches for the signed-in user',
      build: buildCubit,
      act: (cubit) async {
        await signIn();
        searchesController.add([search]);
        await Future<void>.delayed(Duration.zero);
      },
      verify: (cubit) {
        expect(cubit.state.searches, [search]);
        expect(cubit.state.isLoading, isFalse);
      },
    );

    blocTest<SavedSearchesCubit, SavedSearchesState>(
      'saves the current search',
      build: buildCubit,
      act: (cubit) async {
        await signIn();
        await cubit.saveCurrent(
          query: ' rower ',
          filters: const ListingFilters(categories: {'toys'}),
        );
      },
      verify: (_) {
        verify(
          () => savedSearchRepository.saveSearch(
            userId: userId,
            query: 'rower',
            filters: const ListingFilters(categories: {'toys'}),
          ),
        ).called(1);
      },
    );

    blocTest<SavedSearchesCubit, SavedSearchesState>(
      'does not save when there is no query or filter',
      build: buildCubit,
      act: (cubit) async {
        await signIn();
        final saved = await cubit.saveCurrent(
          query: '   ',
          filters: const ListingFilters(),
        );
        expect(saved, isFalse);
      },
      verify: (_) {
        verifyNever(
          () => savedSearchRepository.saveSearch(
            userId: any(named: 'userId'),
            query: any(named: 'query'),
            filters: any(named: 'filters'),
          ),
        );
      },
    );

    blocTest<SavedSearchesCubit, SavedSearchesState>(
      'does not save the same search twice',
      build: buildCubit,
      act: (cubit) async {
        await signIn();
        searchesController.add([search]);
        await Future<void>.delayed(Duration.zero);
        final saved = await cubit.saveCurrent(
          query: search.query,
          filters: search.filters,
        );
        expect(saved, isTrue);
      },
      verify: (_) {
        verifyNever(
          () => savedSearchRepository.saveSearch(
            userId: any(named: 'userId'),
            query: any(named: 'query'),
            filters: any(named: 'filters'),
          ),
        );
      },
    );

    blocTest<SavedSearchesCubit, SavedSearchesState>(
      'removes a watched search',
      build: buildCubit,
      act: (cubit) async {
        await signIn();
        final removed = await cubit.remove('search-1');
        expect(removed, isTrue);
      },
      verify: (_) {
        verify(
          () => savedSearchRepository.deleteSearch(userId, 'search-1'),
        ).called(1);
      },
    );

    blocTest<SavedSearchesCubit, SavedSearchesState>(
      'reports a save failure inline',
      build: buildCubit,
      setUp: () {
        when(
          () => savedSearchRepository.saveSearch(
            userId: any(named: 'userId'),
            query: any(named: 'query'),
            filters: any(named: 'filters'),
          ),
        ).thenThrow(Exception('offline'));
      },
      act: (cubit) async {
        await signIn();
        final saved = await cubit.saveCurrent(
          query: 'rower',
          filters: const ListingFilters(),
        );
        expect(saved, isFalse);
      },
      verify: (cubit) {
        expect(cubit.state.actionErrorKey, isNotNull);
      },
    );
  });
}
