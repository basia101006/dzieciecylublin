import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:myapp/features/listings/data/datasources/listing_suggestion_data_source.dart';
import 'package:myapp/features/listings/data/repositories/listing_suggestion_repository.dart';
import 'package:myapp/features/listings/models/listing_mode.dart';

class _MockListingSuggestionDataSource extends Mock
    implements ListingSuggestionDataSource {}

void main() {
  late ListingSuggestionDataSource dataSource;
  late ListingSuggestionRepositoryImpl repository;

  setUp(() {
    dataSource = _MockListingSuggestionDataSource();
    repository = ListingSuggestionRepositoryImpl(dataSource);
  });

  void stubSuggestion(Map<String, dynamic> payload) {
    when(
      () => dataSource.suggest(
        title: any(named: 'title'),
        mode: any(named: 'mode'),
      ),
    ).thenAnswer((_) async => payload);
  }

  test('maps a valid category and subcategory', () async {
    stubSuggestion({
      'category': 'strollers',
      'subcategory': '3w1',
      'description': 'Wózek w dobrym stanie.',
    });

    final suggestion = await repository.suggest(
      title: 'Wózek 3w1',
      mode: ListingMode.sell,
    );

    expect(suggestion.category, 'strollers');
    expect(suggestion.subcategory, '3w1');
    expect(suggestion.description, 'Wózek w dobrym stanie.');
    verify(
      () => dataSource.suggest(title: 'Wózek 3w1', mode: 'sell'),
    ).called(1);
  });

  test('falls back to the other category when the slug is unknown', () async {
    stubSuggestion({
      'category': 'spaceships',
      'subcategory': '3w1',
      'description': 'Statek kosmiczny.',
    });

    final suggestion = await repository.suggest(
      title: 'Rakieta',
      mode: ListingMode.give,
    );

    expect(suggestion.category, 'other');
    expect(suggestion.subcategory, isEmpty);
  });

  test('drops a subcategory that does not belong to the category', () async {
    stubSuggestion({
      'category': 'toys',
      'subcategory': 'Papiernicze › Bibuły',
      'description': 'Zestaw klocków.',
    });

    final suggestion = await repository.suggest(
      title: 'Klocki',
      mode: ListingMode.sell,
    );

    expect(suggestion.category, 'toys');
    expect(suggestion.subcategory, isEmpty);
  });

  test('rejects an empty description', () async {
    stubSuggestion({'category': 'toys', 'description': '   '});

    await expectLater(
      repository.suggest(title: 'Klocki', mode: ListingMode.sell),
      throwsA(isA<StateError>()),
    );
  });

  test('rethrows data source failures', () async {
    when(
      () => dataSource.suggest(
        title: any(named: 'title'),
        mode: any(named: 'mode'),
      ),
    ).thenThrow(StateError('suggestion_not_configured'));

    await expectLater(
      repository.suggest(title: 'Klocki', mode: ListingMode.sell),
      throwsA(
        isA<StateError>().having(
          (error) => error.message,
          'message',
          'suggestion_not_configured',
        ),
      ),
    );
  });
}
