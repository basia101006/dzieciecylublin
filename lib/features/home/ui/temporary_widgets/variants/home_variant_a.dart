import 'package:flutter/material.dart';

class HomeVariantAScreen extends StatelessWidget {
  const HomeVariantAScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Nagłówek
            const Text(
              'Dziecięcy Lublin',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Color(0xFF5D4037),
              ),
            ),
            const SizedBox(height: 32),

            // Siatka kategorii - prosty wiersz kategorii z wyróżnieniem
            _buildCategoryRow(context),

            const SizedBox(height: 32),

            // Przyciel "+ Dodaj rzecz"
            _buildAddButton(context),
          ],
        ),
      ),
    );
  }

  /// Wiersz kategorii z wyróżnieniem Platformy Sprzedażowej
  Widget _buildCategoryRow(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Platforma Sprzedażowa - wyróżniona (ciemny brązowy kafełek)
        Container(
          width: 140,
          height: 40,
          decoration: BoxDecoration(
            color: Color(0xFF5D4037),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Center(
            child: Text(
              'Platforma Sprzedażowa',
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        // Atrakcje
        _buildCategoryChip(
          context,
          label: 'Atrakcje',
          color: Color(0xFFFF8C00),
          onTap: () => debugPrint('Atrakcje tapped'),
        ),
        const SizedBox(width: 12),
        // Wydarzenia
        _buildCategoryChip(
          context,
          label: 'Wydarzenia',
          color: Color(0xFF4A90E2),
          onTap: () => debugPrint('Wydarzenia tapped'),
        ),
      ],
    );
  }

  /// Pojedynczy kafełek kategorii
  Widget _buildCategoryChip(
    BuildContext context, {
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            color: Colors.white70,
          ),
        ),
      ),
    );
  }

  /// Przyciel "+ Dodaj rzecz"
  Widget _buildAddButton(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF5D4037),
        borderRadius: BorderRadius.circular(24),
      ),
      child: const Center(
        child: Text(
          '+ Dodaj rzecz',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}