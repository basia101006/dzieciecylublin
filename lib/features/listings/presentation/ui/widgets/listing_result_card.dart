import 'dart:async';

import 'package:flutter/material.dart';

import '../../../../../l10n/l10n.dart';
import '../../../models/listing_model.dart';
import 'listing_photo_image.dart';

enum ListingResultLayout { gallery, list, mosaic }

class ListingCardActions {
  const ListingCardActions({
    required this.listingId,
    required this.isWatched,
    required this.isViewed,
    required this.reservationEndsAt,
    required this.canReserve,
    required this.hasPendingReservation,
    required this.isGuest,
    required this.onOpen,
    required this.onToggleWatched,
    required this.onReserve,
    required this.onCancelReservation,
    required this.isCompareMode,
    required this.isCompareSelected,
    required this.onToggleCompare,
    this.showPrice = true,
  });

  /// Identifies the listing behind the card so overlay actions can expose
  /// stable keys.
  final String listingId;
  final bool isWatched;
  final bool isViewed;
  final DateTime? reservationEndsAt;

  /// Reservation requests only make sense for active listings owned by someone
  /// else; own and wanted listings hide the badge entirely.
  final bool canReserve;
  final bool hasPendingReservation;

  /// Guests see the reserve badge but cannot press it.
  final bool isGuest;
  final VoidCallback onOpen;
  final VoidCallback onToggleWatched;
  final VoidCallback onReserve;
  final VoidCallback onCancelReservation;
  final bool isCompareMode;
  final bool isCompareSelected;
  final VoidCallback onToggleCompare;

  /// Give-away and wanted sections have no price at all.
  final bool showPrice;
}

class ListingResultCard extends StatelessWidget {
  const ListingResultCard({
    super.key,
    required this.listing,
    required this.layout,
    required this.actions,
  });

  final ListingModel listing;
  final ListingResultLayout layout;
  final ListingCardActions actions;

  @override
  Widget build(BuildContext context) {
    final card = switch (layout) {
      ListingResultLayout.gallery => _GalleryCard(
        listing: listing,
        actions: actions,
      ),
      ListingResultLayout.list => _ListCard(listing: listing, actions: actions),
      ListingResultLayout.mosaic => _MosaicCard(
        listing: listing,
        actions: actions,
      ),
    };

    if (!actions.isCompareMode) return card;

    return Stack(
      children: [
        card,
        Positioned(
          top: 6,
          left: 6,
          child: Material(
            color: Colors.white,
            shape: const CircleBorder(),
            elevation: 2,
            child: Checkbox(
              key: ValueKey('compare-checkbox-${listing.id}'),
              value: actions.isCompareSelected,
              visualDensity: VisualDensity.compact,
              onChanged: (_) => actions.onToggleCompare(),
            ),
          ),
        ),
      ],
    );
  }
}

class _GalleryCard extends StatelessWidget {
  const _GalleryCard({required this.listing, required this.actions});

  final ListingModel listing;
  final ListingCardActions actions;

  @override
  Widget build(BuildContext context) {
    return _CardSurface(
      onTap: actions.onOpen,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: _Thumbnail(
              category: listing.category,
              photoUrl: listing.photoUrls.isEmpty
                  ? null
                  : listing.photoUrls.first,
              isNew: listing.isNew,
              isViewed: actions.isViewed,
              actions: actions,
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
                if (actions.showPrice) ...[
                  _PriceText(pricePln: listing.pricePln),
                  const SizedBox(height: 4),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ListCard extends StatelessWidget {
  const _ListCard({required this.listing, required this.actions});

  final ListingModel listing;
  final ListingCardActions actions;

  @override
  Widget build(BuildContext context) {
    return _CardSurface(
      onTap: actions.onOpen,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            SizedBox(
              width: 76,
              height: 76,
              child: _Thumbnail(
                category: listing.category,
                photoUrl: listing.photoUrls.isEmpty
                    ? null
                    : listing.photoUrls.first,
                isNew: false,
                isViewed: actions.isViewed,
                actions: actions,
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
                  if (actions.showPrice) ...[
                    _PriceText(pricePln: listing.pricePln),
                    const SizedBox(height: 4),
                  ],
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
  const _MosaicCard({required this.listing, required this.actions});

  final ListingModel listing;
  final ListingCardActions actions;

  @override
  Widget build(BuildContext context) {
    return _CardSurface(
      onTap: actions.onOpen,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: _Thumbnail(
              category: listing.category,
              photoUrl: listing.photoUrls.isEmpty
                  ? null
                  : listing.photoUrls.first,
              isNew: false,
              isViewed: actions.isViewed,
              actions: actions,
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
                if (actions.showPrice) ...[
                  _PriceText(pricePln: listing.pricePln, fontSize: 13),
                  const SizedBox(height: 2),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CardSurface extends StatelessWidget {
  const _CardSurface({required this.child, required this.onTap});

  final Widget child;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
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
      ),
    );
  }
}

class _Thumbnail extends StatelessWidget {
  const _Thumbnail({
    required this.category,
    required this.photoUrl,
    required this.isNew,
    required this.isViewed,
    required this.actions,
    this.iconSize = 44,
  });

  final String category;
  final String? photoUrl;
  final bool isNew;
  final bool isViewed;
  final ListingCardActions actions;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    final photoUrl = this.photoUrl;
    return Container(
      color: Colors.blue.shade50,
      child: Stack(
        children: [
          Positioned.fill(
            child: Opacity(
              opacity: isViewed ? 0.4 : 1,
              child: photoUrl == null
                  ? Center(
                      child: Icon(
                        _categoryIcon(category),
                        size: iconSize,
                        color: Colors.blue,
                      ),
                    )
                  : ListingPhotoImage(url: photoUrl),
            ),
          ),
          Positioned(
            top: 6,
            left: 6,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (isViewed) ...[
                  _ViewedBadge(compact: iconSize < 44),
                  if (isNew) const SizedBox(height: 4),
                ],
                if (isNew) const _NewBadge(),
              ],
            ),
          ),
          Positioned(top: 6, right: 6, child: _ReserveBadge(actions: actions)),
          Positioned(
            bottom: 6,
            right: 6,
            child: _WatchButton(actions: actions),
          ),
        ],
      ),
    );
  }

  IconData _categoryIcon(String category) {
    return switch (category) {
      'babyAccessories' => Icons.child_friendly,
      'schoolSupplies' => Icons.school,
      'pregnancy' => Icons.pregnant_woman,
      'carSeats' => Icons.event_seat,
      'furniture' => Icons.chair_outlined,
      'decorations' => Icons.auto_awesome,
      'boysClothes' || 'girlsClothes' || 'clothes' => Icons.checkroom,
      'strollers' => Icons.child_care,
      'toys' => Icons.toys,
      'bikes' => Icons.directions_bike,
      'baby-registry' => Icons.card_giftcard,
      'books' => Icons.menu_book,
      _ => Icons.shopping_bag_outlined,
    };
  }
}

class _ReserveBadge extends StatefulWidget {
  const _ReserveBadge({required this.actions});

  final ListingCardActions actions;

  @override
  State<_ReserveBadge> createState() => _ReserveBadgeState();
}

class _ReserveBadgeState extends State<_ReserveBadge> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _syncTimer();
  }

  @override
  void didUpdateWidget(covariant _ReserveBadge oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.actions.reservationEndsAt !=
            widget.actions.reservationEndsAt ||
        oldWidget.actions.hasPendingReservation !=
            widget.actions.hasPendingReservation) {
      _syncTimer();
    }
  }

  void _syncTimer() {
    _timer?.cancel();
    _timer = null;

    final endsAt = widget.actions.reservationEndsAt;
    if (endsAt == null || !endsAt.isAfter(DateTime.now())) return;

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      final current = widget.actions.reservationEndsAt;
      if (current == null || !current.isAfter(DateTime.now())) {
        timer.cancel();
        _timer = null;
      }
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final remaining = widget.actions.reservationEndsAt?.difference(
      DateTime.now(),
    );
    final isAccepted = remaining != null && remaining > Duration.zero;

    if (widget.actions.hasPendingReservation && !isAccepted) {
      return _RoundOverlayButton(
        tooltip: l10n.sellReservePendingTooltip,
        onTap: widget.actions.onCancelReservation,
        child: const Icon(
          Icons.hourglass_top,
          size: 16,
          color: Colors.orange,
        ),
      );
    }

    if (!isAccepted) {
      if (!widget.actions.canReserve) return const SizedBox.shrink();
      if (widget.actions.isGuest) {
        return _RoundOverlayButton(
          tooltip: l10n.sellReserveTooltip,
          onTap: null,
          child: Text(
            'R',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: Colors.grey.shade400,
            ),
          ),
        );
      }
      return _RoundOverlayButton(
        tooltip: l10n.sellReserveTooltip,
        onTap: widget.actions.onReserve,
        child: const Text(
          'R',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w800,
            color: Colors.blue,
          ),
        ),
      );
    }

    return Tooltip(
      message: l10n.sellCancelReservationTooltip,
      child: Material(
        color: Colors.black.withValues(alpha: 0.65),
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: widget.actions.onCancelReservation,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Text(
              _formatRemaining(remaining),
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _formatRemaining(Duration remaining) {
    final hours = remaining.inHours;
    final minutes = remaining.inMinutes
        .remainder(60)
        .toString()
        .padLeft(2, '0');
    final seconds = remaining.inSeconds
        .remainder(60)
        .toString()
        .padLeft(2, '0');
    return '$hours:$minutes:$seconds';
  }
}

class _WatchButton extends StatelessWidget {
  const _WatchButton({required this.actions});

  final ListingCardActions actions;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return _RoundOverlayButton(
      key: ValueKey('feed-watch-${actions.listingId}'),
      tooltip: actions.isWatched
          ? l10n.sellUnwatchTooltip
          : l10n.sellWatchTooltip,
      onTap: actions.onToggleWatched,
      child: Icon(
        actions.isWatched ? Icons.favorite : Icons.favorite_border,
        size: 16,
        color: actions.isWatched ? Colors.red : Colors.grey.shade700,
      ),
    );
  }
}

class _RoundOverlayButton extends StatelessWidget {
  const _RoundOverlayButton({
    super.key,
    required this.tooltip,
    required this.onTap,
    required this.child,
  });

  final String tooltip;
  final VoidCallback? onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: Colors.white.withValues(alpha: 0.92),
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: SizedBox(width: 28, height: 28, child: Center(child: child)),
        ),
      ),
    );
  }
}

class _ViewedBadge extends StatelessWidget {
  const _ViewedBadge({this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Tooltip(
      message: l10n.listingViewedBadge,
      child: Container(
        padding: compact
            ? const EdgeInsets.all(4)
            : const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.55),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.visibility_outlined,
              size: 12,
              color: Colors.white,
            ),
            if (!compact) ...[
              const SizedBox(width: 4),
              Text(
                l10n.listingViewedBadge,
                style: const TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ],
          ],
        ),
      ),
    );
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
