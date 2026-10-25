import 'package:flutter/material.dart';

class HomeVariantJScreen extends StatelessWidget {
  const HomeVariantJScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Pytanie "Co szukasz?"
            const Text(
              'Co szukasz dzisiaj?',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF212121),
              ),
            ),
            const SizedBox(height: 32),

            // Lista 10 kategorii do wyboru
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              color: Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Wybierz kategorię',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF212121),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Wiersz 1: Platforma Sprzedażowa + Atrakcje
                  _buildCategoryRow(context, [
                    {'label': 'Platforma Sprzedażowa', 'color': Color(0xFF5D4037)},
                    {'label': 'Atrakcje', 'color': Color(0xFFFF8C00)},
                  ]),
                  const SizedBox(height: 12),
                  // Wiersz 2: Wydarzenia + Edukacja
                  _buildCategoryRow(context, [
                    {'label': 'Wydarzenia', 'color': Color(0xFF4A90E2)},
                    {'label': 'Edukacja', 'color': Color(0xFFFFB6C1)},
                  ]),
                  const SizedBox(height: 12),
                  // Wiersz 3: Sklepy Stacjonarne + Pogaduchy
                  _buildCategoryRow(context, [
                    {'label': 'Sklepy Stacjonarne', 'color': Color(0xFF88C0D0)},
                    {'label': 'Pogaduchy', 'color': Color(0xFFFFB6C1)},
                  ]),
                  const SizedBox(height: 12),
                  // Wiersz 4: Opieka Zdrowotna + Korepetycje
                  _buildCategoryRow(context, [
                    {'label': 'Opieka Zdrowotna', 'color': Color(0xFFFF8C00)},
                    {'label': 'Korepetycje', 'color': Color(0xFF4A90E2)},
                  ]),
                  const SizedBox(height: 12),
                  // Wiersz 5: Zajęcia Dodatkowe + Nianie
                  _buildCategoryRow(context, [
                    {'label': 'Zajęcia Dodatkowe', 'color': Color(0xFFFFB6C1)},
                    {'label': 'Nianie', 'color': Color(0xFF88C0D0)},
                  ]),
                ],
              ),
            ),
            const SizedBox(height: 48),

            // Po wyborze kategorii - dedykowany CTA
            // Na ten wariant po kliknięciu w Platformę Sprzedażową pojawia się
            // CTA: "Pokaż oferty Sprzedaj"
            const Text(
              'Po wyborze kategorii: "Pokaż oferty Sprzedaj"',
              style: TextStyle(
                fontSize: 16,
                color: Color(0xFF5D4037),
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Wiersz kategorii do wyboru na ekranie początkowym
  Widget _buildCategoryRow(BuildContext context, List<Map<String, dynamic>> categories) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: categories.map((cat) => _buildChoiceChip(context, cat['label'] as String, cat['color'] as Color)).toList(),
    );
  }

  /// Wybieraka chip kategorii
  Widget _buildChoiceChip(BuildContext context, String label, Color color) {
    return ChoiceChip(
      label: Text(label),
      selected: false,
      onSelected: (selected) {
        debugPrint('Selected category: $label');
      },
      backgroundColor: color.withOpacity(0.1),
      labelStyle: TextStyle(
        color: color,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}