import 'package:flutter/material.dart';

import '../widgets/fab_button.dart';

class HomeMinimalScreen extends StatelessWidget {
  const HomeMinimalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // White background
          const ColoredBox(
            color: Colors.white,
            child: SizedBox.expand(),
          ),
          // App title at top left
          Padding(
            padding: const EdgeInsets.all(24),
            child: Text(
              'Dziecięcy Lublin',
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Color(0xFF212121),
              ),
            ),
          ),
          // Main CTA in center
          Center(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: FabButton(
                backgroundColor: Color(0xFF4CAF50),
                foregroundColor: Colors.white,
                label: '+ Dodaj rzecz',
                onPressed: () {},
              ),
            ),
          ),
        ],
      ),
    );
  }
}