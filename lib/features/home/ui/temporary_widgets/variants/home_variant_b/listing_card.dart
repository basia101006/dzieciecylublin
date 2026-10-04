import 'package:flutter/material.dart';

import 'theme.dart';
import 'fake_data.dart';

class ListingCard extends StatelessWidget {
  const ListingCard({
    super.key,
    required this.listing,
    required this.onTap,
    this.index = 0,
  });

  final Listing listing;
  final VoidCallback onTap;
  final int index;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 300 + (index * 60)),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 20 * (1 - value)),
            child: child,
          ),
        );
      },
      child: Card(
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          splashColor: cs.primary.withValues(alpha: 0.1),
          highlightColor: cs.primary.withValues(alpha: 0.05),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildImage(theme, cs),
              Padding(
                padding: const EdgeInsets.all(16),
                child: _buildContent(theme, cs),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImage(ThemeData theme, ColorScheme cs) {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
      child: AspectRatio(
        aspectRatio: 16 / 10,
        child: Container(
          color: cs.surfaceVariant,
          width: double.infinity,
          child: listing.imageUrl.isNotEmpty
              ? Image.asset(
                  listing.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => _placeholderIcon(theme, cs),
                )
              : _placeholderIcon(theme, cs),
        ),
      ),
    );
  }

  Widget _placeholderIcon(ThemeData theme, ColorScheme cs) {
    return Center(
      child: Icon(
        _iconForCategory(listing.category),
        size: 48,
        color: cs.onSurfaceVariant.withValues(alpha: 0.5),
      ),
    );
  }

  Widget _buildContent(ThemeData theme, ColorScheme cs) {
    final seller = listing.seller;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (seller != null) _buildSellerRow(theme, cs, seller),
        const SizedBox(height: 12),
        Text(
          listing.title,
          style: theme.textTheme.headlineSmall,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: _buildPriceChip(theme, cs),
            ),
            const SizedBox(width: 8),
            _buildCategoryChip(theme, cs),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            _buildDistanceChip(theme, cs),
            const SizedBox(width: 12),
            _buildTimeChip(theme, cs),
          ],
        ),
      ],
    );
  }

  Widget _buildSellerRow(ThemeData theme, ColorScheme cs, Seller seller) {
    return Row(
      children: [
        CircleAvatar(
          radius: 18,
          backgroundColor: Color(seller.avatarColor),
          backgroundImage: seller.avatarImage != null ? AssetImage(seller.avatarImage!) : null,
          child: seller.avatarImage == null
              ? Text(
                  seller.initial,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                )
              : null,
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                seller.name,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                '${seller.district} • ${listing.timeAgo}',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: cs.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPriceChip(ThemeData theme, ColorScheme cs) {
    final isFree = listing.isFree;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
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
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: cs.surfaceVariant,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        listing.category,
        style: theme.textTheme.labelSmall?.copyWith(
          color: cs.onSurfaceVariant,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildDistanceChip(ThemeData theme, ColorScheme cs) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: cs.surfaceVariant,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.location_on_outlined,
            size: 13,
            color: cs.onSurfaceVariant,
          ),
          const SizedBox(width: 4),
          Text(
            listing.distance,
            style: theme.textTheme.labelSmall?.copyWith(
              color: cs.onSurfaceVariant,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeChip(ThemeData theme, ColorScheme cs) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: cs.surfaceVariant,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.access_time,
            size: 13,
            color: cs.onSurfaceVariant,
          ),
          const SizedBox(width: 4),
          Text(
            listing.timeAgo,
            style: theme.textTheme.labelSmall?.copyWith(
              color: cs.onSurfaceVariant,
              fontWeight: FontWeight.w500,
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