import 'package:flutter/material.dart';

import 'theme.dart';
import 'fake_data.dart';

class ListingCard extends StatelessWidget {
  const ListingCard({
    super.key,
    required this.listing,
    required this.onTap,
  });

  final Listing listing;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Material(
      color: cs.surface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        splashColor: cs.primary.withValues(alpha: 0.1),
        highlightColor: cs.primary.withValues(alpha: 0.05),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildImage(theme, cs),
              const SizedBox(width: 16),
              Expanded(child: _buildContent(theme, cs)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImage(ThemeData theme, ColorScheme cs) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 80,
        height: 80,
        color: cs.surfaceVariant,
        child: listing.imageUrl.isNotEmpty
            ? Image.asset(
                listing.imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => _placeholderIcon(theme, cs),
              )
            : _placeholderIcon(theme, cs),
      ),
    );
  }

  Widget _placeholderIcon(ThemeData theme, ColorScheme cs) {
    return Icon(
      _iconForCategory(listing.category),
      size: 32,
      color: cs.onSurfaceVariant,
    );
  }

  Widget _buildContent(ThemeData theme, ColorScheme cs) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                listing.title,
                style: theme.textTheme.titleLarge,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 8),
            _buildPriceChip(theme, cs),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            _buildCategoryChip(theme, cs),
            const SizedBox(width: 8),
            _buildDistanceChip(theme, cs),
          ],
        ),
        if (listing.sellerName != null) ...[
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(
                Icons.person_outline,
                size: 14,
                color: cs.onSurfaceVariant,
              ),
              const SizedBox(width: 4),
              Text(
                listing.sellerName!,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: cs.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }

  Widget _buildPriceChip(ThemeData theme, ColorScheme cs) {
    final isFree = listing.isFree;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: isFree ? cs.secondaryContainer : cs.primaryContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        listing.formattedPrice,
        style: theme.textTheme.labelLarge?.copyWith(
          color: isFree ? cs.onSecondaryContainer : cs.onPrimaryContainer,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget _buildCategoryChip(ThemeData theme, ColorScheme cs) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: cs.surfaceVariant,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        listing.category,
        style: theme.textTheme.bodySmall?.copyWith(
          color: cs.onSurfaceVariant,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildDistanceChip(ThemeData theme, ColorScheme cs) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: cs.surfaceVariant,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.location_on_outlined,
            size: 12,
            color: cs.onSurfaceVariant,
          ),
          const SizedBox(width: 4),
          Text(
            listing.location.latitude.toStringAsFixed(1),
            style: theme.textTheme.bodySmall?.copyWith(
              color: cs.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  IconData _iconForCategory(String category) {
    switch (category) {
      case 'Wózki':
        return Icons.directions_stroller;
      case 'Ubrania':
        return Icons.checkroom;
      case 'Sprzęt':
        return Icons.build;
      case 'Zabawki':
        return Icons.toys;
      case 'Tekstylia':
        return Icons.bedtime;
      case 'Buty':
        return Icons.sports_football;
      case 'Fotelik':
        return Icons.child_care;
      case 'Kąpiel':
        return Icons.bathtub;
      case 'Kuchnia':
        return Icons.kitchen;
      default:
        return Icons.inventory_2;
    }
  }
}