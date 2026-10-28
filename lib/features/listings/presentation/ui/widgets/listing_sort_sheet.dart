import 'package:flutter/material.dart';

import '../../../../../l10n/l10n.dart';
import '../../../models/listing_sort_option.dart';
import '../listing_filter_labels.dart';

class ListingSortSheet extends StatelessWidget {
  const ListingSortSheet({super.key, required this.selected});

  final ListingSortOption selected;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return SafeArea(
      top: false,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const _SheetHandle(),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                l10n.sortTitle,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Colors.black87,
                ),
              ),
            ),
          ),
          for (final option in ListingSortOption.values)
            ListTile(
              leading: Icon(_iconFor(option)),
              title: Text(listingSortLabel(l10n, option)),
              trailing: option == selected
                  ? const Icon(Icons.check, color: Colors.blue)
                  : null,
              onTap: () => Navigator.of(context).pop(option),
            ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  IconData _iconFor(ListingSortOption option) {
    return switch (option) {
      ListingSortOption.newest => Icons.schedule,
      ListingSortOption.cheapest => Icons.arrow_downward,
      ListingSortOption.mostExpensive => Icons.arrow_upward,
      ListingSortOption.nearest => Icons.near_me_outlined,
    };
  }
}

class _SheetHandle extends StatelessWidget {
  const _SheetHandle();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 4),
      child: Container(
        width: 40,
        height: 4,
        decoration: BoxDecoration(
          color: Colors.grey.shade300,
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }
}
