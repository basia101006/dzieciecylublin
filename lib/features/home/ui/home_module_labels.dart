import 'package:flutter/material.dart';

import '../../../l10n/l10n.dart';
import '../models/home_module.dart';

String homeModuleLabel(AppLocalizations l10n, HomeModule module) {
  return switch (module) {
    HomeModule.salesPlatform => l10n.homeCategorySalesPlatform,
    HomeModule.attractions => l10n.homeCategoryAttractions,
    HomeModule.events => l10n.homeCategoryEvents,
    HomeModule.education => l10n.homeCategoryEducation,
    HomeModule.stationaryShops => l10n.homeCategoryStationaryShops,
    HomeModule.chatter => l10n.homeCategoryChatter,
    HomeModule.healthcare => l10n.homeCategoryHealthcare,
    HomeModule.tutoring => l10n.homeCategoryTutoring,
    HomeModule.extracurricular => l10n.homeCategoryExtracurricular,
    HomeModule.nannies => l10n.homeCategoryNannies,
  };
}

IconData homeModuleIcon(HomeModule module) {
  return switch (module) {
    HomeModule.salesPlatform => Icons.trending_up,
    HomeModule.attractions => Icons.star,
    HomeModule.events => Icons.calendar_today,
    HomeModule.education => Icons.school,
    HomeModule.stationaryShops => Icons.store,
    HomeModule.chatter => Icons.chat,
    HomeModule.healthcare => Icons.medical_services,
    HomeModule.tutoring => Icons.person,
    HomeModule.extracurricular => Icons.autorenew,
    HomeModule.nannies => Icons.child_care,
  };
}
