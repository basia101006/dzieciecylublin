import 'package:flutter/material.dart';

import '../../../../l10n/l10n.dart';
import '../../models/listing_model.dart';
import 'listing_filter_labels.dart';
import 'widgets/listing_photo_image.dart';

/// Side-by-side comparison of two or three listings. Fields are rows so the
/// columns stay aligned even when descriptions have different lengths.
class ListingCompareScreen extends StatelessWidget {
  const ListingCompareScreen({super.key, required this.listings});

  final List<ListingModel> listings;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black87,
        title: Text(
          l10n.compareScreenTitle,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.all(16),
          child: DataTable(
            columnSpacing: 16,
            horizontalMargin: 0,
            columns: [
              const DataColumn(label: SizedBox(width: 110)),
              for (final listing in listings)
                DataColumn(
                  label: SizedBox(
                    width: 170,
                    child: _ListingHeader(listing: listing),
                  ),
                ),
            ],
            rows: [
              _textRow(
                l10n.compareFieldTitle,
                (listing) => listing.title,
              ),
              _textRow(
                l10n.compareFieldPrice,
                (listing) => listing.pricePln > 0
                    ? l10n.listingPriceLabel(listing.pricePln.toString())
                    : l10n.freeLabel,
              ),
              _textRow(
                l10n.listingFormConditionLabel,
                (listing) => listingConditionLabel(l10n, listing.condition),
              ),
              _textRow(
                l10n.listingFormCategoryLabel,
                (listing) => listingCategoryLabel(l10n, listing.category),
              ),
              _textRow(
                l10n.listingFormBrandLabel,
                (listing) => listingBrandLabel(l10n, listing.brand),
              ),
              _textRow(l10n.listingFormDistrictLabel, (listing) {
                return listing.district;
              }),
              _textRow(l10n.listingFormDefectsLabel, (listing) {
                return listing.defects;
              }),
              _textRow(
                l10n.listingFormSwapLabel,
                (listing) => listing.swapFor,
              ),
              _textRow(
                l10n.listingFormDescriptionLabel,
                (listing) => listing.description,
              ),
            ],
          ),
        ),
      ),
    );
  }

  DataRow _textRow(
    String label,
    String Function(ListingModel listing) valueFor,
  ) {
    return DataRow(
      cells: [
        DataCell(
          SizedBox(
            width: 110,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.black54,
              ),
            ),
          ),
        ),
        for (final listing in listings)
          DataCell(
            SizedBox(
              width: 170,
              child: SelectableText(
                valueFor(listing).trim().isEmpty ? '—' : valueFor(listing),
                style: const TextStyle(fontSize: 13, height: 1.35),
              ),
            ),
          ),
      ],
    );
  }
}

class _ListingHeader extends StatelessWidget {
  const _ListingHeader({required this.listing});

  final ListingModel listing;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: ListingPhotoImage(
            url: listing.photoUrls.isEmpty ? '' : listing.photoUrls.first,
            width: 170,
            height: 120,
          ),
        ),
        const SizedBox(height: 8),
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
      ],
    );
  }
}
