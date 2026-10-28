import 'package:flutter/material.dart';

import '../../../l10n/l10n.dart';
import 'sell_screen.dart';

/// Finalny ekran główny: 10 kategorii z priorytetem Platformy Sprzedażowej.
/// Brak nagłówka i tekstów wprowadzających — fokus pozostaje na kategoriach.
class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onOpenProfile,
    required this.onOpenChat,
    required this.onOpenMyListings,
  });

  /// Profil otwierany z ekranów kategorii. Przekazywane z warstwy `app`, aby
  /// feature `home` nie importował bezpośrednio feature `profiles`.
  final VoidCallback onOpenProfile;

  /// Czat otwierany z dolnej nawigacji platformy sprzedażowej.
  final VoidCallback onOpenChat;

  /// Lista ogłoszeń użytkownika otwierana z platformy sprzedażowej.
  final VoidCallback onOpenMyListings;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: _CategoryCloud(
          onOpenProfile: onOpenProfile,
          onOpenChat: onOpenChat,
          onOpenMyListings: onOpenMyListings,
        ),
      ),
    );
  }
}

/// Identyfikatory kategorii. Stabilne klucze ułatwią późniejsze podpięcie
/// Cubit/Repository, gdy kategorie przestaną być danymi lokalnymi.
enum _HomeCategoryId {
  salesPlatform,
  attractions,
  events,
  education,
  stationaryShops,
  chatter,
  healthcare,
  tutoring,
  extracurricular,
  nannies,
}

class _HomeCategory {
  const _HomeCategory(this.id, this.icon);

  final _HomeCategoryId id;
  final IconData icon;

  String label(AppLocalizations l10n) => switch (id) {
        _HomeCategoryId.salesPlatform => l10n.homeCategorySalesPlatform,
        _HomeCategoryId.attractions => l10n.homeCategoryAttractions,
        _HomeCategoryId.events => l10n.homeCategoryEvents,
        _HomeCategoryId.education => l10n.homeCategoryEducation,
        _HomeCategoryId.stationaryShops => l10n.homeCategoryStationaryShops,
        _HomeCategoryId.chatter => l10n.homeCategoryChatter,
        _HomeCategoryId.healthcare => l10n.homeCategoryHealthcare,
        _HomeCategoryId.tutoring => l10n.homeCategoryTutoring,
        _HomeCategoryId.extracurricular => l10n.homeCategoryExtracurricular,
        _HomeCategoryId.nannies => l10n.homeCategoryNannies,
      };
}

const List<_HomeCategory> _homeCategories = [
  _HomeCategory(_HomeCategoryId.salesPlatform, Icons.trending_up),
  _HomeCategory(_HomeCategoryId.attractions, Icons.star),
  _HomeCategory(_HomeCategoryId.events, Icons.calendar_today),
  _HomeCategory(_HomeCategoryId.education, Icons.school),
  _HomeCategory(_HomeCategoryId.stationaryShops, Icons.store),
  _HomeCategory(_HomeCategoryId.chatter, Icons.chat),
  _HomeCategory(_HomeCategoryId.healthcare, Icons.medical_services),
  _HomeCategory(_HomeCategoryId.tutoring, Icons.person),
  _HomeCategory(_HomeCategoryId.extracurricular, Icons.autorenew),
  _HomeCategory(_HomeCategoryId.nannies, Icons.child_care),
];

class _CategoryCloud extends StatelessWidget {
  const _CategoryCloud({
    required this.onOpenProfile,
    required this.onOpenChat,
    required this.onOpenMyListings,
  });

  final VoidCallback onOpenProfile;
  final VoidCallback onOpenChat;
  final VoidCallback onOpenMyListings;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Wrap(
          alignment: WrapAlignment.center,
          spacing: 16,
          runSpacing: 16,
          children: [
            for (final category in _homeCategories)
              _CategoryChip(
                label: category.label(l10n),
                icon: category.icon,
                onTap: category.id == _HomeCategoryId.salesPlatform
                    ? () => showDialog<void>(
                          context: context,
                          builder: (_) => _SellOptionsDialog(
                            onOpenProfile: onOpenProfile,
                            onOpenChat: onOpenChat,
                            onOpenMyListings: onOpenMyListings,
                          ),
                        )
                    : null,
              ),
          ],
        ),
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
    required this.label,
    required this.icon,
    this.onTap,
  });

  final String label;
  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(32),
      child: Chip(
        label: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.white, size: 20),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        backgroundColor: Colors.blue,
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(32),
        ),
      ),
    );
  }
}

/// Dialog wyboru trybu Platformy Sprzedażowej.
/// "Sprzedam" otwiera ekran z wyszukiwarką i ogłoszeniami.
class _SellOptionsDialog extends StatelessWidget {
  const _SellOptionsDialog({
    required this.onOpenProfile,
    required this.onOpenChat,
    required this.onOpenMyListings,
  });

  final VoidCallback onOpenProfile;
  final VoidCallback onOpenChat;
  final VoidCallback onOpenMyListings;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return AlertDialog(
      title: Text(l10n.homeSellDialogTitle),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.homeSellDialogChooseOption),
            const SizedBox(height: 12),
            _DialogOption(
              label: l10n.homeSellOptionSell,
              description: l10n.homeSellOptionSellDescription,
              onTap: () {
                final navigator = Navigator.of(context);
                navigator.pop();
                navigator.push(
                  MaterialPageRoute<void>(
                    builder: (_) => SellScreen(
                      onOpenProfile: onOpenProfile,
                      onOpenChat: onOpenChat,
                      onOpenMyListings: onOpenMyListings,
                    ),
                  ),
                );
              },
            ),
            _DialogOption(
              label: l10n.homeSellOptionGive,
              description: l10n.homeSellOptionGiveDescription,
              onTap: () => Navigator.of(context).pop(),
            ),
            _DialogOption(
              label: l10n.homeSellOptionBuy,
              description: l10n.homeSellOptionBuyDescription,
              onTap: () => Navigator.of(context).pop(),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.homeSellDialogClose),
        ),
      ],
    );
  }
}

class _DialogOption extends StatelessWidget {
  const _DialogOption({
    required this.label,
    required this.description,
    required this.onTap,
  });

  final String label;
  final String description;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              description,
              style: TextStyle(
                fontSize: 12,
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
