import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../shared/error_messages.dart';
import '../../data/repositories/listing_repository.dart';
import '../../models/listing_model.dart';

part 'listing_by_id_cubit.freezed.dart';

@freezed
abstract class ListingByIdState with _$ListingByIdState {
  const factory ListingByIdState({
    @Default(true) bool isLoading,
    ListingModel? listing,
    String? errorKey,
  }) = _ListingByIdState;
}

/// Loads a single listing by id for deep links such as notifications.
@injectable
class ListingByIdCubit extends Cubit<ListingByIdState> {
  ListingByIdCubit(@factoryParam this.listingId, this._repository)
    : super(const ListingByIdState()) {
    _load();
  }

  final String listingId;
  final ListingRepository _repository;

  Future<void> _load() async {
    emit(state.copyWith(isLoading: true, errorKey: null));
    try {
      final listing = await _repository.fetchListing(listingId);
      if (isClosed) return;
      emit(state.copyWith(isLoading: false, listing: listing));
    } catch (error, stackTrace) {
      debugPrint('❌ [ListingByIdCubit] load error: $error');
      debugPrintStack(stackTrace: stackTrace);
      if (isClosed) return;
      emit(state.copyWith(isLoading: false, errorKey: mapErrorToKey(error)));
    }
  }

  /// Safe to call repeatedly; concurrent loads are ignored.
  void retry() {
    if (state.isLoading) return;
    _load();
  }
}
