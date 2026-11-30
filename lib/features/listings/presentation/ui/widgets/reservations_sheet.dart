import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../l10n/l10n.dart';
import '../../../models/listing_model.dart';
import '../../cubit/listing_search_cubit.dart';

typedef _ReservedItem = ({
  ListingModel listing,
  DateTime? endsAt,
  bool isPending,
});

/// Shows the active reservations for the current search feed. The sheet keeps
/// its own copy of the items so cancelled or expired rows disappear without
/// touching the search results underneath.
Future<void> showReservationsSheet(
  BuildContext context, {
  bool showPrice = true,
}) {
  final cubit = context.read<ListingSearchCubit>();
  final items = [
    ...cubit.pendingListings.map(
      (listing) => (
        listing: listing,
        endsAt: null,
        isPending: true,
      ),
    ),
    ...cubit.reservedListings.map(
      (listing) => (
        listing: listing,
        endsAt: cubit.state.reservations[listing.id],
        isPending: false,
      ),
    ),
  ];

  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (_) => _ReservationsSheet(
      items: items,
      onCancel: cubit.cancelReservation,
      showPrice: showPrice,
    ),
  );
}

class _ReservationsSheet extends StatefulWidget {
  const _ReservationsSheet({
    required this.items,
    required this.onCancel,
    required this.showPrice,
  });

  final List<_ReservedItem> items;
  final ValueChanged<String> onCancel;
  final bool showPrice;

  @override
  State<_ReservationsSheet> createState() => _ReservationsSheetState();
}

class _ReservationsSheetState extends State<_ReservationsSheet> {
  late final List<_ReservedItem> _items = [...widget.items];

  void _remove(String id) {
    setState(() => _items.removeWhere((item) => item.listing.id == id));
  }

  void _cancel(String id) {
    widget.onCancel(id);
    _remove(id);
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
                    l10n.reservationsTitle,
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
                ? _EmptyReservations()
                : ListView.separated(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    itemCount: _items.length,
                    separatorBuilder: (_, _) => const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final item = _items[index];
                      return _ReservationTile(
                        item: item,
                        onCancel: () => _cancel(item.listing.id),
                        onExpired: () => _remove(item.listing.id),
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

class _EmptyReservations extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Text(
          context.l10n.reservationsEmpty,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 14, color: Colors.black54),
        ),
      ),
    );
  }
}

class _ReservationTile extends StatelessWidget {
  const _ReservationTile({
    required this.item,
    required this.onCancel,
    required this.onExpired,
    required this.showPrice,
  });

  final _ReservedItem item;
  final VoidCallback onCancel;
  final VoidCallback onExpired;
  final bool showPrice;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final listing = item.listing;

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
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (item.isPending)
            Text(
              l10n.reservationRequestPending,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Colors.orange,
              ),
            )
          else if (item.endsAt != null)
            _CountdownText(endsAt: item.endsAt!, onExpired: onExpired),
          IconButton(
            icon: const Icon(Icons.close, size: 20),
            tooltip: l10n.sellCancelReservationTooltip,
            onPressed: onCancel,
          ),
        ],
      ),
    );
  }
}

class _CountdownText extends StatefulWidget {
  const _CountdownText({required this.endsAt, required this.onExpired});

  final DateTime endsAt;
  final VoidCallback onExpired;

  @override
  State<_CountdownText> createState() => _CountdownTextState();
}

class _CountdownTextState extends State<_CountdownText> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!widget.endsAt.isAfter(DateTime.now())) {
        timer.cancel();
        widget.onExpired();
        return;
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
    final remaining = widget.endsAt.difference(DateTime.now());

    return Text(
      _formatRemaining(remaining),
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w700,
        color: Colors.blue,
      ),
    );
  }

  String _formatRemaining(Duration remaining) {
    final hours = remaining.inHours;
    final minutes = remaining.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = remaining.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$hours:$minutes:$seconds';
  }
}
