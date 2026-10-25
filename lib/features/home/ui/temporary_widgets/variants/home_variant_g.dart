import 'package:flutter/material.dart';

class HomeVariantGScreen extends StatelessWidget {
  const HomeVariantGScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Menu hamburgerowe w lewym górnym rogu
          SliverAppBar(
            expandedHeight: 200,
            floating: false,
            pinned: true,
            elevation: 0,
            backgroundColor: Color(0xFFFAFAFA),
            foregroundColor: Color(0xFF212121),
            title: const Text(
              'Dziecięcy Lublin',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF212121),
              ),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.menu),
                tooltip: 'Otwórz menu',
                onPressed: () {
                  debugPrint('Opening hamburger menu');
                },
              ),
            ],
          ),
          // Pionowa lista ofert - używamy SliverList.builder
          SliverList.builder(
            itemCount: 8, // 8 ofert na start
            itemBuilder: (context, index) => _buildOfferItem(context, index),
          ),
        ],
      ),
      // Przyciel "+ Dodaj rzecz" na środcu dołu (stały)
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          debugPrint('Adding new listing');
        },
        backgroundColor: Color(0xFF5D4037),
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  /// Pojedynczy wiersz oferty na liście
  Widget _buildOfferItem(BuildContext context, int index) {
    // Pierwsza oferta (index 0) to Platforma Sprzedażowa - wyróżniona
    final isFirst = index == 0;
    final Color backgroundColor = isFirst ? Color(0xFFF3E0) : Colors.white;
    final Color accentColor = isFirst ? Color(0xFFFFC107) : Colors.grey;

    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      height: 80,
      decoration: BoxDecoration(
        color: backgroundColor,
        border: Border(
          bottom: BorderSide(
            color: isFirst ? Color(0xFFFFC107) : Colors.transparent,
            width: 2,
          ),
        ),
      ),
      child: Row(
        children: [
          // Ikona oferty
          Container(
            width: 40,
            height: 40,
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: accentColor,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(
                '${index + 1}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          // Treść oferty
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Oferta ${index + 1}',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: isFirst ? FontWeight.bold : FontWeight.normal,
                    color: isFirst ? Color(0xFF212121) : Colors.grey[800],
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Cena: symulowana',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}