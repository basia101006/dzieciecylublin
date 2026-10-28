import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../../l10n/l10n.dart';
import '../../../models/listing_model.dart';

enum ListingResultLayout { gallery, list, mosaic }

class ListingResultCard extends StatelessWidget {
  const ListingResultCard({
    super.key,
    required this.listing,
    required this.layout,
  });

  final ListingModel listing;
  final ListingResultLayout layout;

  @override
  Widget build(BuildContext context) {
    return switch (layout) {
      ListingResultLayout.gallery => _GalleryCard(listing: listing),
      ListingResultLayout.list => _ListCard(listing: listing),
      ListingResultLayout.mosaic => _MosaicCard(listing: listing),
    };
  }
}

class _GalleryCard extends StatelessWidget {
  const _GalleryCard({required this.listing});

  final ListingModel listing;

  @override
  Widget build(BuildContext context) {
    return _CardSurface(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: _Thumbnail(
              category: listing.category,
              isNew: listing.isNew,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  listing.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                _PriceText(pricePln: listing.pricePln),
                const SizedBox(height: 4),
                _DistanceRow(distanceKm: listing.distanceKm),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ListCard extends StatelessWidget {
  const _ListCard({required this.listing});

  final ListingModel listing;

  @override
  Widget build(BuildContext context) {
    return _CardSurface(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            SizedBox(
              width: 76,
              height: 76,
              child: _Thumbnail(
                category: listing.category,
                isNew: false,
                iconSize: 34,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    listing.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  _PriceText(pricePln: listing.pricePln),
                  const SizedBox(height: 4),
                  _DistanceRow(distanceKm: listing.distanceKm),
                ],
              ),
            ),
            if (listing.isNew) const _NewBadge(),
          ],
        ),
      ),
    );
  }
}

class _MosaicCard extends StatelessWidget {
  const _MosaicCard({required this.listing});

  final ListingModel listing;

  @override
  Widget build(BuildContext context) {
    return _CardSurface(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: _Thumbnail(
              category: listing.category,
              isNew: false,
              iconSize: 28,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  listing.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 2),
                _PriceText(pricePln: listing.pricePln, fontSize: 13),
                const SizedBox(height: 2),
                _DistanceRow(distanceKm: listing.distanceKm, fontSize: 10),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CardSurface extends StatelessWidget {
  const _CardSurface({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x11000000),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _Thumbnail extends StatelessWidget {
  const _Thumbnail({
    required this.category,
    required this.isNew,
    this.iconSize = 44,
  });

  final String category;
  final bool isNew;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.blue.shade50,
      child: Stack(
        children: [
          Center(
            child: Icon(
              _categoryIcon(category),
              size: iconSize,
              color: Colors.blue,
            ),
          ),
          if (isNew)
            const Positioned(top: 8, left: 8, child: _NewBadge()),
        ],
      ),
    );
  }

  IconData _categoryIcon(String category) {
    return switch (category) {
      'strollers' => Icons.child_care,
      'carSeats' => Icons.event_seat,
      'toys' => Icons.toys,
      'clothes' => Icons.checkroom,
      'furniture' => Icons.chair_outlined,
      'books' => Icons.menu_book,
      _ => Icons.shopping_bag_outlined,
    };
  }
}

class _NewBadge extends StatelessWidget {
  const _NewBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: Colors.green.shade600,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        context.l10n.sellNewBadge,
        style: const TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
      ),
    );
  }
}

class _PriceText extends StatelessWidget {
  const _PriceText({required this.pricePln, this.fontSize = 15});

  final int pricePln;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return Text(
      context.l10n.listingPriceLabel(pricePln.toString()),
      style: TextStyle(
        fontSize: fontSize,
        fontWeight: FontWeight.bold,
        color: Colors.blue,
      ),
    );
  }
}

class _DistanceRow extends StatelessWidget {
  const _DistanceRow({required this.distanceKm, this.fontSize = 12});

  final double distanceKm;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    final formatted = NumberFormat(
      '0.0',
      Localizations.localeOf(context).languageCode,
    ).format(distanceKm);

    return Row(
      children: [
        Icon(Icons.near_me_outlined, size: fontSize, color: Colors.grey),
        const SizedBox(width: 4),
        Text(
          context.l10n.sellDistanceLabel(formatted),
          style: TextStyle(fontSize: fontSize, color: Colors.grey),
        ),
      ],
    );
  }
}
