/// Modules shown on the home screen. The sales platform is the only free
/// module; every other module unlocks with the single `pro` entitlement.
enum HomeModule {
  salesPlatform,
  attractions,
  events,
  education,
  stationaryShops,
  chatter,
  healthcare,
  tutoring,
  extracurricular,
  nannies;

  bool get requiresPro => this != HomeModule.salesPlatform;

  /// Modules that are not built yet stay visible but cannot be opened, even
  /// for Pro users, so we never sell access to a placeholder.
  bool get isAvailable => this == HomeModule.salesPlatform;

  bool get isComingSoon => !isAvailable;
}

/// Single source of truth for module access. Kept pure so the rule is easy to
/// test and can be reused by the router and future module entry points.
bool canOpenModule(HomeModule module, bool? isPro) {
  return module.isAvailable && (!module.requiresPro || isPro == true);
}
