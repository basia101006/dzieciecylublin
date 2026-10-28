import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection.dart';
import '../../../../l10n/l10n.dart';
import '../../../../shared/error_messages.dart';
import '../../models/listing_model.dart';
import '../cubit/my_listings_cubit.dart';

class MyListingsScreen extends StatelessWidget {
  const MyListingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<MyListingsCubit>(
      create: (_) => getIt<MyListingsCubit>(),
      child: const _MyListingsView(),
    );
  }
}

class _MyListingsView extends StatelessWidget {
  const _MyListingsView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: const Color(0xFFF7F8FA),
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          foregroundColor: Colors.black87,
          title: Text(
            l10n.myListingsTitle,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          bottom: TabBar(
            labelColor: Colors.blue,
            unselectedLabelColor: Colors.black54,
            indicatorColor: Colors.blue,
            tabs: [
              Tab(text: l10n.myListingsTabActive),
              Tab(text: l10n.myListingsTabFinished),
              Tab(text: l10n.myListingsTabReserved),
            ],
          ),
        ),
        body: BlocBuilder<MyListingsCubit, MyListingsState>(
          builder: (context, state) {
            if (state.isLoading && state.listings.isEmpty) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state.errorKey != null && state.listings.isEmpty) {
              return _ListingsError(
                errorKey: state.errorKey!,
                onRetry: () => context.read<MyListingsCubit>().retry(),
              );
            }

            return TabBarView(
              children: [
                _ListingList(
                  listings: _byStatus(state.listings, ListingStatus.active),
                  emptyText: l10n.myListingsEmptyActive,
                ),
                _ListingList(
                  listings: _byStatus(state.listings, ListingStatus.finished),
                  emptyText: l10n.myListingsEmptyFinished,
                ),
                _ListingList(
                  listings: _byStatus(state.listings, ListingStatus.reserved),
                  emptyText: l10n.myListingsEmptyReserved,
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  List<ListingModel> _byStatus(
    List<ListingModel> listings,
    ListingStatus status,
  ) {
    return listings.where((listing) => listing.status == status).toList(
      growable: false,
    );
  }
}

class _ListingList extends StatelessWidget {
  const _ListingList({required this.listings, required this.emptyText});

  final List<ListingModel> listings;
  final String emptyText;

  @override
  Widget build(BuildContext context) {
    if (listings.isEmpty) {
      return _EmptyListings(text: emptyText);
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: listings.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) => _ListingCard(listing: listings[index]),
    );
  }
}

class _ListingCard extends StatelessWidget {
  const _ListingCard({required this.listing});

  final ListingModel listing;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final visual = _visualFor(listing.status);

    return Container(
      padding: const EdgeInsets.all(16),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(visual.icon, color: Colors.blue, size: 28),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      listing.title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.listingPriceLabel(listing.pricePln.toString()),
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                  ],
                ),
              ),
              _StatusBadge(
                label: _statusLabel(l10n, listing.status),
                color: visual.color,
              ),
            ],
          ),
          if (listing.reservedForName?.isNotEmpty ?? false) ...[
            const SizedBox(height: 12),
            Text(
              l10n.myListingsReservedFor(listing.reservedForName!),
              style: const TextStyle(fontSize: 13, color: Colors.black87),
            ),
          ],
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.place_outlined, size: 14, color: Colors.grey),
              const SizedBox(width: 4),
              Text(
                listing.district,
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ],
          ),
        ],
      ),
    );
  }

  ({Color color, IconData icon}) _visualFor(ListingStatus status) {
    return switch (status) {
      ListingStatus.active => (
        color: Colors.green.shade600,
        icon: Icons.sell_outlined,
      ),
      ListingStatus.finished => (
        color: Colors.grey.shade600,
        icon: Icons.inventory_2_outlined,
      ),
      ListingStatus.reserved => (
        color: Colors.orange.shade700,
        icon: Icons.event_available_outlined,
      ),
    };
  }

  String _statusLabel(AppLocalizations l10n, ListingStatus status) {
    return switch (status) {
      ListingStatus.active => l10n.listingStatusActive,
      ListingStatus.finished => l10n.listingStatusFinished,
      ListingStatus.reserved => l10n.listingStatusReserved,
    };
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}

class _EmptyListings extends StatelessWidget {
  const _EmptyListings({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.inventory_2_outlined, size: 48, color: Colors.grey),
            const SizedBox(height: 12),
            Text(
              text,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14, color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }
}

class _ListingsError extends StatelessWidget {
  const _ListingsError({required this.errorKey, required this.onRetry});

  final String errorKey;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SelectableText(
              messageForErrorKey(l10n, errorKey),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: onRetry,
              child: Text(l10n.retryButtonLabel),
            ),
          ],
        ),
      ),
    );
  }
}
