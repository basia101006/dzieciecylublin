import 'package:flutter/material.dart';

class HomeVariantAScreen extends StatelessWidget {
  const HomeVariantAScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Podstawowy ekran - nie niezbędne skomplikowane widgety na start
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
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
            const SizedBox(height: 24),
            
            // Dwa pandas jako prostokąty kolorowe
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Panda niebieska
                Container(
                  width: 60,
                  height: 60,
                  color: Color(0xFF4A90E2),
                ),
                const SizedBox(width: 24),
                // Panda różowa
                Container(
                  width: 60,
                  height: 60,
                  color: Color(0xFFFFB6C1),
                ),
              ],
            ),
            const SizedBox(height: 24),
            
            // Tekst informacyjny
            const Text(
              'Wariant A: Dwie Pandy i Chmurki Kategorii',
              style: TextStyle(
                fontSize: 18,
                color: Color(0xFF5D4037),
              ),
            ),
          ],
        ),
      ),
    );
  }
}