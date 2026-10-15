import 'package:flutter/material.dart';

class HomeVariantCScreen extends StatelessWidget {
  const HomeVariantCScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _BigFAB(colorScheme: colorScheme),
            const SizedBox(height: 32),
            Text(
              'Dodaj ogłoszenie w 2 minuty',
              style: textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Przebieg krok po kroku: zdjęcie → opis → kategoria i dzielnica',
              style: textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
      bottomNavigationBar: _StepIndicator(),
    );
  }
}

class _BigFAB extends StatelessWidget {
  final ColorScheme colorScheme;

  const _BigFAB({
    required this.colorScheme,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: Duration(milliseconds: 300),
      child: Container(
        key: ValueKey<bool>(true),
        width: 88,
        height: 88,
        decoration: BoxDecoration(
          color: colorScheme.primary,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: colorScheme.shadow.withValues(alpha: 0.4),
              blurRadius: 12,
              offset: Offset(0, 6),
            ),
          ],
        ),
        child: IconButton(
          icon: Icon(
            Icons.add,
            color: Colors.white,
            size: 48,
          ),
          onPressed: () {
            // Start krok po kroku dodawania oferty
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Rozpocznij dodawanie oferty')),
            );
          },
          tooltip: 'Dodaj ogłoszenie w 2 minuty',
        ),
      ),
    );
  }
}

class _StepIndicator extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _StepDot(isActive: true),
          _StepDot(isActive: true),
          _StepDot(isActive: true),
        ],
      ),
    );
  }
}

class _StepDot extends StatelessWidget {
  final bool isActive;

  const _StepDot({
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(
        color: isActive ? Color(0xFF673AB7) : Colors.grey,
        shape: BoxShape.circle,
      ),
    );
  }
}