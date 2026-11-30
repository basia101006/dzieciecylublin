import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../app/session/data/repositories/session_repository.dart';
import '../../../../app/session/models/session_status_model.dart';
import '../../../../shared/error_messages.dart';
import '../../data/repositories/listing_photo_repository.dart';
import '../../data/repositories/listing_repository.dart';
import '../../data/repositories/listing_suggestion_repository.dart';
import '../../data/repositories/offer_repository.dart';
import '../../models/listing_draft.dart';
import '../../models/listing_filter_options.dart';
import '../../models/listing_mode.dart';
import '../../models/listing_model.dart';

part 'listing_form_cubit.freezed.dart';

@freezed
abstract class ListingFormState with _$ListingFormState {
  const factory ListingFormState({
    @Default('') String title,
    @Default('') String description,
    @Default('') String district,
    @Default('') String phone,
    @Default('') String price,
    @Default('') String category,
    @Default('') String subcategory,
    @Default('') String condition,
    @Default('') String brand,
    @Default(false) bool isCustomBrand,
    @Default('') String defects,
    @Default('') String swapFor,
    @Default(<Uint8List>[]) List<Uint8List> photos,
    @Default(<String>[]) List<String> existingPhotoUrls,
    @Default(false) bool isEditing,
    @Default(ListingMode.sell) ListingMode mode,
    /// The form was opened from a wanted ad to send an offer instead of
    /// creating a listing.
    @Default(false) bool isOffer,
    @Default(false) bool isSaving,
    @Default(false) bool isSuggesting,
    @Default(false) bool isSaved,
    String? errorKey,
  }) = _ListingFormState;
}

/// Create/edit form for a marketplace listing. The screen owns the text
/// controllers and mirrors every change here so validation and saving stay
/// testable.
@injectable
class ListingFormCubit extends Cubit<ListingFormState> {
  ListingFormCubit(
    this._sessionRepository,
    this._listingRepository,
    this._photoRepository,
    this._suggestionRepository,
    this._offerRepository,
  ) : super(const ListingFormState());

  final SessionRepository _sessionRepository;
  final ListingRepository _listingRepository;
  final ListingPhotoRepository _photoRepository;
  final ListingSuggestionRepository _suggestionRepository;
  final OfferRepository _offerRepository;

  String? _editingId;
  List<String> _originalPhotoUrls = const [];
  String? _offerWantedListingId;
  String? _offerBuyerId;

  /// Prefills the form when editing. Safe to call with null for a new listing.
  /// Without an explicit mode, an existing free listing stays in give-away
  /// mode and a wanted ad stays in buy mode so editing never changes the kind
  /// of listing.
  void initialize(ListingModel? listing, {ListingMode? mode}) {
    final resolvedMode = mode ?? _modeFor(listing);
    _editingId = listing?.id;
    _originalPhotoUrls = [...?listing?.photoUrls];
    _offerWantedListingId = null;
    _offerBuyerId = null;
    if (listing == null) {
      if (resolvedMode != ListingMode.sell || state.isOffer) {
        emit(state.copyWith(mode: resolvedMode, isOffer: false));
      }
      return;
    }
    emit(
      state.copyWith(
        isEditing: true,
        isOffer: false,
        mode: resolvedMode,
        title: listing.title,
        description: listing.description,
        district: listing.district,
        phone: listing.phone,
        price: resolvedMode == ListingMode.sell
            ? listing.pricePln.toString()
            : '',
        category: listing.category,
        subcategory: listing.subcategory,
        condition: listing.condition,
        brand: listing.brand,
        // A saved brand that is not in the fixed list was typed by the user,
        // so the form must reopen in the free-text mode.
        isCustomBrand:
            listing.brand.isNotEmpty &&
            !listingBrandOptions.contains(listing.brand),
        defects: listing.defects,
        swapFor: listing.swapFor,
        existingPhotoUrls: listing.photoUrls,
      ),
    );
  }

  /// Opens the same form in offer mode. The buyer is the author of the wanted
  /// ad, so the RPC can attribute the offer without trusting client input.
  void initializeOffer({
    required String wantedListingId,
    required String buyerId,
  }) {
    _editingId = null;
    _originalPhotoUrls = const [];
    _offerWantedListingId = wantedListingId;
    _offerBuyerId = buyerId;
    emit(
      const ListingFormState(
        isOffer: true,
        mode: ListingMode.sell,
      ),
    );
  }

  ListingMode _modeFor(ListingModel? listing) {
    if (listing == null) return ListingMode.sell;
    if (listing.isWanted) return ListingMode.buy;
    if (listing.pricePln == 0) return ListingMode.give;
    return ListingMode.sell;
  }

  void titleChanged(String value) =>
      emit(state.copyWith(title: value, errorKey: null));

  void descriptionChanged(String value) =>
      emit(state.copyWith(description: value, errorKey: null));

  void districtChanged(String value) =>
      emit(state.copyWith(district: value, errorKey: null));

  void phoneChanged(String value) =>
      emit(state.copyWith(phone: value, errorKey: null));

  void priceChanged(String value) =>
      emit(state.copyWith(price: value, errorKey: null));

  void categoryChanged(String value) =>
      emit(state.copyWith(category: value, subcategory: '', errorKey: null));

  void subcategoryChanged(String value) =>
      emit(state.copyWith(subcategory: value, errorKey: null));

  void conditionChanged(String value) =>
      emit(state.copyWith(condition: value, errorKey: null));

  void brandChanged(String value) {
    // "Other brand" switches the dropdown to free text; the typed value is
    // stored instead of the placeholder slug.
    if (value == 'other') {
      emit(state.copyWith(brand: '', isCustomBrand: true, errorKey: null));
      return;
    }
    emit(state.copyWith(brand: value, isCustomBrand: false, errorKey: null));
  }

  void customBrandChanged(String value) =>
      emit(state.copyWith(brand: value, isCustomBrand: true, errorKey: null));

  void defectsChanged(String value) =>
      emit(state.copyWith(defects: value, errorKey: null));

  void swapForChanged(String value) =>
      emit(state.copyWith(swapFor: value, errorKey: null));

  /// Asks the AI for a category and description based on the title. Fields the
  /// user already filled are never overwritten.
  Future<void> suggest() async {
    if (state.isSuggesting || state.isSaving) return;
    final title = state.title.trim();
    if (title.isEmpty) return;

    emit(state.copyWith(isSuggesting: true, errorKey: null));
    try {
      final suggestion = await _suggestionRepository.suggest(
        title: title,
        mode: state.mode,
      );
      if (isClosed) return;
      final fillCategory = state.category.isEmpty;
      emit(
        state.copyWith(
          isSuggesting: false,
          category: fillCategory ? suggestion.category : state.category,
          subcategory: fillCategory ? suggestion.subcategory : state.subcategory,
          description: state.description.trim().isEmpty
              ? suggestion.description
              : state.description,
        ),
      );
    } on StateError catch (error) {
      debugPrint('❌ [ListingFormCubit] suggest error: ${error.message}');
      if (isClosed) return;
      final key = switch (error.message) {
        'suggestion_rate_limited' =>
          'listing_form_suggestion_rate_limited',
        _ => 'listing_form_suggestion_unavailable',
      };
      emit(state.copyWith(isSuggesting: false, errorKey: key));
    } catch (error, stackTrace) {
      debugPrint('❌ [ListingFormCubit] suggest error: $error');
      debugPrintStack(stackTrace: stackTrace);
      if (!isClosed) {
        emit(
          state.copyWith(
            isSuggesting: false,
            errorKey: 'listing_form_suggestion_unavailable',
          ),
        );
      }
    }
  }

  void addPhotos(List<Uint8List> photos) {
    if (photos.isEmpty) return;
    final limit = 5 - state.existingPhotoUrls.length;
    if (limit <= 0) return;
    final merged = [
      ...state.photos,
      ...photos,
    ].take(limit).toList(growable: false);
    emit(state.copyWith(photos: merged, errorKey: null));
  }

  void removePhoto(int index) {
    if (index < 0 || index >= state.photos.length) return;
    final photos = [...state.photos]..removeAt(index);
    emit(state.copyWith(photos: photos));
  }

  void removeExistingPhoto(int index) {
    if (index < 0 || index >= state.existingPhotoUrls.length) return;
    final urls = [...state.existingPhotoUrls]..removeAt(index);
    emit(state.copyWith(existingPhotoUrls: urls));
  }

  Future<void> save() async {
    if (state.isSaving) return;

    final validationKey = _validate();
    if (validationKey != null) {
      emit(state.copyWith(errorKey: validationKey));
      return;
    }

    final userId = _sessionRepository.current.sessionOrNull?.userId;
    if (userId == null) {
      emit(state.copyWith(errorKey: 'profile_session_missing'));
      return;
    }

    final offerWantedListingId = _offerWantedListingId;
    final offerBuyerId = _offerBuyerId;
    if (state.isOffer &&
        (offerWantedListingId == null || offerBuyerId == null)) {
      emit(state.copyWith(errorKey: 'offer_target_missing'));
      return;
    }

    emit(state.copyWith(isSaving: true, errorKey: null));
    var uploadedUrls = const <String>[];
    try {
      uploadedUrls = await _photoRepository.uploadPhotos(
        userId: userId,
        photos: state.photos,
      );
      final photoUrls = [...state.existingPhotoUrls, ...uploadedUrls];

      final draft = ListingDraft(
        title: state.title.trim(),
        description: state.description.trim(),
        pricePln: state.mode == ListingMode.sell
            ? int.tryParse(state.price.trim()) ?? 0
            : 0,
        district: state.district,
        category: state.category,
        subcategory: state.subcategory,
        condition: state.condition,
        brand: state.brand,
        defects: state.defects.trim(),
        swapFor: state.swapFor.trim(),
        phone: state.phone.trim(),
        color: '',
        photoCount: photoUrls.length,
        photoUrls: photoUrls,
        isWanted: state.mode.isWanted,
      );

      final editingId = _editingId;
      if (state.isOffer) {
        await _offerRepository.createOffer(
          buyerId: offerBuyerId!,
          wantedListingId: offerWantedListingId!,
          draft: draft,
        );
      } else if (editingId != null) {
        await _listingRepository.updateListing(editingId, draft);
        await _deleteRemovedPhotos();
      } else {
        await _listingRepository.createListing(userId, draft);
      }

      if (!isClosed) {
        emit(state.copyWith(isSaving: false, isSaved: true));
      }
    } catch (error, stackTrace) {
      debugPrint('❌ [ListingFormCubit] save error: $error');
      debugPrintStack(stackTrace: stackTrace);
      // The listing was not stored, so freshly uploaded files are orphans.
      await _deletePhotosQuietly(uploadedUrls);
      if (!isClosed) {
        emit(state.copyWith(isSaving: false, errorKey: mapErrorToKey(error)));
      }
    }
  }

  Future<void> _deleteRemovedPhotos() async {
    final removed = _originalPhotoUrls
        .where((url) => !state.existingPhotoUrls.contains(url))
        .toList(growable: false);
    await _deletePhotosQuietly(removed);
  }

  Future<void> _deletePhotosQuietly(List<String> urls) async {
    if (urls.isEmpty) return;
    try {
      await _photoRepository.deletePhotos(urls);
    } catch (error) {
      // The listing itself is saved correctly; stale files are not fatal.
      debugPrint('❌ [ListingFormCubit] deletePhotos error: $error');
    }
  }

  String? _validate() {
    if (state.title.trim().isEmpty) return 'listing_form_title_required';
    if (state.category.isEmpty) return 'listing_form_category_required';
    if (state.condition.isEmpty) return 'listing_form_condition_required';
    if (state.brand.isEmpty) return 'listing_form_brand_required';
    if (state.district.isEmpty) return 'listing_form_district_required';
    if (state.phone.trim().isEmpty) return 'listing_form_phone_required';
    if (state.mode == ListingMode.sell) {
      if (state.price.trim().isEmpty) return 'listing_form_price_required';
      if (int.tryParse(state.price.trim()) == null) {
        return 'listing_form_price_invalid';
      }
    }
    return null;
  }
}
