import 'package:flutter/material.dart';

import 'theme.dart';
import 'fake_data.dart';
import 'listing_card.dart';

class BottomSheetList extends StatefulWidget {
  const BottomSheetList({
    super.key,
    required this.district,
    required this.listings,
    required this.onListingTap,
    required this.onClose,
    required this.onRefresh,
  });

  final District district;
  final List<Listing> listings;
  final void Function(Listing listing) onListingTap;
  final VoidCallback onClose;
  final Future<void> Function() onRefresh;

  @override
  State<BottomSheetList> createState() => _BottomSheetListState();
}

class _BottomSheetListState extends State<BottomSheetList> {
  final _scrollController = ScrollController();
  bool _isRefreshing = false;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _handleRefresh() async {
    if (_isRefreshing) return;
    setState(() => _isRefreshing = true);
    await widget.onRefresh();
    setState(() => _isRefreshing = false);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return DraggableScrollableSheet(
      initialChildSize: 0.5,
      minChildSize: 0.3,
      maxChildSize: 0.9,
      expand: false,
      shouldCloseOnMinExtent: true,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: cs.surface,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            boxShadow: [
              BoxShadow(
                color: cs.shadow.withValues(alpha: 0.15),
                blurRadius: 24,
                offset: const Offset(0, -4),
              ),
            ],
          ),
          child: Column(
            children: [
              _buildHandle(theme, cs),
              _buildHeader(theme, cs),
              Expanded(
                child: _buildList(theme, cs, scrollController),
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.district.name,
                  style: theme.textTheme.headlineMedium,
                ),
                const SizedBox(height: 4),
                Text(
                  '${widget.listings.length} ogłoszeń',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: cs.onSurfaceVariant,
                  ),
                ),
              ],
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

  Widget _buildList(ThemeData theme, ColorScheme cs, ScrollController scrollController) {
    if (widget.listings.isEmpty) {
      return _buildEmptyState(theme, cs);
    }

    return RefreshIndicator(
      onRefresh: _handleRefresh,
      color: cs.primary,
      backgroundColor: cs.surface,
      displacement: 40,
      child: ListView.builder(
        controller: scrollController,
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
        itemCount: widget.listings.length,
        itemBuilder: (context, index) {
          final listing = widget.listings[index];
          return Padding(
            padding: EdgeInsets.only(bottom: index == widget.listings.length - 1 ? 0 : 12),
            child: ListingCard(
              listing: listing,
              onTap: () => widget.onListingTap(listing),
            ),
          );
        },
      ),
    );
  }

  Widget _buildEmptyState(ThemeData theme, ColorScheme cs) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.inventory_2_outlined,
              size: 64,
              color: cs.onSurfaceVariant.withValues(alpha: 0.5),
            ),
            const SizedBox(height: 16),
            Text(
              'Tu nic nie ma',
              style: theme.textTheme.headlineMedium?.copyWith(
                color: cs.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Bądź pierwszą, kto doda ogłoszenie w ${widget.district.name}!',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: cs.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: () {
                widget.onClose();
                // TODO: Trigger FAB action via callback
              },
              icon: const Icon(Icons.add),
              label: const Text('Dodaj ogłoszenie'),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}