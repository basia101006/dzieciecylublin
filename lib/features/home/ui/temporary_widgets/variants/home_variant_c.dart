import 'package:flutter/material.dart';

class HomeVariantCScreen extends StatelessWidget {
  const HomeVariantCScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Progress bar i nagłówek
          SliverAppBar(
            expandedHeight: 250,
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
                icon: const Icon(Icons.list),
                tooltip: 'Lista kategorii',
                onPressed: () {
                  debugPrint('Opening category list');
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
                    // Progress bar numer karty
                    Positioned(
                      top: 20,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: Container(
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
                    // Aktywna karta Platformy Sprzedażowej (pierwsza)
                    Positioned(
                      top: 80,
                      left: 20,
                      right: 0,
                      child: Center(
                        child: _buildFlipCard(
                          context,
                          categoryIndex: 0,
                          totalCategories: 10,
                          label: 'Platforma Sprzedażowa',
                          color: Colors.amber[300]!,
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),

          // Siatkaofert poniżej lub kontynueção decku
          SliverFillRemaining(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Floating przyciel "+ Dodaj rzecz"
                  FloatingActionButton(
                    onPressed: () {
                      debugPrint('Adding new listing');
                    },
                    backgroundColor: Color(0xFF5D4037),
                    foregroundColor: Colors.white,
                    child: const Icon(Icons.add),
                  ),
                  const SizedBox(height: 32),
                  // Tekst informacyjny
                  const Text(
                    'Przewiń w lewo lub w prawo aby zobaczyć kolejne kategorie',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Budowanie karty z animacją flip
  Widget _buildFlipCard(
    BuildContext context, {
    required int categoryIndex,
    required int totalCategories,
    required String label,
    required Color color,
  }) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      curve: Curves.ease,
      width: 200,
      height: 300,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Center(
        child: Text(
          '$label\nKategoria ${categoryIndex + 1} / $totalCategories',
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF212121),
          ),
        ),
      ),
    );
  }
}