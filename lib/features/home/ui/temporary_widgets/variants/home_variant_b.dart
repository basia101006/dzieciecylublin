import 'package:flutter/material.dart';

class HomeVariantBScreen extends StatelessWidget {
  const HomeVariantBScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text('Dzielnice'),
        backgroundColor: Color(0xFF673AB7),
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: _DistrictCarousel(colorScheme: colorScheme),
          ),
          _SelectDistrictButton(colorScheme: colorScheme),
        ],
      ),
    );
  }
}

class _DistrictCarousel extends StatelessWidget {
  final ColorScheme colorScheme;

  const _DistrictCarousel({
    required this.colorScheme,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _DistrictItem(
            title: 'Centrum',
            count: 12,
            isActive: true,
            colorScheme: colorScheme,
          ),
          _DistrictItem(
            title: 'Śródmieście',
            count: 8,
            isActive: false,
            colorScheme: colorScheme,
          ),
          _DistrictItem(
            title: 'Wrightów',
            count: 5,
            isActive: false,
            colorScheme: colorScheme,
          ),
          _DistrictItem(
            title: 'Center',
            count: 3,
            isActive: false,
            colorScheme: colorScheme,
          ),
        ],
      ),
    );
  }
}

class _DistrictItem extends StatelessWidget {
  final String title;
  final int count;
  final bool isActive;
  final ColorScheme colorScheme;

  const _DistrictItem({
    required this.title,
    required this.count,
    required this.isActive,
    required this.colorScheme,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(title),
        labelPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        backgroundColor: isActive
            ? colorScheme.primary.withValues(alpha: 0.1)
            : colorScheme.surface,
        selectedColor: colorScheme.primary,
        selected: isActive,
        onSelected: (selected) {},
        avatar: Icon(
          Icons.location_on,
          size: 20,
          color: isActive ? colorScheme.primary : null,
        ),
      ),
    );
  }
}

class _SelectDistrictButton extends StatelessWidget {
  final ColorScheme colorScheme;

  const _SelectDistrictButton({
    required this.colorScheme,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16),
      child: ElevatedButton.icon(
        onPressed: () {
          // Akcja wyboru dzielnicy
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Wybrano dzielnicę')),
          );
        },
        icon: Icon(Icons.search),
        label: Text('Wybierz dzielnicę'),
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.primary,
        ),
      ),
    );
  }
}