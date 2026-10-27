import 'package:flutter/material.dart';
import 'sell_screen.dart';

/// Prosty ekran główny z kategoriami rozproszonymi na całej szerokości
class SimpleHomeScreen extends StatelessWidget {
  const SimpleHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Tylko kategorie rozproszone - bez napisu "Dziecięcy Lublin"
            _buildSpacedCategories(context),
          ],
        ),
      ),
    );
  }

  /// Kategorie rozproszone na całej szerokości ekranu - nowoczesny design
  Widget _buildSpacedCategories(BuildContext context) {
    final List<String> categories = [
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

    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 16,
      runSpacing: 16,
      children: categories.map((categoryName) => _buildModernCategoryChip(context, categoryName)).toList(),
    );
  }

  /// Nowoczesny kafełek kategorii z ikoną i obsługą kliknięcia
  Widget _buildModernCategoryChip(BuildContext context, String label) {
    // Wszystkie kategorie mają ten sam niebieski kolor dla spójnego designu
    final Color backgroundColor = Colors.blue;
    final IconData icon = _getIconForCategory(label);

    return InkWell(
      // Tylko Platforma Sprzedażowa jest klikalna; pozostałe kategorie
      // zostaną podłączone w kolejnych etapach.
      onTap: label == 'Platforma Sprzedażowa'
          ? () => _showSellOptionsDialog(context)
          : null,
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
        backgroundColor: backgroundColor,
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(32),
        ),
      ),
    );
  }

  /// Pobieranie ikony dla kategorii
  IconData _getIconForCategory(String label) {
    // Zestaw ikon dostępnych w Flutterze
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

  /// Pokazuje dialog z opcjami Platformy Sprzedażowej.
  /// "Sprzedam" otwiera pełny ekran z wyszukiwarką i ogłoszeniami.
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
}

/// Widget opcji w dialogu
class _DialogOption extends StatelessWidget {
  final String label;
  final String description;
  final VoidCallback onTap;

  const _DialogOption({
    required this.label,
    required this.description,
    required this.onTap,
  });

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
              style: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}