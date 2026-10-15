import 'package:flutter/material.dart';

class HomeVariantEScreen extends StatelessWidget {
  const HomeVariantEScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text('Kategorie'),
        backgroundColor: Color(0xFF673AB7),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: Icon(Icons.filter_list),
            tooltip: 'Filtruj oferty',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Zastosowano filtr')),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          _CategoryBar(colorScheme: colorScheme),
          Expanded(
            child: _OffersList(),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Dodaj nową ofertę')),
          );
        },
        tooltip: 'Dodaj ofertę',
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _CategoryBar extends StatelessWidget {
  final ColorScheme colorScheme;

  const _CategoryBar({
    required this.colorScheme,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _CategoryItem(
            label: 'Ubrania',
            isActive: true,
            colorScheme: colorScheme,
          ),
          _CategoryItem(
            label: 'Zabawki',
            isActive: false,
            colorScheme: colorScheme,
          ),
          _CategoryItem(
            label: 'Sprzęt',
            isActive: false,
            colorScheme: colorScheme,
          ),
          _CategoryItem(
            label: 'Akcesoria',
            isActive: false,
            colorScheme: colorScheme,
          ),
        ],
      ),
    );
  }
}

class _CategoryItem extends StatelessWidget {
  final String label;
  final bool isActive;
  final ColorScheme colorScheme;

  const _CategoryItem({
    required this.label,
    required this.isActive,
    required this.colorScheme,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(label),
        selected: isActive,
        onSelected: (bool selected) {},
        selectedColor: colorScheme.primary.withValues(alpha: 0.1),
        backgroundColor: colorScheme.surface,
        labelStyle: TextStyle(
          color: isActive ? colorScheme.primary : colorScheme.onSurface,
          fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }
}

class _OffersList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 6,
      itemBuilder: (context, index) {
        return _OfferTile(index: index);
      },
    );
  }
}

class _OfferTile extends StatelessWidget {
  final int index;

  const _OfferTile({
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.pets,
                  size: 20,
                  color: colorScheme.onSurface,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Oferta ${index + 1}',
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurface,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              'Cena: 0 zł | Oddaj',
              style: textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Icon(
                  Icons.location_on,
                  size: 12,
                  color: colorScheme.onSurfaceVariant,
                ),
                const SizedBox(width: 4),
                Text(
                  'Centrum',
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}