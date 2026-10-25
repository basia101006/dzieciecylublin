import 'package:flutter/material.dart';

class HomeVariantIScreen extends StatelessWidget {
  const HomeVariantIScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Carousel kategorii z pasem progress na górze
          SliverAppBar(
            expandedHeight: 200,
            floating: false,
            pinned: true,
            elevation: 0,
            backgroundColor: Color(0xFF5D4037),
            foregroundColor: Colors.white,
            title: const Text(
              'Dziecięcy Lublin',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.grid_on),
                tooltip: 'Przejdź do siatki',
                onPressed: () {
                  debugPrint('Opening grid view');
                },
              ),
            ],
            flexibleSpace: LayoutBuilder(
              builder: (context, constraints) {
                return Stack(
                  children: [
                    // Tło Gradient
                    Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Color(0xFF5D4037), Color(0xFF3E2723)],
                        ),
                      ),
                    ),
                    // Progress bar numer karty z 10
                    Positioned(
                      top: 20,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          color: Colors.white.withOpacity(0.9),
                          child: Text(
                            'Kategoria 1 z 10',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF5D4037),
                            ),
                          ),
                        ),
                      ),
                    ),
                    // Aktywna karta carouselu (Platforma Sprzedażowa na pozycji 0)
                    Positioned(
                      top: 80,
                      left: 20,
                      right: 0,
                      child: _buildCarouselCard(
                        context,
                        index: 0,
                        total: 10,
                        label: 'Platforma Sprzedażowa',
                        color: Colors.amber[300]!,
                        isActive: true,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          // Kontynuecja carouselu - pozostałe kategorie
          SliverFillRemaining(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Tekst informacyjny
                  const Text(
                    'Przewiń karuzeł w lewo lub w prawo',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 32),
                  // Floating przyciel "+ Dodaj rzecz"
                  FloatingActionButton(
                    onPressed: () {
                      debugPrint('Adding new listing');
                    },
                    backgroundColor: Color(0xFF5D4037),
                    foregroundColor: Colors.white,
                    child: const Icon(Icons.add),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Budowanie karuzeł-card z numerem
  Widget _buildCarouselCard(
    BuildContext context, {
    required int index,
    required int total,
    required String label,
    required Color color,
    required bool isActive,
  }) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      curve: Curves.ease,
      width: 180,
      height: 250,
      decoration: BoxDecoration(
        color: isActive ? color : color.withOpacity(0.5),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: isActive ? 8 : 4,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Kategoria ${index + 1}',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF212121),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'z $total kategorii',
              style: TextStyle(
                fontSize: 12,
                color: Colors.white70,
              ),
            ),
          ],
        ),
      ),
    );
  }
}