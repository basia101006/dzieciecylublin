import 'package:flutter/material.dart';

import '../../../l10n/l10n.dart';

/// Ekran główny: trzy tryby marketplace otwierające od razu właściwy feed.
/// Home nie ma Cubita i nie ładuje danych - stany feedu należą do listingu.
class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onOpenSales,
    required this.onOpenGive,
    required this.onOpenBuy,
  });

  /// Ekran sprzedaży otwierany z kategorii. Przekazywany z warstwy `app`, aby
  /// feature `home` nie importował bezpośrednio feature `listings`.
  final VoidCallback onOpenSales;

  /// Sekcja „Oddam” korzysta z tej samej platformy co sprzedaż, ale pokazuje
  /// tylko darmowe ogłoszenia.
  final VoidCallback onOpenGive;

  /// Sekcja „Kupię” pokazuje ogłoszenia osób szukających rzeczy.
  final VoidCallback onOpenBuy;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _ModeCard(
                    key: const ValueKey('home-mode-sell'),
                    icon: Icons.sell_outlined,
                    title: l10n.homeSellOptionSell,
                    description: l10n.homeSellOptionSellDescription,
                    onTap: onOpenSales,
                  ),
                  const SizedBox(height: 16),
                  _ModeCard(
                    key: const ValueKey('home-mode-give'),
                    icon: Icons.volunteer_activism_outlined,
                    title: l10n.homeSellOptionGive,
                    description: l10n.homeSellOptionGiveDescription,
                    onTap: onOpenGive,
                  ),
                  const SizedBox(height: 16),
                  _ModeCard(
                    key: const ValueKey('home-mode-buy'),
                    icon: Icons.shopping_bag_outlined,
                    title: l10n.homeSellOptionBuy,
                    description: l10n.homeSellOptionBuyDescription,
                    onTap: onOpenBuy,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ModeCard extends StatelessWidget {
  const _ModeCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.onTap,
    super.key,
  });

  final IconData icon;
  final String title;
  final String description;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    const radius = BorderRadius.all(Radius.circular(20));

    return DecoratedBox(
      decoration: const BoxDecoration(
        borderRadius: radius,
        boxShadow: [
          BoxShadow(
            color: Color(0x11000000),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.white,
        borderRadius: radius,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(icon, size: 28, color: Colors.blue),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          color: Colors.black87,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        description,
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 13,
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.chevron_right, color: Colors.grey),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
