import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/di/injection.dart';
import '../../../../l10n/l10n.dart';
import '../../../../shared/error_messages.dart';
import '../../models/listing_model.dart';
import '../cubit/my_listings_cubit.dart';
import 'listing_form_screen.dart';

enum _ListingAction { edit, end, refresh, share, stats, delete }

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
              Tab(
                key: const ValueKey('my-listings-tab-active'),
                text: l10n.myListingsTabActive,
              ),
              Tab(
                key: const ValueKey('my-listings-tab-finished'),
                text: l10n.myListingsTabFinished,
              ),
              Tab(
                key: const ValueKey('my-listings-tab-reserved'),
                text: l10n.myListingsTabReserved,
              ),
            ],
          ),
        ),
        body: BlocBuilder<MyListingsCubit, MyListingsState>(
          builder: (context, state) {
            return Column(
              children: [
                if (state.actionErrorKey != null)
                  _ActionErrorBanner(
                    errorKey: state.actionErrorKey!,
                    onClose: () =>
                        context.read<MyListingsCubit>().clearActionError(),
                  ),
                Expanded(
                  child: _MyListingsBody(
                    state: state,
                    onAction: (listing, action) =>
                        _handleAction(context, listing, action),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Future<void> _handleAction(
    BuildContext context,
    ListingModel listing,
    _ListingAction action,
  ) async {
    final l10n = context.l10n;
    final cubit = context.read<MyListingsCubit>();

    switch (action) {
      case _ListingAction.edit:
        Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => ListingFormScreen(initial: listing),
          ),
        );
      case _ListingAction.end:
        final confirmed = await _confirmEnd(context);
        if (!confirmed || !context.mounted) return;

        await cubit.endListing(listing.id);
        if (!context.mounted || cubit.state.actionErrorKey != null) return;
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.myListingsEnded)));
      case _ListingAction.refresh:
        if (!listing.canBeRefreshed) {
          await _showRefreshHint(context);
          return;
        }

        await cubit.refreshListing(listing.id);
        if (!context.mounted || cubit.state.actionErrorKey != null) return;
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.myListingsRefreshed)));
      case _ListingAction.share:
        await _shareListing(context, listing);
      case _ListingAction.stats:
        await _showStats(context, listing);
      case _ListingAction.delete:
        final confirmed = await _confirmDelete(context);
        if (!confirmed || !context.mounted) return;

        await cubit.deleteListing(listing.id, photoUrls: listing.photoUrls);
        if (!context.mounted || cubit.state.actionErrorKey != null) return;
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.myListingsDeleted)));
    }
  }

  Future<bool> _confirmDelete(BuildContext context) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        final l10n = dialogContext.l10n;
        return AlertDialog(
          title: Text(l10n.myListingsDeleteConfirmTitle),
          content: Text(l10n.myListingsDeleteConfirmBody),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(l10n.cancelButtonLabel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(l10n.myListingsDelete),
            ),
          ],
        );
      },
    );

    return result ?? false;
  }

  Future<bool> _confirmEnd(BuildContext context) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        final l10n = dialogContext.l10n;
        return AlertDialog(
          title: Text(l10n.myListingsEndConfirmTitle),
          content: Text(l10n.myListingsEndConfirmBody),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(l10n.cancelButtonLabel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(l10n.myListingsEnd),
            ),
          ],
        );
      },
    );

    return result ?? false;
  }

  Future<void> _showRefreshHint(BuildContext context) {
    final l10n = context.l10n;

    return showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.myListingsRefresh),
        content: Text(l10n.myListingsRefreshHint),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(l10n.closeButtonLabel),
          ),
        ],
      ),
    );
  }

  Future<void> _shareListing(BuildContext context, ListingModel listing) async {
    final l10n = context.l10n;
    final text = l10n.myListingsShareText(
      listing.title,
      listing.pricePln.toString(),
      listing.district,
    );

    try {
      await SharePlus.instance.share(ShareParams(text: text));
    } catch (error, stackTrace) {
      debugPrint('❌ [MyListingsScreen] share error: $error\n$stackTrace');
      if (!context.mounted) return;
      await showDialog<void>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          content: SelectableText(l10n.myListingsShareError),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(l10n.closeButtonLabel),
            ),
          ],
        ),
      );
    }
  }

  Future<void> _showStats(BuildContext context, ListingModel listing) {
    final l10n = context.l10n;
    final isReserved = listing.status == ListingStatus.reserved;

    return showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.myListingsStatsTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _StatRow(
              icon: Icons.visibility_outlined,
              label: l10n.myListingsStatsViews,
              value: '${listing.views}',
            ),
            _StatRow(
              icon: Icons.favorite_border,
              label: l10n.myListingsStatsWatched,
              value: '${listing.watchedCount}',
            ),
            _StatRow(
              icon: Icons.event_available_outlined,
              label: l10n.myListingsStatsReserved,
              value: isReserved
                  ? l10n.myListingsStatsReservedYes
                  : l10n.myListingsStatsReservedNo,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(l10n.closeButtonLabel),
          ),
        ],
      ),
    );
  }
}

class _MyListingsBody extends StatelessWidget {
  const _MyListingsBody({required this.state, required this.onAction});

  final MyListingsState state;
  final void Function(ListingModel listing, _ListingAction action) onAction;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    if (state.isLoading && state.listings.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.errorKey != null && state.listings.isEmpty) {
      return _ListingsError(
        errorKey: state.errorKey!,
        onRetry: () => context.read<MyListingsCubit>().retry(),
      );
    }

    final tabView = TabBarView(
      children: [
        _ListingList(
          listings: _byStatus(state.listings, ListingStatus.active),
          emptyText: l10n.myListingsEmptyActive,
          onAction: onAction,
        ),
        _ListingList(
          listings: _byStatus(state.listings, ListingStatus.finished),
          emptyText: l10n.myListingsEmptyFinished,
          onAction: onAction,
        ),
        _ListingList(
          listings: _byStatus(state.listings, ListingStatus.reserved),
          emptyText: l10n.myListingsEmptyReserved,
          onAction: onAction,
        ),
      ],
    );

    // A failed reload must not hide the listings already loaded, so the error
    // is shown as a banner above the tabs instead of replacing the content.
    return Column(
      children: [
        if (state.errorKey != null)
          _MyListingsErrorBanner(
            errorKey: state.errorKey!,
            onRetry: () => context.read<MyListingsCubit>().retry(),
          ),
        Expanded(child: tabView),
      ],
    );
  }

  List<ListingModel> _byStatus(
    List<ListingModel> listings,
    ListingStatus status,
  ) {
    return listings
        .where((listing) => listing.status == status)
        .toList(growable: false);
  }
}

class _ActionErrorBanner extends StatelessWidget {
  const _ActionErrorBanner({required this.errorKey, required this.onClose});

  final String errorKey;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.error;

    return Container(
      key: const ValueKey('my-listings-action-error'),
      width: double.infinity,
      color: color.withValues(alpha: 0.08),
      padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
      child: Row(
        children: [
          Icon(Icons.error_outline, color: color, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: SelectableText(
              messageForErrorKey(context.l10n, errorKey),
              style: TextStyle(fontSize: 13, color: color),
            ),
          ),
          IconButton(
            onPressed: onClose,
            icon: const Icon(Icons.close, size: 18),
            color: color,
          ),
        ],
      ),
    );
  }
}

/// Reload failure shown above already loaded listings.
class _MyListingsErrorBanner extends StatelessWidget {
  const _MyListingsErrorBanner({required this.errorKey, required this.onRetry});

  final String errorKey;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.error;

    return Container(
      key: const ValueKey('my-listings-error'),
      width: double.infinity,
      color: color.withValues(alpha: 0.08),
      padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
      child: Row(
        children: [
          Icon(Icons.error_outline, color: color, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: SelectableText(
              messageForErrorKey(context.l10n, errorKey),
              style: TextStyle(fontSize: 13, color: color),
            ),
          ),
          TextButton(
            key: const ValueKey('my-listings-retry'),
            onPressed: onRetry,
            child: Text(context.l10n.retryButtonLabel),
          ),
        ],
      ),
    );
  }
}

class _ListingList extends StatelessWidget {
  const _ListingList({
    required this.listings,
    required this.emptyText,
    required this.onAction,
  });

  final List<ListingModel> listings;
  final String emptyText;
  final void Function(ListingModel listing, _ListingAction action) onAction;

  @override
  Widget build(BuildContext context) {
    if (listings.isEmpty) {
      return _EmptyListings(text: emptyText);
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: listings.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) => _ListingCard(
        key: ValueKey('my-listings-card-${listings[index].id}'),
        listing: listings[index],
        onAction: (action) => onAction(listings[index], action),
      ),
    );
  }
}

class _ListingCard extends StatelessWidget {
  const _ListingCard({
    super.key,
    required this.listing,
    required this.onAction,
  });

  final ListingModel listing;
  final ValueChanged<_ListingAction> onAction;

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
              _ListingMenu(listing: listing, onAction: onAction),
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

class _ListingMenu extends StatelessWidget {
  const _ListingMenu({required this.listing, required this.onAction});

  final ListingModel listing;
  final ValueChanged<_ListingAction> onAction;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isFinished = listing.status == ListingStatus.finished;

    return PopupMenuButton<_ListingAction>(
      key: ValueKey('my-listings-action-${listing.id}'),
      tooltip: l10n.myListingsActionsTooltip,
      icon: const Icon(Icons.more_vert, size: 20, color: Colors.black54),
      onSelected: onAction,
      itemBuilder: (context) => [
        _menuItem(
          l10n.myListingsEdit,
          Icons.edit_outlined,
          _ListingAction.edit,
        ),
        if (!isFinished)
          _menuItem(l10n.myListingsEnd, Icons.block, _ListingAction.end),
        _menuItem(
          l10n.myListingsRefresh,
          Icons.refresh,
          _ListingAction.refresh,
        ),
        _menuItem(
          l10n.myListingsShare,
          Icons.share_outlined,
          _ListingAction.share,
        ),
        _menuItem(l10n.myListingsStats, Icons.bar_chart, _ListingAction.stats),
        _menuItem(
          l10n.myListingsDelete,
          Icons.delete_outline,
          _ListingAction.delete,
        ),
      ],
    );
  }

  PopupMenuItem<_ListingAction> _menuItem(
    String label,
    IconData icon,
    _ListingAction action,
  ) {
    return PopupMenuItem<_ListingAction>(
      value: action,
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.black54),
          const SizedBox(width: 12),
          Text(label),
        ],
      ),
    );
  }
}

class _StatRow extends StatelessWidget {
  const _StatRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, size: 18, color: Colors.grey.shade600),
          const SizedBox(width: 8),
          Expanded(child: Text(label)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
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
            const Icon(
              Icons.inventory_2_outlined,
              size: 48,
              color: Colors.grey,
            ),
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
      key: const ValueKey('my-listings-error'),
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
              key: const ValueKey('my-listings-retry'),
              onPressed: onRetry,
              child: Text(l10n.retryButtonLabel),
            ),
          ],
        ),
      ),
    );
  }
}
