import 'package:freezed_annotation/freezed_annotation.dart';

part 'purchase_model.freezed.dart';

/// A snapshot of a listing the current user bought with "Buy now". The listing
/// may later be removed or reactivated, so the purchase keeps its own copy of
/// the fields needed to render the history.
@freezed
abstract class PurchaseModel with _$PurchaseModel {
  const factory PurchaseModel({
    required String id,
    required String listingId,
    @Default('') String sellerId,
    @Default('') String title,
    @Default(0) int pricePln,
    @Default('') String photoUrl,
    @Default('') String district,
    @Default('') String category,
    DateTime? receivedAt,
    DateTime? createdAt,
  }) = _PurchaseModel;
}
