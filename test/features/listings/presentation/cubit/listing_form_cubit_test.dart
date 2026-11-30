import 'dart:typed_data';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:myapp/app/session/data/repositories/session_repository.dart';
import 'package:myapp/app/session/models/session_status_model.dart';
import 'package:myapp/app/session/models/user_session_model.dart';
import 'package:myapp/features/listings/data/repositories/listing_photo_repository.dart';
import 'package:myapp/features/listings/data/repositories/listing_repository.dart';
import 'package:myapp/features/listings/data/repositories/listing_suggestion_repository.dart';
import 'package:myapp/features/listings/data/repositories/offer_repository.dart';
import 'package:myapp/features/listings/models/listing_draft.dart';
import 'package:myapp/features/listings/models/listing_mode.dart';
import 'package:myapp/features/listings/models/listing_model.dart';
import 'package:myapp/features/listings/models/listing_suggestion.dart';
import 'package:myapp/features/listings/presentation/cubit/listing_form_cubit.dart';

class _MockSessionRepository extends Mock implements SessionRepository {}

class _MockListingRepository extends Mock implements ListingRepository {}

class _MockListingPhotoRepository extends Mock
    implements ListingPhotoRepository {}

class _MockListingSuggestionRepository extends Mock
    implements ListingSuggestionRepository {}

class _MockOfferRepository extends Mock implements OfferRepository {}

const _authenticatedStatus = SessionStatusModel.authenticated(
  session: UserSessionModel(
    userId: 'user-1',
    email: 'anna@example.com',
    isAnonymous: false,
    sharedUser: null,
    isPro: false,
  ),
);

const _listing = ListingModel(
  id: 'listing-1',
  title: 'Wózek dziecięcy 3w1',
  pricePln: 350,
  district: 'Śródmieście',
  category: 'strollers',
  condition: 'good',
  brand: 'Kinderkraft',
  phone: '512 345 678',
  description: 'Wózek w dobrym stanie.',
);

void main() {
  late SessionRepository sessionRepository;
  late ListingRepository listingRepository;
  late ListingPhotoRepository photoRepository;
  late ListingSuggestionRepository suggestionRepository;
  late OfferRepository offerRepository;

  setUpAll(() {
    registerFallbackValue(ListingMode.sell);
    registerFallbackValue(
      const ListingDraft(
        title: 'title',
        description: '',
        pricePln: 0,
        district: 'LSM',
        category: 'toys',
        condition: 'good',
        brand: 'LEGO',
        phone: '512 345 678',
        color: '',
        photoCount: 0,
      ),
    );
  });

  setUp(() {
    sessionRepository = _MockSessionRepository();
    listingRepository = _MockListingRepository();
    photoRepository = _MockListingPhotoRepository();
    suggestionRepository = _MockListingSuggestionRepository();
    offerRepository = _MockOfferRepository();

    when(() => sessionRepository.current).thenReturn(_authenticatedStatus);
    when(
      () => photoRepository.uploadPhotos(
        userId: any(named: 'userId'),
        photos: any(named: 'photos'),
      ),
    ).thenAnswer((_) async => const <String>[]);
    when(() => photoRepository.deletePhotos(any())).thenAnswer((_) async {});
  });

  ListingFormCubit buildCubit() => ListingFormCubit(
    sessionRepository,
    listingRepository,
    photoRepository,
    suggestionRepository,
    offerRepository,
  );

  void fillRequiredFields(ListingFormCubit cubit) {
    cubit.titleChanged('Wózek dziecięcy');
    cubit.categoryChanged('strollers');
    cubit.conditionChanged('good');
    cubit.brandChanged('Kinderkraft');
    cubit.districtChanged('LSM');
    cubit.phoneChanged('512 345 678');
    cubit.priceChanged('250');
  }

  group('ListingFormCubit', () {
    test('initialize prefills the form for editing', () {
      final cubit = buildCubit();
      cubit.initialize(_listing);

      expect(cubit.state.isEditing, isTrue);
      expect(cubit.state.title, 'Wózek dziecięcy 3w1');
      expect(cubit.state.category, 'strollers');
      expect(cubit.state.condition, 'good');
      expect(cubit.state.brand, 'Kinderkraft');
      expect(cubit.state.district, 'Śródmieście');
      expect(cubit.state.phone, '512 345 678');
      expect(cubit.state.price, '350');
      expect(cubit.state.description, 'Wózek w dobrym stanie.');
    });

    blocTest<ListingFormCubit, ListingFormState>(
      'initialize keeps existing photo URLs and can remove them',
      build: buildCubit,
      act: (cubit) {
        cubit.initialize(
          const ListingModel(
            id: 'listing-photos',
            title: 'Wózek',
            pricePln: 200,
            district: 'LSM',
            category: 'strollers',
            condition: 'good',
            brand: 'other',
            phone: '512 345 678',
            photoUrls: ['https://cdn/a.jpg', 'https://cdn/b.jpg'],
          ),
        );
        cubit.removeExistingPhoto(0);
      },
      verify: (cubit) {
        expect(cubit.state.existingPhotoUrls, ['https://cdn/b.jpg']);
      },
    );

    blocTest<ListingFormCubit, ListingFormState>(
      'categoryChanged clears the previously selected subcategory',
      build: buildCubit,
      act: (cubit) {
        cubit.categoryChanged('schoolSupplies');
        cubit.subcategoryChanged('Papiernicze › Bibuły');
        cubit.categoryChanged('toys');
      },
      verify: (cubit) {
        expect(cubit.state.category, 'toys');
        expect(cubit.state.subcategory, isEmpty);
      },
    );

    blocTest<ListingFormCubit, ListingFormState>(
      'save stores the selected subcategory',
      build: buildCubit,
      setUp: () {
        when(
          () => listingRepository.createListing(any(), any()),
        ).thenAnswer((_) async => _listing);
      },
      act: (cubit) async {
        fillRequiredFields(cubit);
        cubit.categoryChanged('schoolSupplies');
        cubit.subcategoryChanged('Papiernicze › Bibuły');
        await cubit.save();
      },
      verify: (cubit) {
        final draft =
            verify(
                  () => listingRepository.createListing('user-1', captureAny()),
                ).captured.single
                as ListingDraft;
        expect(draft.subcategory, 'Papiernicze › Bibuły');
      },
    );

    blocTest<ListingFormCubit, ListingFormState>(
      'addPhotos keeps at most five photos',
      build: buildCubit,
      act: (cubit) {
        cubit.addPhotos(
          List.generate(6, (index) => Uint8List.fromList([index])),
        );
      },
      verify: (cubit) => expect(cubit.state.photos, hasLength(5)),
    );

    blocTest<ListingFormCubit, ListingFormState>(
      'save creates a listing for the authenticated user',
      build: buildCubit,
      setUp: () {
        when(
          () => listingRepository.createListing(any(), any()),
        ).thenAnswer((_) async => _listing);
      },
      act: (cubit) async {
        fillRequiredFields(cubit);
        await cubit.save();
      },
      verify: (cubit) {
        expect(cubit.state.isSaved, isTrue);
        expect(cubit.state.isSaving, isFalse);
        expect(cubit.state.errorKey, isNull);
        verify(
          () => listingRepository.createListing('user-1', any()),
        ).called(1);
      },
    );

    blocTest<ListingFormCubit, ListingFormState>(
      'save creates a free listing in give-away mode without a price',
      build: buildCubit,
      setUp: () {
        when(
          () => listingRepository.createListing(any(), any()),
        ).thenAnswer((_) async => _listing);
      },
      act: (cubit) async {
        cubit.initialize(null, mode: ListingMode.give);
        cubit.titleChanged('Śpioszki');
        cubit.categoryChanged('clothes');
        cubit.conditionChanged('good');
        cubit.brandChanged('H&M');
        cubit.districtChanged('LSM');
        cubit.phoneChanged('512 345 678');
        await cubit.save();
      },
      verify: (cubit) {
        expect(cubit.state.mode.isGiveAway, isTrue);
        expect(cubit.state.isSaved, isTrue);
        expect(cubit.state.errorKey, isNull);
        final draft =
            verify(
                  () => listingRepository.createListing('user-1', captureAny()),
                ).captured.single
                as ListingDraft;
        expect(draft.pricePln, 0);
      },
    );

    blocTest<ListingFormCubit, ListingFormState>(
      'save creates a wanted ad in buy mode without a budget',
      build: buildCubit,
      setUp: () {
        when(
          () => listingRepository.createListing(any(), any()),
        ).thenAnswer((_) async => _listing);
      },
      act: (cubit) async {
        cubit.initialize(null, mode: ListingMode.buy);
        cubit.titleChanged('Kupię wózek spacerowy');
        cubit.categoryChanged('strollers');
        cubit.conditionChanged('good');
        cubit.brandChanged('H&M');
        cubit.districtChanged('LSM');
        cubit.phoneChanged('512 345 678');
        await cubit.save();
      },
      verify: (cubit) {
        expect(cubit.state.mode.isWanted, isTrue);
        expect(cubit.state.isSaved, isTrue);
        expect(cubit.state.errorKey, isNull);
        final draft =
            verify(
                  () => listingRepository.createListing('user-1', captureAny()),
                ).captured.single
                as ListingDraft;
        expect(draft.pricePln, 0);
        expect(draft.isWanted, isTrue);
      },
    );

    blocTest<ListingFormCubit, ListingFormState>(
      'initializeOffer opens the form in offer mode',
      build: buildCubit,
      act: (cubit) => cubit.initializeOffer(
        wantedListingId: 'wanted-1',
        buyerId: 'buyer-1',
      ),
      verify: (cubit) {
        expect(cubit.state.isOffer, isTrue);
        expect(cubit.state.isEditing, isFalse);
        expect(cubit.state.mode, ListingMode.sell);
        expect(cubit.state.title, isEmpty);
      },
    );

    blocTest<ListingFormCubit, ListingFormState>(
      'save sends an offer instead of creating a listing',
      build: buildCubit,
      setUp: () {
        when(
          () => offerRepository.createOffer(
            buyerId: any(named: 'buyerId'),
            wantedListingId: any(named: 'wantedListingId'),
            draft: any(named: 'draft'),
          ),
        ).thenAnswer((_) async {});
      },
      act: (cubit) async {
        cubit.initializeOffer(
          wantedListingId: 'wanted-1',
          buyerId: 'buyer-1',
        );
        fillRequiredFields(cubit);
        await cubit.save();
      },
      verify: (cubit) {
        expect(cubit.state.isSaved, isTrue);
        expect(cubit.state.errorKey, isNull);
        final draft =
            verify(
                  () => offerRepository.createOffer(
                    buyerId: 'buyer-1',
                    wantedListingId: 'wanted-1',
                    draft: captureAny(named: 'draft'),
                  ),
                ).captured.single
                as ListingDraft;
        expect(draft.pricePln, 250);
        expect(draft.title, 'Wózek dziecięcy');
        verifyNever(() => listingRepository.createListing(any(), any()));
      },
    );

    blocTest<ListingFormCubit, ListingFormState>(
      'save cleans up offer photos when sending fails',
      build: buildCubit,
      setUp: () {
        when(
          () => photoRepository.uploadPhotos(
            userId: any(named: 'userId'),
            photos: any(named: 'photos'),
          ),
        ).thenAnswer((_) async => const ['https://cdn/new.jpg']);
        when(
          () => offerRepository.createOffer(
            buyerId: any(named: 'buyerId'),
            wantedListingId: any(named: 'wantedListingId'),
            draft: any(named: 'draft'),
          ),
        ).thenAnswer((_) async => throw Exception('network failed'));
      },
      act: (cubit) async {
        cubit.initializeOffer(
          wantedListingId: 'wanted-1',
          buyerId: 'buyer-1',
        );
        fillRequiredFields(cubit);
        cubit.addPhotos([Uint8List.fromList([1, 2, 3])]);
        await cubit.save();
      },
      verify: (cubit) {
        expect(cubit.state.isSaved, isFalse);
        expect(cubit.state.errorKey, 'network_error');
        verify(
          () => photoRepository.deletePhotos(const ['https://cdn/new.jpg']),
        ).called(1);
      },
    );

    blocTest<ListingFormCubit, ListingFormState>(
      'initialize derives give-away mode from a free listing',
      build: buildCubit,
      act: (cubit) => cubit.initialize(
        const ListingModel(
          id: 'free-1',
          title: 'Książki',
          pricePln: 0,
          district: 'LSM',
          category: 'books',
          condition: 'good',
          brand: 'other',
          phone: '512 345 678',
        ),
      ),
      verify: (cubit) {
        expect(cubit.state.mode.isGiveAway, isTrue);
        expect(cubit.state.price, '');
      },
    );

    blocTest<ListingFormCubit, ListingFormState>(
      'initialize derives buy mode from a wanted listing',
      build: buildCubit,
      act: (cubit) => cubit.initialize(
        const ListingModel(
          id: 'wanted-1',
          title: 'Kupię wózek spacerowy',
          pricePln: 300,
          district: 'LSM',
          category: 'strollers',
          condition: 'good',
          brand: 'other',
          phone: '512 345 678',
          isWanted: true,
        ),
      ),
      verify: (cubit) {
        expect(cubit.state.mode.isWanted, isTrue);
        expect(cubit.state.price, '');
      },
    );

    blocTest<ListingFormCubit, ListingFormState>(
      'save updates an existing listing',
      build: buildCubit,
      setUp: () {
        when(
          () => listingRepository.updateListing(any(), any()),
        ).thenAnswer((_) async => _listing);
      },
      act: (cubit) async {
        cubit.initialize(_listing);
        cubit.titleChanged('Nowy tytuł');
        await cubit.save();
      },
      verify: (cubit) {
        expect(cubit.state.isSaved, isTrue);
        verify(
          () => listingRepository.updateListing('listing-1', any()),
        ).called(1);
      },
    );

    blocTest<ListingFormCubit, ListingFormState>(
      'save removes photos deleted during editing',
      build: buildCubit,
      setUp: () {
        when(
          () => listingRepository.updateListing(any(), any()),
        ).thenAnswer((_) async => _listing);
      },
      act: (cubit) async {
        cubit.initialize(
          const ListingModel(
            id: 'listing-photos',
            title: 'Wózek',
            pricePln: 200,
            district: 'LSM',
            category: 'strollers',
            condition: 'good',
            brand: 'other',
            phone: '512 345 678',
            photoUrls: ['https://cdn/a.jpg', 'https://cdn/b.jpg'],
          ),
        );
        cubit.removeExistingPhoto(0);
        await cubit.save();
      },
      verify: (cubit) {
        expect(cubit.state.isSaved, isTrue);
        verify(
          () => photoRepository.deletePhotos(const ['https://cdn/a.jpg']),
        ).called(1);
      },
    );

    blocTest<ListingFormCubit, ListingFormState>(
      'save cleans up uploaded photos when the update fails',
      build: buildCubit,
      setUp: () {
        when(
          () => photoRepository.uploadPhotos(
            userId: any(named: 'userId'),
            photos: any(named: 'photos'),
          ),
        ).thenAnswer((_) async => const ['https://cdn/new.jpg']);
        when(
          () => listingRepository.updateListing(any(), any()),
        ).thenAnswer((_) async => throw Exception('network failed'));
      },
      act: (cubit) async {
        cubit.initialize(_listing);
        cubit.addPhotos([
          Uint8List.fromList([1, 2, 3]),
        ]);
        await cubit.save();
      },
      verify: (cubit) {
        expect(cubit.state.errorKey, 'network_error');
        verify(
          () => photoRepository.deletePhotos(const ['https://cdn/new.jpg']),
        ).called(1);
      },
    );

    blocTest<ListingFormCubit, ListingFormState>(
      'save uploads new photos and stores their URLs',
      build: buildCubit,
      setUp: () {
        when(
          () => photoRepository.uploadPhotos(
            userId: any(named: 'userId'),
            photos: any(named: 'photos'),
          ),
        ).thenAnswer((_) async => const ['https://cdn/photo-1.jpg']);
        when(
          () => listingRepository.createListing(any(), any()),
        ).thenAnswer((_) async => _listing);
      },
      act: (cubit) async {
        fillRequiredFields(cubit);
        cubit.addPhotos([
          Uint8List.fromList([1, 2, 3]),
        ]);
        await cubit.save();
      },
      verify: (cubit) {
        expect(cubit.state.isSaved, isTrue);
        final draft =
            verify(
                  () => listingRepository.createListing('user-1', captureAny()),
                ).captured.single
                as ListingDraft;
        expect(draft.photoCount, 1);
        expect(draft.photoUrls, ['https://cdn/photo-1.jpg']);
      },
    );

    blocTest<ListingFormCubit, ListingFormState>(
      'save reports missing required fields',
      build: buildCubit,
      act: (cubit) => cubit.save(),
      verify: (cubit) {
        expect(cubit.state.isSaved, isFalse);
        expect(cubit.state.errorKey, 'listing_form_title_required');
        verifyNever(() => listingRepository.createListing(any(), any()));
      },
    );

    blocTest<ListingFormCubit, ListingFormState>(
      'save surfaces repository errors',
      build: buildCubit,
      setUp: () {
        when(
          () => listingRepository.createListing(any(), any()),
        ).thenAnswer((_) async => throw Exception('network failed'));
      },
      act: (cubit) async {
        fillRequiredFields(cubit);
        await cubit.save();
      },
      verify: (cubit) {
        expect(cubit.state.isSaved, isFalse);
        expect(cubit.state.isSaving, isFalse);
        expect(cubit.state.errorKey, 'network_error');
      },
    );

    blocTest<ListingFormCubit, ListingFormState>(
      'suggest fills an empty category and description',
      build: buildCubit,
      setUp: () {
        when(
          () => suggestionRepository.suggest(
            title: any(named: 'title'),
            mode: any(named: 'mode'),
          ),
        ).thenAnswer(
          (_) async => const ListingSuggestion(
            category: 'strollers',
            subcategory: '3w1',
            description: 'Wózek w dobrym stanie, odbiór w Lublinie.',
          ),
        );
      },
      act: (cubit) async {
        cubit.titleChanged('Wózek 3w1');
        await cubit.suggest();
      },
      verify: (cubit) {
        verify(
          () => suggestionRepository.suggest(
            title: 'Wózek 3w1',
            mode: ListingMode.sell,
          ),
        ).called(1);
        expect(cubit.state.isSuggesting, isFalse);
        expect(cubit.state.category, 'strollers');
        expect(cubit.state.subcategory, '3w1');
        expect(
          cubit.state.description,
          'Wózek w dobrym stanie, odbiór w Lublinie.',
        );
      },
    );

    blocTest<ListingFormCubit, ListingFormState>(
      'suggest keeps what the user already typed',
      build: buildCubit,
      setUp: () {
        when(
          () => suggestionRepository.suggest(
            title: any(named: 'title'),
            mode: any(named: 'mode'),
          ),
        ).thenAnswer(
          (_) async => const ListingSuggestion(
            category: 'toys',
            description: 'Propozycja AI.',
          ),
        );
      },
      act: (cubit) async {
        cubit.titleChanged('Klocki LEGO');
        cubit.categoryChanged('other');
        cubit.descriptionChanged('Mój własny opis.');
        await cubit.suggest();
      },
      verify: (cubit) {
        expect(cubit.state.category, 'other');
        expect(cubit.state.description, 'Mój własny opis.');
      },
    );

    blocTest<ListingFormCubit, ListingFormState>(
      'suggest does nothing without a title',
      build: buildCubit,
      act: (cubit) => cubit.suggest(),
      verify: (cubit) {
        verifyNever(
          () => suggestionRepository.suggest(
            title: any(named: 'title'),
            mode: any(named: 'mode'),
          ),
        );
        expect(cubit.state.isSuggesting, isFalse);
      },
    );

    blocTest<ListingFormCubit, ListingFormState>(
      'suggest reports an unavailable provider',
      build: buildCubit,
      setUp: () {
        when(
          () => suggestionRepository.suggest(
            title: any(named: 'title'),
            mode: any(named: 'mode'),
          ),
        ).thenAnswer(
          (_) async => throw StateError('suggestion_not_configured'),
        );
      },
      act: (cubit) async {
        cubit.titleChanged('Wózek 3w1');
        await cubit.suggest();
      },
      verify: (cubit) {
        expect(cubit.state.isSuggesting, isFalse);
        expect(
          cubit.state.errorKey,
          'listing_form_suggestion_unavailable',
        );
      },
    );

    blocTest<ListingFormCubit, ListingFormState>(
      'suggest reports a rate limit separately',
      build: buildCubit,
      setUp: () {
        when(
          () => suggestionRepository.suggest(
            title: any(named: 'title'),
            mode: any(named: 'mode'),
          ),
        ).thenAnswer(
          (_) async => throw StateError('suggestion_rate_limited'),
        );
      },
      act: (cubit) async {
        cubit.titleChanged('Wózek 3w1');
        await cubit.suggest();
      },
      verify: (cubit) {
        expect(
          cubit.state.errorKey,
          'listing_form_suggestion_rate_limited',
        );
      },
    );

    blocTest<ListingFormCubit, ListingFormState>(
      'save stores a manually typed brand, defects and swap request',
      build: buildCubit,
      setUp: () {
        when(
          () => listingRepository.createListing(any(), any()),
        ).thenAnswer((_) async => _listing);
      },
      act: (cubit) async {
        cubit.initialize(null, mode: ListingMode.give);
        cubit.titleChanged('Klocki');
        cubit.categoryChanged('toys');
        cubit.conditionChanged('good');
        cubit.brandChanged('other');
        cubit.customBrandChanged('Kubota');
        cubit.districtChanged('LSM');
        cubit.phoneChanged('512 345 678');
        cubit.defectsChanged('Rysa na obudowie');
        cubit.swapForChanged('Puzzle');
        await cubit.save();
      },
      verify: (cubit) {
        expect(cubit.state.isSaved, isTrue);
        final draft =
            verify(
                  () => listingRepository.createListing('user-1', captureAny()),
                ).captured.single
                as ListingDraft;
        expect(draft.brand, 'Kubota');
        expect(draft.defects, 'Rysa na obudowie');
        expect(draft.swapFor, 'Puzzle');
      },
    );

    blocTest<ListingFormCubit, ListingFormState>(
      'brandChanged to other clears the previous brand',
      build: buildCubit,
      act: (cubit) {
        cubit.brandChanged('H&M');
        cubit.brandChanged('other');
      },
      verify: (cubit) {
        expect(cubit.state.brand, isEmpty);
        expect(cubit.state.isCustomBrand, isTrue);
      },
    );

    blocTest<ListingFormCubit, ListingFormState>(
      'initialize opens a saved unknown brand in the custom field',
      build: buildCubit,
      act: (cubit) => cubit.initialize(
        const ListingModel(
          id: 'custom-1',
          title: 'Wózek',
          pricePln: 0,
          district: 'LSM',
          category: 'strollers',
          condition: 'good',
          brand: 'Kubota',
          defects: 'Brak folii',
          swapFor: 'Klocki',
        ),
      ),
      verify: (cubit) {
        expect(cubit.state.isCustomBrand, isTrue);
        expect(cubit.state.brand, 'Kubota');
        expect(cubit.state.defects, 'Brak folii');
        expect(cubit.state.swapFor, 'Klocki');
      },
    );
  });
}
