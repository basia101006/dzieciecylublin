/// Which part of the sales platform a screen serves. The give-away section
/// shares the whole feed UI with selling and differs only in the price rule:
/// free listings use `pricePln == 0`.
enum ListingMode {
  sell,
  give;

  bool get isGiveAway => this == ListingMode.give;
}
