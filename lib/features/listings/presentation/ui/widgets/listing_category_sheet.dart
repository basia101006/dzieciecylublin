import 'package:flutter/material.dart';

import '../../../../../l10n/l10n.dart';
import '../../../models/listing_categories.dart';
import '../listing_filter_labels.dart';

/// Category shortcut opened from the bottom navigation. Pops the selected
/// category slug, or an empty string for "all categories".
class ListingCategorySheet extends StatelessWidget {
  const ListingCategorySheet({super.key, required this.selected});

  final Set<String> selected;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final categories = listingCategoryOptions.toList()
      ..sort(
        (a, b) => listingCategoryLabel(l10n, a).toLowerCase().compareTo(
          listingCategoryLabel(l10n, b).toLowerCase(),
        ),
      );

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              l10n.listingCategorySheetTitle,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 12),
            Flexible(
              child: SingleChildScrollView(
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    ChoiceChip(
                      label: Text(l10n.listingCategoryAll),
                      selected: selected.isEmpty,
                      onSelected: (_) => Navigator.of(context).pop(''),
                    ),
                    for (final category in categories)
                      ChoiceChip(
                        label: Text(listingCategoryLabel(l10n, category)),
                        selected: selected.contains(category),
                        onSelected: (_) =>
                            Navigator.of(context).pop(category),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
