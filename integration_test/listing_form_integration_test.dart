import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:myapp/core/di/injection.dart';
import 'package:myapp/features/listings/models/listing_model.dart';
import 'package:myapp/features/listings/presentation/cubit/listing_form_cubit.dart';
import 'package:myapp/features/listings/presentation/ui/listing_form_screen.dart';
import 'package:myapp/l10n/l10n.dart';
import 'package:myapp/shared/error_messages.dart';

import 'support/test_harness.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  late AppLocalizations en;
  late MockSessionRepository sessionRepository;
  late MockListingRepository listingRepository;
  late MockListingPhotoRepository photoRepository;
  late MockListingSuggestionRepository suggestionRepository;
  late MockOfferRepository offerRepository;

  setUpAll(() async {
    en = await loadEnglishLocalizations();
    registerIntegrationTestFallbacks();
    registerFallbackValue(const <Uint8List>[]);
  });

  setUp(() async {
    await resetAppGetIt();
    sessionRepository = MockSessionRepository();
    listingRepository = MockListingRepository();
    photoRepository = MockListingPhotoRepository();
    suggestionRepository = MockListingSuggestionRepository();
    offerRepository = MockOfferRepository();

    when(
      () => sessionRepository.current,
    ).thenReturn(testAuthenticatedStatus());

    getIt.registerFactory<ListingFormCubit>(
      () => ListingFormCubit(
        sessionRepository,
        listingRepository,
        photoRepository,
        suggestionRepository,
        offerRepository,
      ),
    );
  });

  tearDown(() async {
    await resetAppGetIt();
  });

  testWidgets(
    'new listing form blocks save until required fields are filled',
    (tester) async {
      when(
        () => photoRepository.uploadPhotos(
          userId: any(named: 'userId'),
          photos: any(named: 'photos'),
        ),
      ).thenAnswer((_) async => const <String>[]);

      await tester.pumpWidget(
        wrapWithTestApp(home: const _FormHost(screen: ListingFormScreen())),
      );
      await pumpFrames(tester);

      await tester.tap(find.byKey(const ValueKey('open-form')));
      await pumpFrames(tester);

      final save = find.byKey(const ValueKey('form-save'));
      await tester.ensureVisible(save);
      await tester.pump();
      await tester.tap(save);
      await pumpFrames(tester);

      expect(
        find.text(messageForErrorKey(en, 'listing_form_title_required')),
        findsOneWidget,
      );
      verifyNever(() => listingRepository.createListing(any(), any()));
      verifyNever(() => listingRepository.updateListing(any(), any()));
    },
    timeout: const Timeout(Duration(seconds: 60)),
  );

  testWidgets(
    'editing a prefilled listing saves through the repository',
    (tester) async {
      const listing = ListingModel(
        id: 'l1',
        title: 'Rower dziecięcy',
        pricePln: 120,
        district: 'Lublin',
        sellerId: 'user-1',
        category: 'toys',
        condition: 'good',
        brand: 'Kross',
        phone: '123456789',
        description: 'Rower w dobrym stanie',
      );

      when(
        () => photoRepository.uploadPhotos(
          userId: any(named: 'userId'),
          photos: any(named: 'photos'),
        ),
      ).thenAnswer((_) async => const <String>[]);
      when(
        () => listingRepository.updateListing('l1', any()),
      ).thenAnswer((_) async => listing);

      await tester.pumpWidget(
        wrapWithTestApp(
          home: const _FormHost(screen: ListingFormScreen(initial: listing)),
        ),
      );
      await pumpFrames(tester);

      await tester.tap(find.byKey(const ValueKey('open-form')));
      await pumpFrames(tester);

      final save = find.byKey(const ValueKey('form-save'));
      await tester.ensureVisible(save);
      await tester.pump();
      await tester.tap(save);
      await pumpFrames(tester);

      verify(() => listingRepository.updateListing('l1', any())).called(1);
      verify(
        () => photoRepository.uploadPhotos(
          userId: 'user-1',
          photos: any(named: 'photos'),
        ),
      ).called(1);
    },
    timeout: const Timeout(Duration(seconds: 60)),
  );
}

class _FormHost extends StatelessWidget {
  const _FormHost({required this.screen});

  final Widget screen;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Builder(
          builder: (context) => ElevatedButton(
            key: const ValueKey('open-form'),
            onPressed: () => Navigator.of(context).push<void>(
              MaterialPageRoute<void>(builder: (_) => screen),
            ),
            child: const Text('open'),
          ),
        ),
      ),
    );
  }
}
