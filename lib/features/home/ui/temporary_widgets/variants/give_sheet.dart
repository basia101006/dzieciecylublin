import 'package:flutter/material.dart';

import 'theme.dart';
import 'fake_data.dart';

class GiveSheet extends StatefulWidget {
  const GiveSheet({
    super.key,
    required this.onClose,
    required this.onPublish,
  });

  final VoidCallback onClose;
  final void Function(Map<String, dynamic> data) onPublish;

  @override
  State<GiveSheet> createState() => _GiveSheetState();
}

class _GiveSheetState extends State<GiveSheet> {
  final PageController _pageController = PageController();
  int _currentStep = 0;
  static const _totalSteps = 4;

  final Map<String, dynamic> _formData = {
    'images': <String>[],
    'category': '',
    'title': '',
    'description': '',
    'price': 0,
    'isFree': false,
    'district': 'Moja dzielnica',
  };

  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  final _priceController = TextEditingController();

  @override
  void dispose() {
    _pageController.dispose();
    _titleController.dispose();
    _descController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  void _nextStep() {
    if (_validateCurrentStep()) {
      if (_currentStep < _totalSteps - 1) {
        _pageController.nextPage(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
        );
      } else {
        _publish();
      }
    }
    HapticFeedback.mediumImpact();
  }

  void _prevStep() {
    if (_currentStep > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
      );
    }
    HapticFeedback.lightImpact();
  }

  bool _validateCurrentStep() {
    switch (_currentStep) {
      case 0: // Zdjęcia
        return (_formData['images'] as List).isNotEmpty;
      case 1: // Kategoria
        return (_formData['category'] as String).isNotEmpty;
      case 2: // Tytuł/opis/cena
        if ((_formData['title'] as String).trim().isEmpty) return false;
        if (!(_formData['isFree'] as bool) && (_formData['price'] as int) <= 0) return false;
        return true;
      case 3: // Dzielnica
        return (_formData['district'] as String).isNotEmpty;
      default:
        return false;
    }
  }

  void _publish() {
    widget.onPublish(_formData);
    widget.onClose();
    HapticFeedback.heavyImpact();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return DraggableScrollableSheet(
      initialChildSize: 0.9,
      minChildSize: 0.6,
      maxChildSize: 0.95,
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
              _buildHeader(theme, cs, scrollController),
              _buildProgressIndicator(theme, cs),
              Expanded(
                child: PageView(
                  controller: _pageController,
                  physics: const NeverScrollableScrollPhysics(),
                  onPageChanged: (index) {
                    setState(() => _currentStep = index);
                  },
                  children: [
                    _buildStepPhotos(theme, cs),
                    _buildStepCategory(theme, cs),
                    _buildStepDetails(theme, cs),
                    _buildStepDistrict(theme, cs),
                  ],
                ),
              ),
              _buildNavigation(theme, cs),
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

  Widget _buildHeader(ThemeData theme, ColorScheme cs, ScrollController scrollController) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'Dodaj ogłoszenie',
              style: theme.textTheme.headlineMedium,
            ),
          ),
          IconButton(
            onPressed: widget.onClose,
            icon: Icon(Icons.close, color: cs.onSurfaceVariant),
            tooltip: 'Anuluj',
          ),
        ],
      ),
    );
  }

  Widget _buildProgressIndicator(ThemeData theme, ColorScheme cs) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      child: Row(
        children: List.generate(_totalSteps, (index) {
          final isActive = index <= _currentStep;
          return Expanded(
            child: Container(
              height: 4,
              margin: EdgeInsets.only(right: index < _totalSteps - 1 ? 8 : 0),
              decoration: BoxDecoration(
                color: isActive ? cs.primary : cs.surfaceVariant,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildStepPhotos(ThemeData theme, ColorScheme cs) {
    final images = _formData['images'] as List<String>;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Zdjęcia (min 1, max 6)',
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              ...images.asMap().entries.map((entry) {
                final index = entry.key;
                return Stack(
                  children: [
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: cs.surfaceVariant,
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          images[index],
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) =>
                              Icon(Icons.image, size: 40, color: cs.onSurfaceVariant),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 4,
                      right: 4,
                      child: GestureDetector(
                        onTap: () {
                          setState(() => images.removeAt(index));
                          HapticFeedback.lightImpact();
                        },
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: cs.error,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.close,
                            size: 14,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              }),
              if (images.length < 6)
                GestureDetector(
                  onTap: () {
                    setState(() => images.add('assets/fake/placeholder.jpg'));
                    HapticFeedback.lightImpact();
                  },
                  child: Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: cs.outline,
                        width: 2,
                        strokeAlign: BorderSide.strokeAlignInside,
                      ),
                      color: cs.surfaceVariant,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.add_photo_alternate, size: 32, color: cs.onSurfaceVariant),
                        const SizedBox(height: 4),
                        Text(
                          'Dodaj',
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: cs.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStepCategory(ThemeData theme, ColorScheme cs) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Kategoria',
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Text(
            'Wybierz jedną kategorię',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: cs.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: actionCategories.map((category) {
              final isSelected = _formData['category'] == category;
              return FilterChip(
                label: Text(category),
                selected: isSelected,
                onSelected: (_) {
                  setState(() => _formData['category'] = category);
                  HapticFeedback.lightImpact();
                },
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
      ),
    );
  }

  Widget _buildStepDetails(ThemeData theme, ColorScheme cs) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Szczegóły',
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: 24),
          TextField(
            controller: _titleController,
            decoration: const InputDecoration(
              labelText: 'Tytuł',
              hintText: 'np. Wózek 3w1 Cybex Priam',
            ),
            textCapitalization: TextCapitalization.words,
            onChanged: (v) => _formData['title'] = v,
            maxLength: 80,
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _descController,
            decoration: const InputDecoration(
              labelText: 'Opis (opcjonalnie)',
              hintText: 'Stan, wiek, komplet, doposażenie...',
            ),
            textCapitalization: TextCapitalization.sentences,
            maxLines: 3,
            onChanged: (v) => _formData['description'] = v,
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Checkbox(
                value: _formData['isFree'],
                onChanged: (v) {
                  setState(() {
                    _formData['isFree'] = v ?? false;
                    if (_formData['isFree'] == true) {
                      _formData['price'] = 0;
                      _priceController.clear();
                    }
                  });
                  HapticFeedback.lightImpact();
                },
                activeColor: cs.primary,
              ),
              const SizedBox(width: 8),
              Text(
                'ZA DARMO',
                style: theme.textTheme.titleLarge?.copyWith(
                  color: _formData['isFree'] ? cs.primary : cs.onSurfaceVariant,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          if (!_formData['isFree']) ...[
            const SizedBox(height: 16),
            TextField(
              controller: _priceController,
              decoration: const InputDecoration(
                labelText: 'Cena (zł)',
                hintText: 'np. 150',
                prefixText: '',
              ),
              keyboardType: TextInputType.number,
              textCapitalization: TextCapitalization.none,
              onChanged: (v) {
                _formData['price'] = int.tryParse(v) ?? 0;
              },
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildStepDistrict(ThemeData theme, ColorScheme cs) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Dzielnica odbioru',
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Text(
            'Gdzie kupujący może odebrać przedmiot?',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: cs.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: actionDistricts.map((district) {
              final isSelected = _formData['district'] == district;
              return FilterChip(
                label: Text(district),
                selected: isSelected,
                onSelected: (_) {
                  setState(() => _formData['district'] = district);
                  HapticFeedback.lightImpact();
                },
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
      ),
    );
  }

  Widget _buildNavigation(ThemeData theme, ColorScheme cs) {
    final isLastStep = _currentStep == _totalSteps - 1;
    final canProceed = _validateCurrentStep();

    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
      child: Row(
        children: [
          if (_currentStep > 0)
            Expanded(
              child: OutlinedButton(
                onPressed: _prevStep,
                child: const Text('WSTECZ'),
              ),
            ),
          if (_currentStep > 0) const SizedBox(width: 16),
          Expanded(
            child: FilledButton(
              onPressed: canProceed ? _nextStep : null,
              child: Text(isLastStep ? 'PUBLIKUJ' : 'DALEJ'),
            ),
          ),
        ],
      ),
    );
  }
}