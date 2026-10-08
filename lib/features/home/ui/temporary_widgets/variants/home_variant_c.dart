import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Dodane dla HapticFeedback

import 'package:myapp/theme/theme.dart';
import 'package:myapp/features/home/ui/temporary_widgets/variants/fake_data.dart';
import 'package:myapp/features/home/ui/temporary_widgets/variants/action_tile.dart';
import 'package:myapp/features/home/ui/temporary_widgets/variants/search_sheet.dart';
import 'package:myapp/features/home/ui/temporary_widgets/variants/give_sheet.dart';
import 'package:myapp/features/home/ui/temporary_widgets/variants/help_sheet.dart';

class HomeVariantCScreen extends StatefulWidget {
  const HomeVariantCScreen({super.key});

  @override
  State<HomeVariantCScreen> createState() => _HomeVariantCScreenState();
}

class _HomeVariantCScreenState extends State<HomeVariantCScreen> {
  final List<Map<String, dynamic>> actionTiles = [
    {
      'title': 'Szukam pomocy',
      'subtitle': 'Przeglądaj ogłoszenia i mapę',
      'icon': Icons.search_rounded,
      'color': Colors.blue,
      'type': 'search',
    },
    {
      'title': 'Chcę pomóc',
      'subtitle': 'Dodaj swoje ogłoszenie lub wsparcie',
      'icon': Icons.favorite_rounded,
      'color': Colors.green,
      'type': 'give',
    },
    {
      'title': 'Strefa wiedzy',
      'subtitle': 'Poradniki i przydatne informacje',
      'icon': Icons.menu_book_rounded,
      'color': Colors.amber,
      'type': 'help',
    },
  ];

  void _openSheet(String type) {
    HapticFeedback.mediumImpact();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        if (type == 'search') return const SearchSheet();
        if (type == 'give') return const GiveSheet();
        return const HelpSheet();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Scaffold(
      backgroundColor: cs.surface,
      appBar: AppBar(
        title: Text(
          'Jak możemy pomóc?',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 16),
              ...actionTiles.asMap().entries.map((entry) {
                final index = entry.key;
                final tile = entry.value;
                return Padding(
                  padding: EdgeInsets.only(
                    bottom: index < actionTiles.length - 1 ? 16 : 0,
                  ),
                  child: ActionTile(
                    title: tile['title'] as String,
                    subtitle: tile['subtitle'] as String,
                    icon: tile['icon'] as IconData,
                    color: tile['color'] as Color,
                    onTap: () => _openSheet(tile['type'] as String),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}