import 'package:flutter/material.dart';

import '../../../l10n/l10n.dart';
import '../models/home_module.dart';
import 'home_module_labels.dart';

/// Ekran główny: 10 modułów z priorytetem Platformy Sprzedażowej.
/// Platforma jest bezpłatna, a pozostałe moduły odblokowuje jedno Pro.
class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onOpenSales,
    required this.onOpenGive,
    required this.onOpenBuy,
    required this.onOpenPaidModule,
    required this.isPro,
  });

  /// Ekran sprzedaży otwierany z kategorii. Przekazywany z warstwy `app`, aby
  /// feature `home` nie importował bezpośrednio feature `listings`.
  final VoidCallback onOpenSales;

  /// Sekcja „Oddam” korzysta z tej samej platformy co sprzedaż, ale pokazuje
  /// tylko darmowe ogłoszenia.
  final VoidCallback onOpenGive;

  /// Sekcja „Kupię” pokazuje ogłoszenia osób szukających rzeczy.
  final VoidCallback onOpenBuy;

  /// Płatne moduły są obsługiwane przez warstwę `app` (bramka Pro + paywall).
  final ValueChanged<HomeModule> onOpenPaidModule;

  final bool isPro;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: _CategoryCloud(
          onOpenSales: onOpenSales,
          onOpenGive: onOpenGive,
          onOpenBuy: onOpenBuy,
          onOpenPaidModule: onOpenPaidModule,
          isPro: isPro,
        ),
      ),
    );
  }
}

const List<HomeModule> _homeModules = [
  HomeModule.salesPlatform,
  HomeModule.attractions,
  HomeModule.events,
  HomeModule.education,
  HomeModule.stationaryShops,
  HomeModule.chatter,
  HomeModule.healthcare,
  HomeModule.tutoring,
  HomeModule.extracurricular,
  HomeModule.nannies,
];

class _CategoryCloud extends StatelessWidget {
  const _CategoryCloud({
    required this.onOpenSales,
    required this.onOpenGive,
    required this.onOpenBuy,
    required this.onOpenPaidModule,
    required this.isPro,
  });

  final VoidCallback onOpenSales;
  final VoidCallback onOpenGive;
  final VoidCallback onOpenBuy;
  final ValueChanged<HomeModule> onOpenPaidModule;
  final bool isPro;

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
            for (final module in _homeModules)
              _CategoryChip(
                label: homeModuleLabel(l10n, module),
                icon: homeModuleIcon(module),
                isLocked: module.isAvailable && module.requiresPro && !isPro,
                isComingSoon: module.isComingSoon,
                onTap: module == HomeModule.salesPlatform
                    ? () => showDialog<void>(
                        context: context,
                        builder: (_) => _SellOptionsDialog(
                          onOpenSales: onOpenSales,
                          onOpenGive: onOpenGive,
                          onOpenBuy: onOpenBuy,
                        ),
                      )
                    : () => onOpenPaidModule(module),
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
    required this.isLocked,
    required this.isComingSoon,
    this.onTap,
  });

  final String label;
  final IconData icon;
  final bool isLocked;
  final bool isComingSoon;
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
            if (isLocked) ...[
              const SizedBox(width: 6),
              const Icon(Icons.lock_outline, color: Colors.white, size: 16),
            ],
            if (isComingSoon) ...[
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.white24,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  context.l10n.homeModuleComingSoonBadge,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ],
        ),
        backgroundColor: Colors.blue,
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
      ),
    );
  }
}

/// Dialog wyboru trybu Platformy Sprzedażowej.
/// "Sprzedam" otwiera ekran z wyszukiwarką i ogłoszeniami.
class _SellOptionsDialog extends StatelessWidget {
  const _SellOptionsDialog({
    required this.onOpenSales,
    required this.onOpenGive,
    required this.onOpenBuy,
  });

  final VoidCallback onOpenSales;
  final VoidCallback onOpenGive;
  final VoidCallback onOpenBuy;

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
                Navigator.of(context).pop();
                onOpenSales();
              },
            ),
            _DialogOption(
              label: l10n.homeSellOptionGive,
              description: l10n.homeSellOptionGiveDescription,
              onTap: () {
                Navigator.of(context).pop();
                onOpenGive();
              },
            ),
            _DialogOption(
              label: l10n.homeSellOptionBuy,
              description: l10n.homeSellOptionBuyDescription,
              onTap: () {
                Navigator.of(context).pop();
                onOpenBuy();
              },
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
