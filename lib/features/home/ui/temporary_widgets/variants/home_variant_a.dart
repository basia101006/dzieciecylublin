import 'package:flutter/material.dart';

class HomeVariantAScreen extends StatelessWidget {
  const HomeVariantAScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _SwipeCard(
        onDismiss: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Odrzucono ofertę')),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Dodaj ogłoszenie')),
          );
        },
        tooltip: 'Dodaj ogłoszenie',
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _SwipeCard extends StatelessWidget {
  final VoidCallback onDismiss;

  const _SwipeCard({
    required this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: const Key('swipe_card'),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onDismiss.call(),
      background: _buildDismissBackground(),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        width: 320,
        height: 400,
        decoration: BoxDecoration(
          color: const Color(0xFFF8F0FF),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: const [_CardContent()],
        ),
      ),
    );
  }

  Container _buildDismissBackground() {
    return Container(
      color: const Color(0xFFFF8A65),
      alignment: Alignment.centerRight,
      padding: const EdgeInsets.only(right: 20),
      child: const Icon(Icons.close, color: Colors.white, size: 30),
    );
  }
}

class _CardContent extends StatelessWidget {
  const _CardContent();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: const [
          Icon(
            Icons.pets,
            size: 64,
            color: Color(0xFF673AB7),
          ),
          SizedBox(height: 16),
          Text(
            'Czyste buciki wielkoformatowe',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Color(0xFF5D4037),
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 8),
          Text(
            '0 zł (oddaj)',
            style: TextStyle(
              color: Color(0xFF7D858E),
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 8),
          Text(
            'Lublin',
            style: TextStyle(
              color: Color(0xFF7D858E),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}