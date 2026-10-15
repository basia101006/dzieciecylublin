import 'package:flutter/material.dart';

class HomeVariantDScreen extends StatelessWidget {
  const HomeVariantDScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: GridView.count(
        crossAxisCount: 2,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
        padding: EdgeInsets.all(16),
        children: [
          _OfferGridCard(
            title: 'Czyste buciki',
            price: '0 zł',
            category: 'Ubrania',
            distance: 'blisko',
            icon: Icons.pets,
            color: colorScheme.primary,
          ),
          _OfferGridCard(
            title: 'Deska do krojenia',
            price: '5 zł',
            category: 'Sprzęt',
            distance: '50 m',
            icon: Icons.table_chart,
            color: colorScheme.secondary,
          ),
          _OfferGridCard(
            title: 'Wózek spacerowy',
            price: 'oddaj',
            category: 'Sprzęt',
            distance: '200 m',
            icon: Icons.directions_walk,
            color: colorScheme.error,
          ),
          _OfferGridCard(
            title: 'Zabawka edukacyjna',
            price: '12 zł',
            category: 'Zabawki',
            distance: '350 m',
            icon: Icons.star,
            color: colorScheme.surface,
          ),
        ],
      ),
    );
  }
}

class _OfferGridCard extends StatelessWidget {
  final String title;
  final String price;
  final String category;
  final String distance;
  final IconData icon;
  final Color color;

  const _OfferGridCard({
    required this.title,
    required this.price,
    required this.category,
    required this.distance,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.05),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              height: 80,
              decoration: BoxDecoration(
                color: colorScheme.surface,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Icon(
                icon,
                color: colorScheme.onSurface,
                size: 32,
              ),
            ),
          ),
          SizedBox(height: 8),
          Text(
            title,
            style: textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: colorScheme.onSurface,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: 4),
          Row(
            children: [
              Text(
                price,
                style: textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              const Spacer(),
              Text(
                distance,
                style: textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}