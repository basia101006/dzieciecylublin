import 'package:flutter/material.dart';

class HomeVariantEScreen extends StatelessWidget {
  const HomeVariantEScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Pasek filtrowania na samej górze
          SliverAppBar(
            expandedHeight: 100,
            floating: false,
            pinned: true,
            elevation: 0,
            backgroundColor: Colors.white,
            flexibleSpace: _buildFilterBar(context),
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

  /// Pasek filtrowania na samej górze (3 sekcje)
  Widget _buildFilterBar(BuildContext context) {
    return Container(
      color: Color(0xFFFAFAFA),
      child: Column(
        children: [
          // Wiersz 3 pól filtrowania
          Row(
            children: [
              // Pole 1: Dzielnica
              Expanded(
                child: _buildFilterField(
                  context,
                  icon: Icons.location_on,
                  hint: 'Dzielnica',
                ),
              ),
              const SizedBox(width: 8),
              // Pole 2: Kategoria
              Expanded(
                child: _buildFilterField(
                  context,
                  icon: Icons.category,
                  hint: 'Kategoria',
                ),
              ),
              const SizedBox(width: 8),
              // Pole 3: Cena
              Expanded(
                child: _buildFilterField(
                  context,
                  icon: Icons.money,
                  hint: 'Cena',
                ),
              ),
            ],
          ),
          // Sekcja "Polecane" / "Nowość"
          Container(
            padding: const EdgeInsets.all(8),
            color: Color(0xFFF5F5F5),
            child: const Text(
              'Polecane oferty',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Color(0xFF5D4037),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Pole filtrowania pojedyncze
  Widget _buildFilterField({
    required BuildContext context,
    required IconData icon,
    required String hint,
  }) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: Colors.grey[300]!),
        ),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey[500], size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: hint,
                hintStyle: TextStyle(color: Colors.grey[400]),
                border: InputBorder.none,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Obszar wyników poniżej filtrowania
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