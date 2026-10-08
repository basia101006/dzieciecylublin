import 'package:flutter/material.dart';

import 'theme.dart';
import 'fake_data.dart';

class SearchSheet extends StatefulWidget {
  const SearchSheet({
    super.key,
    required this.onSearch,
    required this.onClose,
  });

  final void Function({
    required List<String> categories,
    required List<String> districts,
  }) onSearch;
  final VoidCallback onClose;

  @override
  State<SearchSheet> createState() => _SearchSheetState();
}

class _SearchSheetState extends State<SearchSheet> {
  final Set<String> _selectedCategories = {};
  final Set<String> _selectedDistricts = {'Moja dzielnica'};

  void _toggleCategory(String category) {
    setState(() {
      if (_selectedCategories.contains(category)) {
        _selectedCategories.remove(category);
      } else {
        _selectedCategories.add(category);
      }
    });
    HapticFeedback.lightImpact();
  }

  void _toggleDistrict(String district) {
    setState(() {
      if (district == 'Moja dzielnica' || district == 'Wszystkie') {
        _selectedDistricts.clear();
        _selectedDistricts.add(district);
      } else {
        _selectedDistricts.remove('Moja dzielnica');
        _selectedDistricts.remove('Wszystkie');
        if (_selectedDistricts.contains(district)) {
          _selectedDistricts.remove(district);
        } else {
          _selectedDistricts.add(district);
        }
        if (_selectedDistricts.isEmpty) {
          _selectedDistricts.add('Moja dzielnica');
        }
      }
    });
    HapticFeedback.lightImpact();
  }

  void _onQuickLink(String link) {
    HapticFeedback.mediumImpact();
    widget.onClose();
    widget.onSearch(
      categories: link == 'Tylko za darmo' ? [] : [],
      districts: link == 'W mojej dzielnicy' ? ['Moja dzielnica'] : [],
    );
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Szybkie wyszukiwanie: $link – placeholder'),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return DraggableScrollableSheet(
      initialChildSize: 0.75,
      minChildSize: 0.5,
      maxChildSize: 0.9,
      expand: false,
      shouldCloseOnMinExtent: true,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: cs.surface,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            children: [
              _buildHandle(theme, cs),
              _buildHeader(theme, cs),
              Expanded(
                child: ListView(
                  controller: scrollController,
                  padding: const EdgeInsets.all(24),
                  children: [
                    _buildSection(
                      theme,
                      cs,
                      'Kategorie',
                      actionCategories,
                      _selectedCategories,
                      _toggleCategory,
                    ),
                    const SizedBox(height: 24),
                    _buildSection(
                      theme,
                      cs,
                      'Dzielnice',
                      actionDistricts,
                      _selectedDistricts,
                      _toggleDistrict,
                    ),
                    const SizedBox(height: 24),
                    _buildQuickLinks(theme, cs),
                    const SizedBox(height: 24),
                    _buildSearchButton(theme, cs),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHandle(ThemeData theme, ColorScheme cs) {
    return Container(
      margin: const EdgeInsets.only(top: 8, bottom: 4),
      width: 36,
      height: 4,
      decoration: BoxDecoration(
        color: cs.onSurfaceVariant.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }

  Widget _buildHeader(ThemeData theme, ColorScheme cs) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'Co szukasz?',
              style: theme.textTheme.headlineMedium,
            ),
          ),
          IconButton(
            onPressed: widget.onClose,
            icon: Icon(Icons.close, color: cs.onSurfaceVariant),
            tooltip: 'Zamknij',
          ),
        ],
      ),
    );
  }

  Widget _buildSection(
    ThemeData theme,
    ColorScheme cs,
    String title,
    List<String> options,
    Set<String> selected,
    void Function(String) onToggle,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: theme.textTheme.titleLarge,
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: options.map((option) {
            final isSelected = selected.contains(option);
            return FilterChip(
              label: Text(option),
              selected: isSelected,
              onSelected: (_) => onToggle(option),
              showCheckmark: false,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              labelStyle: theme.textTheme.labelLarge?.copyWith(
                color: isSelected ? cs.onPrimaryContainer : cs.onSurface,
                fontWeight: FontWeight.w500,
              ),
              backgroundColor: cs.surfaceVariant,
              selectedColor: cs.primaryContainer,
              side: BorderSide.none,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              visualDensity: VisualDensity.compact,
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildQuickLinks(ThemeData theme, ColorScheme cs) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Szybkie linki',
          style: theme.textTheme.titleLarge,
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: quickSearchLinks.map((link) {
            return ActionChip(
              label: Text(link),
              onPressed: () => _onQuickLink(link),
              avatar: Icon(
                link == 'W mojej dzielnicy'
                    ? Icons.location_on
                    : link == 'Tylko za darmo'
                        ? Icons.free_cancellation
                        : Icons.new_releases,
                size: 16,
                color: cs.primary,
              ),
              backgroundColor: cs.surfaceVariant,
              labelStyle: theme.textTheme.labelLarge?.copyWith(
                color: cs.onSurface,
                fontWeight: FontWeight.w500,
              ),
              side: BorderSide.none,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              visualDensity: VisualDensity.compact,
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildSearchButton(ThemeData theme, ColorScheme cs) {
    final hasSelection = _selectedCategories.isNotEmpty || _selectedDistricts.isNotEmpty;
    return FilledButton(
      onPressed: hasSelection
          ? () {
              widget.onSearch(
                categories: _selectedCategories.toList(),
                districts: _selectedDistricts.toList(),
              );
              widget.onClose();
              HapticFeedback.mediumImpact();
            }
          : null,
      style: FilledButton.styleFrom(
        backgroundColor: cs.primary,
        foregroundColor: cs.onPrimary,
        disabledBackgroundColor: cs.surfaceContainerHighest,
        disabledForegroundColor: cs.onSurfaceVariant.withValues(alpha: 0.5),
      ),
      child: const Text('POKAŻ WYNIKI'),
    );
  }
}