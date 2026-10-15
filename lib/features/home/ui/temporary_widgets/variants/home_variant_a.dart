import 'package:flutter/material.dart';

class HomeVariantAScreen extends StatelessWidget {
  const HomeVariantAScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _SwipeCard(
        onDismiss: () {
          // Logika odrzucenia - pokaz kolejna ofertę
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Odrzucono ofertę')),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Akcja dodawania oferty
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
        duration: Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        width: 320,
        height: 400,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [CardContent()],
        ),
      ),
    );
  }

  Container _buildDismissBackground() {
    return Container(
      color: Colors.red,
      alignment: Alignment.centerRight,
      padding: EdgeInsets.only(right: 20),
      child: Icon(Icons.close, color: Colors.white, size: 30),
    );
  }
}

class CardContent extends StatelessWidget {
  const CardContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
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
              color: Colors.black,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 8),
          Text(
            '0 zł (oddaj)',
            style: TextStyle(
              color: Colors.grey,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 8),
          Text(
            'Centrum',
            style: TextStyle(
              color: Colors.grey,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}