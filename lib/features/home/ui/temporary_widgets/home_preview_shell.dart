import 'package:flutter/material.dart';

class HomePreviewShell extends StatelessWidget {
  const HomePreviewShell({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Warianty Home',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          ...List.generate(10, (index) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
              child: Chip(
                label: Text('Wariant ${String.fromCharCode(65 + index)}'),
                backgroundColor: Colors.blue.shade100,
              ),
            );
          }),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {},
            child: const Text('Wybierz wariant'),
          ),
        ],
      ),
    );
  }
}