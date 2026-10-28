import 'package:freezed_annotation/freezed_annotation.dart';

part 'listing_model.freezed.dart';

/// Lifecycle of a marketplace listing owned by the current user.
enum ListingStatus { active, finished, reserved }

@freezed
abstract class ListingModel with _$ListingModel {
  const factory ListingModel({
    required String id,
    required String title,
    required int pricePln,
    required String district,
    @Default(ListingStatus.active) ListingStatus status,
    String? reservedForName,
    DateTime? createdAt,
    @Default('') String gender,
    @Default('') String color,
    @Default('') String size,
    @Default('') String category,
    @Default(false) bool isNew,
    @Default(0) double distanceKm,
  }) = _ListingModel;
}
