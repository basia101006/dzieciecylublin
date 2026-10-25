import 'package:flutter/material.dart';

class HomeVariantHScreen extends StatelessWidget {
  const HomeVariantHScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Pasek wyszukiwania na samej górze
          SliverAppBar(
            expandedHeight: 120,
            floating: false,
            pinned: true,
            elevation: 0,
            backgroundColor: Colors.white,
            flexibleSpace: _buildSearchBar(context),
          ),
          // Wyniki wyszukiwania poniżej
          SliverFillRemaining(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: _buildResultsArea(context),
            ),
          ),
        ],
      ),
    );
  }

  /// Pasek wyszukiwania na samej górze
  Widget _buildSearchBar(BuildContext context) {
    return Container(
      color: Color(0xFFFAFAFA),
      child: Column(
        children: [
          // Pole wyszukiwania na pełnej szerokości
          Container(
            height: 50,
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(
                borderRadius: BorderRadius.circular(25),
              ),
            ),
            child: Row(
              children: [
                // Ikona lupy
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Icon(
                    Icons.search,
                    color: Colors.grey[400],
                    size: 20,
                  ),
                ),
                // Pole tekstowe
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Co szukasz? Wpisz nazwę przedmiotu...',
                      hintStyle: TextStyle(color: Colors.grey[400]),
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Sekcja "Sugerowane kategorie" pod polem wyszukiwania
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            color: Color(0xFFF5F5F5),
            child: Wrap(
              spacing: 8,
              children: [
                _buildSuggestedCategory(context, 'Platforma Sprzedażowa', Color(0xFF5D4037)),
                _buildSuggestedCategory(context, 'Atrakcje', Color(0xFFFF8C00)),
                _buildSuggestedCategory(context, 'Wydarzenia', Color(0xFF4A90E2)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Sugerowana kategoria pod wyszukiwaniem
  Widget _buildSuggestedCategory(BuildContext context, String label, Color color) {
    return GestureDetector(
      onTap: () {
        debugPrint('Selected suggested category: $label');
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: color,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  /// Obszar wyników wyszukiwania
  Widget _buildResultsArea(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Wyniki wyszukiwania',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF212121),
          ),
        ),
        const SizedBox(height: 16),
        // Przykładowe oferty
        _buildSampleOffer(
          context,
          title: 'Ręcznik bawełniany',
          price: '15 zł',
          district: 'Centrum',
          category: 'Pogaduchy',
        ),
        _buildSampleOffer(
          context,
          title: 'Zabawka edukacyjna',
          price: '45 zł',
          district: 'Północ',
          category: 'Edukacja',
        ),
        const Spacer(),
        // Przyciel "+ Dodaj rzecz" na dole
        _buildAddButton(context),
      ],
    );
  }

  /// Przykładowa oferta
  Widget _buildSampleOffer(
    BuildContext context, {
    required String title,
    required String price,
    required String district,
    required String category,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF212121),
                ),
              ),
              const Spacer(),
              Text(
                price,
                style: const TextStyle(
                  fontSize: 14,
                  color: Color(0xFF5D4037),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Text(
                'Dzielnica: $district',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'Kategoria: $category',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Przyciel "+ Dodaj rzecz" na dole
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