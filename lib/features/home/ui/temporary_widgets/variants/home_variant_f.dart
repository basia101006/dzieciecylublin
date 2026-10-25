import 'package:flutter/material.dart';

class HomeVariantFScreen extends StatelessWidget {
  const HomeVariantFScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Mozaika ofert - 2 kolumny, centralny kafełka Platformy Sprzedażowej
          SliverPadding(
            padding: const EdgeInsets.all(24),
            sliver: SliverGrid.count(
              crossAxisCount: 2,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              children: [
                // Centralny kafełka Platformy Sprzedażowej (wyróżniony)
                _buildMosaicCard(
                  context,
                  label: 'Platforma Sprzedażowa',
                  color: Color(0xFF5D4037),
                  isCentral: true,
                ),
                // Kafełka Atrakcje
                _buildMosaicCard(
                  context,
                  label: 'Atrakcje',
                  color: Color(0xFFFF8C00),
                  isCentral: false,
                ),
                // Kafełka Wydarzenia
                _buildMosaicCard(
                  context,
                  label: 'Wydarzenia',
                  color: Color(0xFF4A90E2),
                  isCentral: false,
                ),
                // Kafełka Edukacja
                _buildMosaicCard(
                  context,
                  label: 'Edukacja',
                  color: Color(0xFFFFB6C1),
                  isCentral: false,
                ),
                // Kafełka Sklepy Stacjonarne
                _buildMosaicCard(
                  context,
                  label: 'Sklepy Stacjonarne',
                  color: Color(0xFF88C0D0),
                  isCentral: false,
                ),
                // Kafełka Pogaduchy
                _buildMosaicCard(
                  context,
                  label: 'Pogaduchy',
                  color: Color(0xFFFFB6C1),
                  isCentral: false,
                ),
                // Kafełka Opieka Zdrowotna
                _buildMosaicCard(
                  context,
                  label: 'Opieka Zdrowotna',
                  color: Color(0xFFFF8C00),
                  isCentral: false,
                ),
                // Kafełka Korepetycje
                _buildMosaicCard(
                  context,
                  label: 'Korepetycje',
                  color: Color(0xFF4A90E2),
                  isCentral: false,
                ),
                // Kafełka Zajęcia Dodatkowe
                _buildMosaicCard(
                  context,
                  label: 'Zajęcia Dodatkowe',
                  color: Color(0xFFFFB6C1),
                  isCentral: false,
                ),
                // Kafełka Nianie
                _buildMosaicCard(
                  context,
                  label: 'Nianie',
                  color: Color(0xFF88C0D0),
                  isCentral: false,
                ),
              ],
            ),
          ),
          // Przyciel "+ Dodaj rzecz" na dole prawo
          SliverToBoxAdapter(
            child: Align(
              alignment: Alignment.bottomRight,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: Color(0xFF5D4037),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: const Center(
                    child: Text(
                      '+',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Kafełka mozaiki
  Widget _buildMosaicCard(
    BuildContext context, {
    required String label,
    required Color color,
    required bool isCentral,
  }) {
    return GestureDetector(
      onTap: () {
        debugPrint('Mosaic card tapped: $label');
      },
      child: Container(
        decoration: BoxDecoration(
          color: isCentral ? color.withOpacity(0.3) : color,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: isCentral ? 8 : 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontSize: isCentral ? 14 : 12,
              fontWeight: isCentral ? FontWeight.bold : FontWeight.normal,
              color: isCentral ? Colors.white : Colors.white70,
            ),
          ),
        ),
      ),
    );
  }
}