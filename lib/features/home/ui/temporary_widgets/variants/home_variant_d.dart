import 'package:flutter/material.dart';

class HomeVariantDScreen extends StatelessWidget {
  const HomeVariantDScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Główne CTA - ekstremalnie zaokrąglone, przyciągające uwagę
            Container(
              width: 200,
              height: 60,
              decoration: BoxDecoration(
                color: Color(0xFF5D4037),
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  '+ Dodaj rzecz',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 48),

            // Nagłówek aplikacji
            const Text(
              'Dziecięcy Lublin',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Color(0xFF212121),
              ),
            ),
            const SizedBox(height: 24),

            // Szybkie menu kategorii (po najechaniu na CTA)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              color: Color(0xFFFAFAFA),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Szybki wybór kategorii',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF212121),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Wiersz kategorii
                  _buildQuickCategoryRow(context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Wiersz szybkich kategorii po CTA
  Widget _buildQuickCategoryRow(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _quickCategoryChip(context, 'Platforma Sprzedażowa', Color(0xFF5D4037)),
        const SizedBox(width: 12),
        _quickCategoryChip(context, 'Atrakcje', Color(0xFFFF8C00)),
        const SizedBox(width: 12),
        _quickCategoryChip(context, 'Wydarzenia', Color(0xFF4A90E2)),
      ],
    );
  }

  /// Szybki kafełek kategorii po CTA
  Widget _quickCategoryChip(BuildContext context, String label, Color color) {
    return GestureDetector(
      onTap: () {
        debugPrint('Quick category selected: $label');
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
          border: Border(
            left: BorderSide(color: color, width: 2),
          ),
        ),
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            color: Color(0xFF5D4037),
          ),
        ),
      ),
    );
  }
}