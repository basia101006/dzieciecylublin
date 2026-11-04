import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../l10n/l10n.dart';
import '../../../models/listing_model.dart';
import '../../cubit/listing_search_cubit.dart';

/// Shows the listings the user added to watched. The sheet keeps its own copy
/// of the items so removing one updates the list without closing the sheet.
Future<void> showWatchedSheet(BuildContext context, {bool showPrice = true}) {
  final cubit = context.read<ListingSearchCubit>();

  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (_) => _WatchedSheet(
      items: cubit.watchedListings,
      onUnwatch: cubit.toggleWatched,
      showPrice: showPrice,
    ),
  );
}

class _WatchedSheet extends StatefulWidget {
  const _WatchedSheet({
    required this.items,
    required this.onUnwatch,
    required this.showPrice,
  });

  final List<ListingModel> items;
  final ValueChanged<String> onUnwatch;
  final bool showPrice;

  @override
  State<_WatchedSheet> createState() => _WatchedSheetState();
}

class _WatchedSheetState extends State<_WatchedSheet> {
  late final List<ListingModel> _items = [...widget.items];

  void _unwatch(String id) {
    widget.onUnwatch(id);
    setState(() => _items.removeWhere((listing) => listing.id == id));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return FractionallySizedBox(
      heightFactor: 0.6,
      child: Column(
        children: [
          const SizedBox(height: 12),
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 12, 8),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.watchedTitle,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Colors.black87,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: _items.isEmpty
                ? _EmptyWatched()
                : ListView.separated(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    itemCount: _items.length,
                    separatorBuilder: (_, _) => const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final listing = _items[index];
                      return _WatchedTile(
                        listing: listing,
                        onUnwatch: () => _unwatch(listing.id),
                        showPrice: widget.showPrice,
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _EmptyWatched extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Text(
          context.l10n.watchedEmpty,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 14, color: Colors.black54),
        ),
      ),
    );
  }
}

class _WatchedTile extends StatelessWidget {
  const _WatchedTile({
    required this.listing,
    required this.onUnwatch,
    required this.showPrice,
  });

  final ListingModel listing;
  final VoidCallback onUnwatch;
  final bool showPrice;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Colors.blue.shade50,
        child: const Icon(Icons.inventory_2_outlined, color: Colors.blue),
      ),
      title: Text(
        listing.title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
      subtitle: Text(
        showPrice
            ? '${l10n.listingPriceLabel(listing.pricePln.toString())} • '
                  '${listing.district}'
            : listing.district,
      ),
      trailing: IconButton(
        icon: const Icon(Icons.favorite, color: Colors.red),
        tooltip: l10n.sellUnwatchTooltip,
        onPressed: onUnwatch,
      ),
    );
  }
}
