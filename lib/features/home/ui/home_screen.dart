import 'package:flutter/material.dart';

import 'sell_screen.dart';

/// Finalny ekran główny: siatka 10 kategorii z priorytetem Platformy
/// Sprzedażowej. Brak nagłówka i tekstów wprowadzających — fokus na kategoriach.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onOpenProfile});

  /// Otwiera Profil. Przekazywane z warstwy `app`, aby feature `home`
  /// nie importował bezpośrednio feature `profiles`.
  final VoidCallback onOpenProfile;

  static const List<String> _categories = [
    'Platforma Sprzedażowa',
    'Atrakcje',
    'Wydarzenia',
    'Edukacja',
    'Sklepy Stacjonarne',
    'Pogaduchy',
    'Opieka Zdrowotna',
    'Korepetycje',
    'Zajęcia Dodatkowe',
    'Nianie',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 16,
                  runSpacing: 16,
                  children: [
                    for (final category in _categories)
                      _CategoryChip(
                        label: category,
                        icon: _iconForCategory(category),
                        onTap: category == 'Platforma Sprzedażowa'
                            ? () => _showSellOptionsDialog(context)
                            : null,
                      ),
                  ],
                ),
              ),
            ),
            Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: IconButton(
                  tooltip: 'Profil',
                  icon: const Icon(Icons.person_outline),
                  onPressed: onOpenProfile,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

IconData _iconForCategory(String label) {
  switch (label) {
    case 'Platforma Sprzedażowa':
      return Icons.trending_up;
    case 'Atrakcje':
      return Icons.star;
    case 'Wydarzenia':
      return Icons.calendar_today;
    case 'Edukacja':
      return Icons.school;
    case 'Sklepy Stacjonarne':
      return Icons.store;
    case 'Pogaduchy':
      return Icons.chat;
    case 'Opieka Zdrowotna':
      return Icons.medical_services;
    case 'Korepetycje':
      return Icons.person;
    case 'Zajęcia Dodatkowe':
      return Icons.autorenew;
    case 'Nianie':
      return Icons.child_care;
    default:
      return Icons.help;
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
void _showSellOptionsDialog(BuildContext context) {
  showDialog<void>(
    context: context,
    builder: (BuildContext dialogContext) {
      return AlertDialog(
        title: const Text('Platforma Sprzedażowa'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Wybierz opcję:'),
              const SizedBox(height: 12),
              _DialogOption(
                label: 'Sprzedam',
                description: 'Opublikuj ofertę sprzedaży',
                onTap: () {
                  Navigator.of(dialogContext).pop();
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const SellScreen(),
                    ),
                  );
                },
              ),
              _DialogOption(
                label: 'Oddam',
                description: 'Oddaj rzecz za darmo',
                onTap: () => Navigator.of(dialogContext).pop(),
              ),
              _DialogOption(
                label: 'Kupię',
                description: 'Szukam rzeczy do kupienia',
                onTap: () => Navigator.of(dialogContext).pop(),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Zamknij'),
          ),
        ],
      );
    },
  );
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
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF5D4037),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              description,
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
