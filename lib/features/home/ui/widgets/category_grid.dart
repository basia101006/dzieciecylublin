import 'package:flutter/material.dart';

/// Widget siatki kategorii na ekranie głównym.
/// Wyświetla wszystkie 10 kategorii w układzie Wrap z opcją wyróżnienia priorytetowej kategorii.
class CategoryGrid extends StatelessWidget {
  final List<String> categoryLabels;
  final Map<String, Color> categoryColors;
  final String? priorityCategory;
  final ValueChanged<String>? onCategorySelected;

  const CategoryGrid({
    super.key,
    required this.categoryLabels,
    required this.categoryColors,
    this.priorityCategory,
    this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    // Platforma Sprzedażowa jest zawsze na pierwszym miejscu
    final allCategories = List<String>.from(categoryLabels);
    allCategories.sort((a, b) {
      if (a == 'Platforma Sprzedażowa') return -1;
      if (b == 'Platforma Sprzedażowa') return 1;
      return 0;
    });

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      alignment: WrapAlignment.start,
      children: allCategories.map((label) => _buildCategoryChip(
          label,
          categoryColors[label] ?? Colors.grey,
          label == priorityCategory,
          onCategorySelected)).toList();
    );
  }

  Widget _buildCategoryChip(
    String label,
    Color color,
    bool isSelected,
    ValueChanged<String>? onSelected,
  ) {
    return GestureDetector(
      onTap: onSelected != null ? () => onSelected(label) : null,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            color: isSelected ? color : Colors.white70,
          ),
        ),
      ),
    );
  }
}