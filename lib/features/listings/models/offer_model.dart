import 'package:freezed_annotation/freezed_annotation.dart';

part 'offer_model.freezed.dart';

enum OfferStatus {
  pending,
  accepted,
  rejected;

  static OfferStatus fromDb(String value) => switch (value) {
    'accepted' => OfferStatus.accepted,
    'rejected' => OfferStatus.rejected,
    _ => OfferStatus.pending,
  };

  String get dbValue => name;
}

/// An offer sent from a wanted ad ("Kupię" -> "Mam to"). The buyer who authored
/// the wanted ad owns the offer and decides whether to accept it.
@freezed
abstract class OfferModel with _$OfferModel {
  const factory OfferModel({
    required String id,
    @Default('') String wantedListingId,
    @Default('') String buyerId,
    @Default('') String sellerId,
    @Default('') String title,
    @Default('') String description,
    @Default(0) int pricePln,
    @Default('') String district,
    @Default('') String category,
    @Default('') String subcategory,
    @Default('') String condition,
    @Default('') String brand,
    @Default('') String defects,
    @Default('') String swapFor,
    @Default('') String phone,
    @Default(<String>[]) List<String> photoUrls,
    @Default(OfferStatus.pending) OfferStatus status,
    DateTime? createdAt,
    DateTime? decidedAt,
  }) = _OfferModel;
}
