import 'package:flutter/material.dart';

import 'theme.dart';
import 'fake_data.dart';

class DistrictChips extends StatelessWidget {
  const DistrictChips({
    super.key,
    required this.selectedDistrictId,
    required this.onDistrictChanged,
  });

  final String selectedDistrictId;
  final void Function(String districtId) onDistrictChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: districtChips.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final label = districtChips[index];
          final districtId = districtChipToId[label] ?? 'all';
          final isSelected = districtId == selectedDistrictId;

          return FilterChip(
            label: Text(label),
            selected: isSelected,
            onSelected: (_) => onDistrictChanged(districtId),
            showCheckmark: false,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            labelStyle: theme.textTheme.labelLarge?.copyWith(
              color: isSelected ? cs.onPrimaryContainer : cs.onSurface,
              fontWeight: FontWeight.w600,
            ),
            backgroundColor: cs.surfaceVariant,
            selectedColor: cs.primaryContainer,
            checkmarkColor: cs.onPrimaryContainer,
            side: BorderSide.none,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            visualDensity: VisualDensity.compact,
          );
        },
      ),
    );
  }
}