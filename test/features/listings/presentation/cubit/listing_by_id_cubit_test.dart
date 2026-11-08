import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:myapp/features/listings/data/repositories/listing_repository.dart';
import 'package:myapp/features/listings/models/listing_model.dart';
import 'package:myapp/features/listings/presentation/cubit/listing_by_id_cubit.dart';

class _MockListingRepository extends Mock implements ListingRepository {}

const _listing = ListingModel(
  id: 'listing-1',
  title: 'Wózek dziecięcy',
  pricePln: 350,
  district: 'Rury',
);

void main() {
  late ListingRepository repository;

  setUp(() {
    repository = _MockListingRepository();
  });

  ListingByIdCubit buildCubit() => ListingByIdCubit('listing-1', repository);

  group('ListingByIdCubit', () {
    blocTest<ListingByIdCubit, ListingByIdState>(
      'loads the requested listing',
      setUp: () {
        when(
          () => repository.fetchListing('listing-1'),
        ).thenAnswer((_) async => _listing);
      },
      build: buildCubit,
      act: (cubit) => cubit.stream.firstWhere((state) => !state.isLoading),
      verify: (cubit) {
        expect(cubit.state.listing?.id, 'listing-1');
        expect(cubit.state.errorKey, isNull);
      },
    );

    blocTest<ListingByIdCubit, ListingByIdState>(
      'surfaces load errors',
      setUp: () {
        when(() => repository.fetchListing('listing-1')).thenAnswer((_) async {
          throw Exception('network failed');
        });
      },
      build: buildCubit,
      act: (cubit) => cubit.stream.firstWhere((state) => !state.isLoading),
      verify: (cubit) {
        expect(cubit.state.listing, isNull);
        expect(cubit.state.errorKey, 'network_error');
      },
    );

    blocTest<ListingByIdCubit, ListingByIdState>(
      'retry loads the listing after a failure',
      setUp: () {
        var calls = 0;
        when(() => repository.fetchListing('listing-1')).thenAnswer((_) async {
          calls++;
          if (calls == 1) throw Exception('network failed');
          return _listing;
        });
      },
      build: buildCubit,
      act: (cubit) async {
        await cubit.stream.firstWhere((state) => !state.isLoading);
        cubit.retry();
        await cubit.stream.firstWhere((state) => state.listing != null);
      },
      verify: (cubit) {
        expect(cubit.state.listing?.id, 'listing-1');
        verify(() => repository.fetchListing('listing-1')).called(2);
      },
    );
  });
}
