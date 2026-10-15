import 'package:flutter/material.dart';

class HomeVariantFScreen extends StatelessWidget {
  const HomeVariantFScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            title: Text('Dziecięcy Lublin'),
            backgroundColor: Color(0xFF673AB7),
            foregroundColor: Colors.white,
            floating: true,
            snap: true,
          ),
          SliverToBoxAdapter(
            child: _FeedHeader(colorScheme: colorScheme),
          ),
          SliverList.builder(
            itemCount: 6,
            itemBuilder: (context, index) {
              return _FeedCard(index: index);
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Dodaj swoją ofertę')),
          );
        },
        tooltip: 'Dodaj ofertę',
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}

class _FeedHeader extends StatelessWidget {
  final ColorScheme colorScheme;

  const _FeedHeader({
    required this.colorScheme,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: colorScheme.surface,
      padding: EdgeInsets.all(16),
      child: Row(
        children: [
          Icon(
            Icons.pets,
            size: 32,
            color: colorScheme.primary,
          ),
          const SizedBox(width: 12),
          Text(
            'Co nowego?',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}

class _FeedCard extends StatelessWidget {
  final int index;

  const _FeedCard({
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Container(
      color: colorScheme.surface,
      padding: EdgeInsets.all(16),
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
    );
  }
}