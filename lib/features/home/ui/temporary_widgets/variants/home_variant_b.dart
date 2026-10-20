import 'package:flutter/material.dart';

class HomeVariantBScreen extends StatelessWidget {
  const HomeVariantBScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final milestones = [
      {'label': 'Znaleziono rzecz', 'description': 'Przeglądasz ofertę dziecięcą', 'icon': Icons.search, 'isActive': true},
      {'label': 'Zatwierdzono wymianę', 'description': 'Umówiono się na spotkanie', 'icon': Icons.check_circle, 'isActive': false},
      {'label': 'Umówiono się', 'description': 'Wybrano datę i miejsce', 'icon': Icons.calendar_today, 'isActive': false},
      {'label': 'Odbiór completed', 'description': 'Odebrano rzecz', 'icon': Icons.done, 'isActive': false},
    ];

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppBar(
            title: const Text('Mój postęp'),
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
            elevation: 0,
          ),
          const SizedBox(height: 24),
          _buildTimeline(context, milestones),
          const Spacer(),
          _buildCTA(context),
        ],
      ),
      bottomNavigationBar: _buildBottomBar(context),
    );
  }

  Widget _buildTimeline(BuildContext context, List<dynamic> milestones) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: List.generate(milestones.length, (index) {
          final m = milestones[index];
          final isActive = m['isActive'];
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: isActive ? Colors.blue : Colors.grey,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(
                    m['icon'],
                    size: 20,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        m['label'],
                        style: TextStyle(
                          fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
                          color: isActive ? Colors.blue : Colors.grey,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        m['description'],
                        style: const TextStyle(
                          color: Color(0xFF5F6368),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _buildCTA(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: ElevatedButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Dołącz do rozegranej')),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Color(0xFF4A90E2),
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 56),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: const Text('Dołącz do rozegranej'),
      ),
    );
  }

  Widget _buildBottomBar(context) {
    return Container(
      color: Colors.grey[200],
      height: 56,
      child: const Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            Icon(Icons.favorite_border),
            SizedBox(width: 8),
            Text('Obserwowani'),
            Spacer(),
            Icon(Icons.message),
          ],
        ),
      ),
    );
  }
}