enum ReservationStatus { pending, accepted, rejected }

/// A buyer's request to hold a listing. The buyer sees their own request and
/// the seller sees every request for their listings. Listing details are copied
/// at request time so the seller can decide even after the listing is edited.
class ListingReservation {
  const ListingReservation({
    this.id = '',
    required this.listingId,
    this.reservedUntil,
    this.status = ReservationStatus.accepted,
    this.reserverId = '',
    this.sellerId = '',
    this.reserverName = '',
    this.listingTitle = '',
    this.pricePln = 0,
    this.district = '',
    this.category = '',
    this.photoUrl = '',
  });

  final String id;
  final String listingId;

  /// Only an accepted reservation has an end time. A pending request does not
  /// block the listing, so it has no countdown.
  final DateTime? reservedUntil;
  final ReservationStatus status;
  final String reserverId;
  final String sellerId;
  final String reserverName;
  final String listingTitle;
  final int pricePln;
  final String district;
  final String category;
  final String photoUrl;

  bool get isPending => status == ReservationStatus.pending;

  bool get isAccepted => status == ReservationStatus.accepted;

  bool isActiveAt(DateTime now) =>
      isAccepted && (reservedUntil?.isAfter(now) ?? false);
}
