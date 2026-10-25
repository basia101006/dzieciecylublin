import 'package:flutter/material.dart';

class HomeVariantBScreen extends StatelessWidget {
  const HomeVariantBScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Zakładki na górze
          SliverToBoxAdapter(
            child: _buildCategoryTabs(context),
          ),
          // Główna treść pod zakładkami
          SliverToBoxAdapter(
            child: _buildContentArea(context),
          ),
        ],
      ),
    );
  }

  /// Budowanie zakładek na górze ekranu
  Widget _buildCategoryTabs(BuildContext context) {
    return Container(
      height: 50,
      color: Color(0xFFFAFAFA),
      child: Row(
        children: [
          // Platforma Sprzedażowa - pierwsza zakładka
          _buildTab(context, 'Platforma Sprzedażowa', true),
          const SizedBox(width: 1),
          _buildTab(context, 'Atrakcje', false),
          const SizedBox(width: 1),
          _buildTab(context, 'Wydarzenia', false),
          const SizedBox(width: 1),
          _buildTab(context, 'Edukacja', false),
        ],
      ),
    );
  }

  Widget _buildTab(BuildContext context, String label, bool isActive) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          // Obsługa kliknięcia w zakładkę
          debugPrint('Selected tab: $label');
        },
        child: Container(
          decoration: BoxDecoration(
            color: isActive ? Color(0xFF5D4037) : Colors.transparent,
            border: Border(
              bottom: BorderSide(
                color: isActive ? Color(0xFF5D4037) : Colors.transparent,
                width: 2,
              ),
            ),
          ),
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                color: isActive ? Colors.white : Colors.grey[700],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Główna treść pod zakładkami
  Widget _buildContentArea(BuildContext context) {
    return Center(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Wybierz kategorię aby zobaczyć oferty',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Color(0xFF212121),
              ),
            ),
            const SizedBox(height: 32),
            // Placeholder na oferty - po wybraniu zakładki będą się ładować
            _buildOffersPlaceholder(context),
            const Spacer(),
            // Przyciel "+ Dodaj rzecz" pojawia się po wybraniu kategorii
            _buildAddButton(context),
          ],
        ),
      ),
    );
  }

  Widget _buildOffersPlaceholder(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 200,
      color: Color(0xFFF5F5F5),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.category,
              size: 64,
              color: Colors.grey[300],
            ),
            const SizedBox(height: 16),
            Text(
              'Wybierz kategorię na górze',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[500],
              ),
            ),
          ],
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
        color: Color(0xFF5D4037),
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