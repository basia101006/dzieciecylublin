/// A listing hold created by a buyer. The seller sees the name from the
/// listing row; the buyer only needs to know how long the hold lasts.
class ListingReservation {
  const ListingReservation({
    required this.listingId,
    required this.reservedUntil,
  });

  final String listingId;
  final DateTime reservedUntil;

  bool isActiveAt(DateTime now) => reservedUntil.isAfter(now);
}
