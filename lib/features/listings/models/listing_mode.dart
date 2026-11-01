/// Which part of the sales platform a screen serves. All three sections share
/// the same feed UI and only differ in what they show and how the form behaves:
/// `give` listings are free (`pricePln == 0`), `buy` listings are wanted ads.
enum ListingMode {
  sell,
  give,
  buy;

  bool get isGiveAway => this == ListingMode.give;

  bool get isWanted => this == ListingMode.buy;
}
