import 'package:flutter/material.dart';

class HomeVariantGScreen extends StatelessWidget {
  const HomeVariantGScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _SearchBar(colorScheme: colorScheme),
            const SizedBox(height: 32),
            _SuggestedSearches(colorScheme: colorScheme),
          ],
        ),
      ),
    );
  }
}

class _SearchBar extends StatelessWidget {
  final ColorScheme colorScheme;

  const _SearchBar({
    required this.colorScheme,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Czego szukasz?',
          hintStyle: TextStyle(
            color: colorScheme.onSurfaceVariant,
            fontSize: 14,
          ),
          prefixIcon: Icon(
            Icons.search,
            color: colorScheme.onSurfaceVariant,
            size: 20,
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        ),
        onSubmitted: (_) {
          // Wykonaj wyszukiwanie
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Przeprowadzono wyszukiwanie')),
          );
        },
      ),
    );
  }
}

class _SuggestedSearches extends StatelessWidget {
  final ColorScheme colorScheme;

  const _SuggestedSearches({
    required this.colorScheme,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _SuggestedSearchButton(
          text: 'Czyste buciki',
          isSelected: false,
          colorScheme: colorScheme,
        ),
        const SizedBox(width: 8),
        _SuggestedSearchButton(
          text: 'Zabawka edukacyjna',
          isSelected: false,
          colorScheme: colorScheme,
        ),
        const SizedBox(width: 8),
        _SuggestedSearchButton(
          text: 'Wózek spacerowy',
          isSelected: false,
          colorScheme: colorScheme,
        ),
        const SizedBox(width: 8),
        _SuggestedSearchButton(
          text: 'Deska do krojenia',
          isSelected: false,
          colorScheme: colorScheme,
        ),
      ],
    );
  }
}

class _SuggestedSearchButton extends StatelessWidget {
  final String text;
  final bool isSelected;
  final ColorScheme colorScheme;

  const _SuggestedSearchButton({
    required this.text,
    required this.isSelected,
    required this.colorScheme,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        // Wybierz to szybkie wyszukiwanie
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Wybrano: $text')),
        );
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected
            ? colorScheme.primary
            : colorScheme.surface,
        foregroundColor: isSelected
            ? Colors.white
            : colorScheme.onSurface,
      ),
      child: Text(text),
    );
  }
}