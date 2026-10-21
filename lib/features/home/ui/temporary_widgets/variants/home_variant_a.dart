import 'package:flutter/material.dart';

class HomeVariantAScreen extends StatelessWidget {
  const HomeVariantAScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Góra ekranu - tytuł
          const Text(
            'Dziecięcy Lublin',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Color(0xFF5D4037),
            ),
          ),
          const SizedBox(height: 24),
          
          // Środek - dwa pandas
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Panda niebieska (braciszek)
              _PandaWidget(
                isOlder: true,
                color: Color(0xFF4A90E2),
                icon: Icons.pets,
              ),
              const SizedBox(width: 24),
              // Panda różowa (siostrzyczka)
              _PandaWidget(
                isOlder: false,
                color: Color(0xFFFFB6C1),
                icon: Icons.pets,
              ),
            ],
          ),
          const SizedBox(height: 24),
          
          // Chmury kategorii wokół
          _CategoryClouds(),
          
          // Słońce i buźki między chmurkami
          const _SunSmiles(),
          
          // Dolny przyciel
          const Padding(
            padding: EdgeInsets.only(top: 24),
            child: _AddButton(),
          ),
        ],
      ),
    );
  }
}

class _PandaWidget extends StatelessWidget {
  final bool isOlder;
  final Color color;
  final IconData icon;

  const _PandaWidget({
    required this.isOlder,
    required this.color,
    required this.icon,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(32),
      ),
      child: Icon(
        icon,
        size: 32,
        color: Colors.white,
      ),
    );
  }
}

class _CategoryClouds extends StatelessWidget {
  const _CategoryClouds({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      'Platforma Sprzedażowa',
      'Opieka zdrowotna',
      'Nianie',
      'Atrakcje',
      'Zajęcia dodatkowe',
      'Sklepy stacjonarne',
      'Korepetycje',
      'Pogaduchy',
      'Wydarzenia',
      'Edukacja',
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(10, (index) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4.0),
          child: Chip(
            label: Text(
              categories[index],
              style: const TextStyle(
                fontSize: 10,
                color: Color(0xFF5D4037),
              ),
            ),
            backgroundColor: Colors.blue.shade100,
            side: BorderSide.none,
          ),
        );
      }),
    );
  }
}

class _SunSmiles extends StatelessWidget {
  const _SunSmiles({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.sunny, size: 20, color: Color(0xFFFFF176)),
        SizedBox(width: 4),
        Icon(Icons.sentiment_satisfied, size: 20, color: Color(0xFFFFF176)),
        SizedBox(width: 4),
        Icon(Icons.sentiment_very_satisfied, size: 20, color: Color(0xFFFFF176)),
      ],
    );
  }
}

class _AddButton extends StatelessWidget {
  const _AddButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        // Akcja dodawania oferty
      },
      child: const Text('Dodaj rzecz'),
    );
  }
}