import 'package:flutter/material.dart';

import 'theme.dart';
import 'fake_data.dart';

class HelpSheet extends StatefulWidget {
  const HelpSheet({
    super.key,
    required this.onClose,
    required this.onAsk,
  });

  final VoidCallback onClose;
  final void Function(Map<String, dynamic> data) onAsk;

  @override
  State<HelpSheet> createState() => _HelpSheetState();
}

class _HelpSheetState extends State<HelpSheet> {
  final _questionController = TextEditingController();
  final Set<String> _selectedTopics = {};

  @override
  void dispose() {
    _questionController.dispose();
    super.dispose();
  }

  void _toggleTopic(String topic) {
    setState(() {
      if (_selectedTopics.contains(topic)) {
        _selectedTopics.remove(topic);
      } else {
        _selectedTopics.add(topic);
      }
    });
    HapticFeedback.lightImpact();
  }

  void _useTemplate(String template) {
    setState(() {
      _questionController.text = template;
    });
    HapticFeedback.lightImpact();
  }

  void _submit() {
    if (_questionController.text.trim().isNotEmpty) {
      widget.onAsk({
        'question': _questionController.text.trim(),
        'topics': _selectedTopics.toList(),
      });
      widget.onClose();
      HapticFeedback.mediumImpact();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return DraggableScrollableSheet(
      initialChildSize: 0.85,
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
              _buildHeader(theme, cs),
              Expanded(
                child: ListView(
                  controller: scrollController,
                  padding: const EdgeInsets.all(24),
                  children: [
                    _buildQuestionField(theme, cs),
                    const SizedBox(height: 24),
                    _buildTopics(theme, cs),
                    const SizedBox(height: 24),
                    _buildTemplates(theme, cs),
                    const SizedBox(height: 24),
                    _buildSubmitButton(theme, cs),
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
              'O co chodzi?',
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

  Widget _buildQuestionField(ThemeData theme, ColorScheme cs) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Twoje pytanie',
          style: theme.textTheme.titleLarge,
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _questionController,
          decoration: const InputDecoration(
            hintText: 'np. Gdzie w Lublinie kupić dobry fotelik?',
            border: OutlineInputBorder(),
          ),
          textCapitalization: TextCapitalization.sentences,
          maxLines: 4,
          minLines: 3,
          autofocus: true,
        ),
        const SizedBox(height: 8),
        Text(
          'Opisz problem lub pytanie. Mammy chętnie pomogą.',
          style: theme.textTheme.bodySmall?.copyWith(
            color: cs.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  Widget _buildTopics(ThemeData theme, ColorScheme cs) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Temat (opcjonalnie)',
          style: theme.textTheme.titleLarge,
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: helpTopics.map((topic) {
            final isSelected = _selectedTopics.contains(topic);
            return FilterChip(
              label: Text(topic),
              selected: isSelected,
              onSelected: (_) => _toggleTopic(topic),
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

  Widget _buildTemplates(ThemeData theme, ColorScheme cs) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Szybkie szablony',
          style: theme.textTheme.titleLarge,
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: helpTemplates.map((template) {
            return ActionChip(
              label: Text(template),
              onPressed: () => _useTemplate(template),
              avatar: Icon(
                Icons.auto_awesome,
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

  Widget _buildSubmitButton(ThemeData theme, ColorScheme cs) {
    final canSubmit = _questionController.text.trim().isNotEmpty;
    return FilledButton(
      onPressed: canSubmit ? _submit : null,
      style: FilledButton.styleFrom(
        backgroundColor: cs.tertiary,
        foregroundColor: cs.onTertiary,
        disabledBackgroundColor: cs.surfaceContainerHighest,
        disabledForegroundColor: cs.onSurfaceVariant.withValues(alpha: 0.5),
      ),
      child: const Text('ZAPYTAJ MAMMY'),
    );
  }
}