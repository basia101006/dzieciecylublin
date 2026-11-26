import 'package:freezed_annotation/freezed_annotation.dart';

part 'listing_model.freezed.dart';

/// Lifecycle of a marketplace listing owned by the current user.
enum ListingStatus { active, finished, reserved }

/// A listing can be bumped back to the top of the feed after this period.
const Duration listingRefreshInterval = Duration(days: 14);

@freezed
abstract class ListingModel with _$ListingModel {
  const ListingModel._();

  const factory ListingModel({
    required String id,
    required String title,
    required int pricePln,
    required String district,
    @Default('') String sellerId,
    @Default(ListingStatus.active) ListingStatus status,
    String? reservedForName,
    DateTime? createdAt,
    @Default('') String gender,
    @Default('') String color,
    @Default('') String size,
    @Default('') String category,
    @Default('') String subcategory,
    @Default(false) bool isNew,
    @Default(false) bool isWanted,
    @Default('') String description,
    @Default('') String phone,
    @Default('') String brand,
    @Default('') String condition,
    @Default('') String defects,
    @Default('') String swapFor,
    @Default(0) int photoCount,
    @Default(<String>[]) List<String> photoUrls,
    @Default(0) int views,
    @Default(0) int watchedCount,
  }) = _ListingModel;

  /// Refresh is only offered for active listings older than two weeks.
  bool get canBeRefreshed {
    final created = createdAt;
    if (created == null || status != ListingStatus.active) return false;
    return DateTime.now().difference(created) >= listingRefreshInterval;
  }
}
