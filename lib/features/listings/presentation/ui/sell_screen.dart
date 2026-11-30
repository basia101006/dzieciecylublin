import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../app/session/presentation/cubit/session_cubit.dart';
import '../../../../core/di/injection.dart';
import '../../../../l10n/l10n.dart';
import '../../../../shared/error_messages.dart';
import '../../models/listing_filters.dart';
import '../../models/listing_mode.dart';
import '../../models/listing_model.dart';
import '../../models/listing_sort_option.dart';
import '../../models/listing_view_mode.dart';
import '../cubit/listing_search_cubit.dart';
import '../cubit/saved_searches_cubit.dart';
import 'listing_compare_screen.dart';
import 'listing_filter_labels.dart';
import 'listing_form_screen.dart';
import 'photo_search.dart';
import 'widgets/listing_category_sheet.dart';
import 'widgets/listing_details_sheet.dart';
import 'widgets/listing_filters_sheet.dart';
import 'widgets/listing_result_card.dart';
import 'widgets/listing_sort_sheet.dart';
import 'widgets/reservations_sheet.dart';
import 'widgets/saved_searches_sheet.dart';
import 'widgets/watched_sheet.dart';

/// Sales platform: search, filters, sorting and three result layouts.
class SellScreen extends StatelessWidget {
  const SellScreen({
    super.key,
    required this.onOpenProfile,
    required this.onOpenChat,
    required this.onOpenMyListings,
    required this.onOpenNotifications,
    required this.unreadNotifications,
    this.mode = ListingMode.sell,
  });

  /// Profile opened from the bottom navigation. Passed from the `app` layer so
  /// the listings feature does not import the profiles feature directly.
  final VoidCallback onOpenProfile;

  final VoidCallback onOpenChat;
  final VoidCallback onOpenMyListings;
  final VoidCallback onOpenNotifications;
  final int unreadNotifications;

  /// The give-away section reuses the whole sales platform; only the feed
  /// filter and the form price rule differ.
  final ListingMode mode;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<SessionCubit>.value(value: getIt<SessionCubit>()),
        BlocProvider<ListingSearchCubit>(
          create: (_) => getIt<ListingSearchCubit>(param1: mode),
        ),
        BlocProvider<SavedSearchesCubit>(
          create: (_) => getIt<SavedSearchesCubit>(),
        ),
      ],
      child: _SellView(
        onOpenProfile: onOpenProfile,
        onOpenChat: onOpenChat,
        onOpenMyListings: onOpenMyListings,
        onOpenNotifications: onOpenNotifications,
        unreadNotifications: unreadNotifications,
        mode: mode,
      ),
    );
  }
}

class _SellView extends StatefulWidget {
  const _SellView({
    required this.onOpenProfile,
    required this.onOpenChat,
    required this.onOpenMyListings,
    required this.onOpenNotifications,
    required this.unreadNotifications,
    required this.mode,
  });

  final VoidCallback onOpenProfile;
  final VoidCallback onOpenChat;
  final VoidCallback onOpenMyListings;
  final VoidCallback onOpenNotifications;
  final int unreadNotifications;
  final ListingMode mode;

  @override
  State<_SellView> createState() => _SellViewState();
}

class _SellViewState extends State<_SellView> {
  final _searchController = TextEditingController();
  bool _isPickingPhoto = false;
  bool _photoError = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _openPhotoSearch() async {
    final source = await showPhotoSourceSheet(context);
    if (!mounted || source == null) return;

    setState(() {
      _isPickingPhoto = true;
      _photoError = false;
    });

    try {
      final file = await ImagePicker().pickImage(
        source: source,
        maxWidth: 1600,
        imageQuality: 85,
      );
      if (file == null) return;

      final bytes = await file.readAsBytes();
      final colorKey = await photoDominantColorKey(bytes);
      if (!mounted) return;
      if (colorKey == null) {
        setState(() => _photoError = true);
        return;
      }

      context.read<ListingSearchCubit>().searchByPhoto(bytes, colorKey);
    } on Exception catch (error, stackTrace) {
      debugPrint('❌ [SellScreen] photo search failed: $error\n$stackTrace');
      if (mounted) setState(() => _photoError = true);
    } finally {
      if (mounted) setState(() => _isPickingPhoto = false);
    }
  }

  void _openAddListing() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ListingFormScreen(mode: widget.mode),
      ),
    );
  }

  Future<void> _openFilters(ListingFilters initial) async {
    final result = await showModalBottomSheet<ListingFilters>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(sheetContext).bottom,
        ),
        child: FractionallySizedBox(
          heightFactor: 0.9,
          child: ListingFiltersSheet(initial: initial),
        ),
      ),
    );

    if (!mounted || result == null) return;
    context.read<ListingSearchCubit>().setFilters(result);
  }

  Future<void> _openCategories() async {
    final cubit = context.read<ListingSearchCubit>();
    final result = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => FractionallySizedBox(
        heightFactor: 0.7,
        child: ListingCategorySheet(selected: cubit.state.filters.categories),
      ),
    );

    if (!mounted || result == null) return;
    cubit.setFilters(
      cubit.state.filters.copyWith(
        categories: result.isEmpty ? const <String>{} : {result},
      ),
    );
  }

  Future<void> _openSort(ListingSortOption selected) async {    final result = await showModalBottomSheet<ListingSortOption>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => ListingSortSheet(selected: selected),
    );

    if (!mounted || result == null) return;
    context.read<ListingSearchCubit>().setSort(result);
  }

  Future<void> _saveCurrentSearch() async {
    final searchState = context.read<ListingSearchCubit>().state;
    final saved = await context.read<SavedSearchesCubit>().saveCurrent(
      query: searchState.query,
      filters: searchState.filters,
    );
    if (!mounted || !saved) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(context.l10n.savedSearchesSavedSnackbar)),
    );
  }

  Future<void> _openSavedSearches() async {
    final state = context.read<ListingSearchCubit>().state;
    final cubit = context.read<SavedSearchesCubit>();

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => BlocProvider<SavedSearchesCubit>.value(
        value: cubit,
        child: FractionallySizedBox(
          heightFactor: 0.75,
          child: SavedSearchesSheet(
            currentQuery: state.query,
            currentFilters: state.filters,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final state = context.watch<ListingSearchCubit>().state;
    final savedState = context.watch<SavedSearchesCubit>().state;
    final canSaveSearch =
        state.query.trim().isNotEmpty || state.filters.activeCount > 0;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black87,
        title: Text(switch (widget.mode) {
          ListingMode.sell => l10n.sellScreenTitle,
          ListingMode.give => l10n.giveScreenTitle,
          ListingMode.buy => l10n.buyScreenTitle,
        }, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
        actions: [
          IconButton(
            icon: const Icon(Icons.bookmark_border),
            tooltip: l10n.savedSearchesTitle,
            onPressed: _openSavedSearches,
          ),
          IconButton(
            tooltip: l10n.notificationsTitle,
            onPressed: widget.onOpenNotifications,
            icon: Badge(
              isLabelVisible: widget.unreadNotifications > 0,
              label: Text('${widget.unreadNotifications}'),
              child: const Icon(Icons.notifications_none),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.inventory_2_outlined),
            tooltip: l10n.myListingsTitle,
            onPressed: widget.onOpenMyListings,
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: _SearchRow(
              controller: _searchController,
              activeFilterCount: state.filters.activeCount,
              isPickingPhoto: _isPickingPhoto,
              canSaveSearch: canSaveSearch,
              isSavingSearch: savedState.isMutating,
              onChanged: (query) =>
                  context.read<ListingSearchCubit>().setQuery(query),
              onOpenFilters: () => _openFilters(state.filters),
              onSearchByPhoto: _openPhotoSearch,
              onSaveSearch: _saveCurrentSearch,
            ),
          ),
          BlocBuilder<SavedSearchesCubit, SavedSearchesState>(
            buildWhen: (previous, current) =>
                previous.actionErrorKey != current.actionErrorKey,
            builder: (context, savedState) {
              final errorKey = savedState.actionErrorKey;
              if (errorKey == null) return const SizedBox.shrink();
              return Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
                child: SelectableText(
                  messageForErrorKey(l10n, errorKey),
                  style: TextStyle(
                    fontSize: 12,
                    color: Theme.of(context).colorScheme.error,
                  ),
                ),
              );
            },
          ),
          if (_photoError)
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
              child: SelectableText(
                l10n.sellPhotoSearchError,
                style: const TextStyle(fontSize: 12, color: Colors.red),
              ),
            ),
          if (state.photoBytes != null)
            _PhotoSearchChip(
              bytes: state.photoBytes!,
              onClear: () =>
                  context.read<ListingSearchCubit>().clearPhotoSearch(),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: _ResultsToolbar(
              sort: state.sort,
              viewMode: state.viewMode,
              isCompareMode: state.isCompareMode,
              onToggleCompareMode: () =>
                  context.read<ListingSearchCubit>().toggleCompareMode(),
              onOpenSort: () => _openSort(state.sort),
              onViewModeChanged: (mode) =>
                  context.read<ListingSearchCubit>().setViewMode(mode),
            ),
          ),
          if (state.filters.activeCount > 0)
            _ActiveFiltersBar(
              count: state.filters.activeCount,
              onClear: () => context.read<ListingSearchCubit>().clearFilters(),
            ),
          Expanded(
            child: _ResultsArea(
              state: state,
              showPrice: widget.mode == ListingMode.sell,
              onRetry: () => context.read<ListingSearchCubit>().retry(),
              onClearFilters: () =>
                  context.read<ListingSearchCubit>().clearFilters(),
              onAddListing: _openAddListing,
            ),
          ),
        ],
      ),
      bottomNavigationBar: _BottomNav(
        onOpenWatched: () => showWatchedSheet(
          context,
          showPrice: widget.mode == ListingMode.sell,
        ),
        onOpenReservations: () => showReservationsSheet(
          context,
          showPrice: widget.mode == ListingMode.sell,
        ),
        onOpenCategories: _openCategories,
        onAddListing: _openAddListing,
        onOpenProfile: widget.onOpenProfile,
        onOpenChat: widget.onOpenChat,
      ),
    );
  }
}

class _SearchRow extends StatelessWidget {
  const _SearchRow({
    required this.controller,
    required this.activeFilterCount,
    required this.isPickingPhoto,
    required this.canSaveSearch,
    required this.isSavingSearch,
    required this.onChanged,
    required this.onOpenFilters,
    required this.onSearchByPhoto,
    required this.onSaveSearch,
  });

  final TextEditingController controller;
  final int activeFilterCount;
  final bool isPickingPhoto;
  final bool canSaveSearch;
  final bool isSavingSearch;
  final ValueChanged<String> onChanged;
  final VoidCallback onOpenFilters;
  final VoidCallback onSearchByPhoto;
  final VoidCallback onSaveSearch;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Row(
      children: [
        Expanded(
          child: TextField(
            key: const ValueKey('feed-search'),
            controller: controller,
            onChanged: onChanged,
            keyboardType: TextInputType.text,
            textInputAction: TextInputAction.search,
            textCapitalization: TextCapitalization.sentences,
            autocorrect: false,
            enableSuggestions: true,
            decoration: InputDecoration(
              hintText: l10n.sellSearchHint,
              prefixIcon: const Icon(Icons.search),
              suffixIcon: controller.text.isEmpty
                  ? IconButton(
                      icon: isPickingPhoto
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.camera_alt_outlined),
                      tooltip: l10n.sellSearchByPhotoTooltip,
                      onPressed: isPickingPhoto ? null : onSearchByPhoto,
                    )
                  : IconButton(
                      icon: const Icon(Icons.close),
                      tooltip: l10n.sellClearSearchTooltip,
                      onPressed: () {
                        controller.clear();
                        onChanged('');
                      },
                    ),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(28),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        IconButton(
          key: const ValueKey('feed-save-search'),
          icon: isSavingSearch
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.bookmark_add_outlined),
          tooltip: l10n.savedSearchesSaveCurrent,
          onPressed: canSaveSearch && !isSavingSearch ? onSaveSearch : null,
        ),
        _FilterButton(activeCount: activeFilterCount, onPressed: onOpenFilters),
      ],
    );
  }
}

class _PhotoSearchChip extends StatelessWidget {
  const _PhotoSearchChip({required this.bytes, required this.onClear});

  final Uint8List bytes;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: Align(
        alignment: Alignment.centerLeft,
        child: InputChip(
          avatar: ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: Image.memory(
              bytes,
              width: 24,
              height: 24,
              fit: BoxFit.cover,
            ),
          ),
          label: Text(l10n.sellPhotoSearchActive),
          onDeleted: onClear,
          deleteIcon: const Icon(Icons.close, size: 18),
          deleteButtonTooltipMessage: l10n.sellClearSearchTooltip,
        ),
      ),
    );
  }
}

class _FilterButton extends StatelessWidget {
  const _FilterButton({required this.activeCount, required this.onPressed});

  final int activeCount;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Material(
          color: Colors.white,
          shape: const CircleBorder(),
          child: IconButton(
            key: const ValueKey('feed-filter'),
            icon: const Icon(Icons.tune),
            tooltip: context.l10n.sellFilterTooltip,
            onPressed: onPressed,
          ),
        ),
        if (activeCount > 0)
          Positioned(
            right: -2,
            top: -2,
            child: Container(
              width: 20,
              height: 20,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                color: Colors.blue,
                shape: BoxShape.circle,
              ),
              child: Text(
                '$activeCount',
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _ResultsToolbar extends StatelessWidget {
  const _ResultsToolbar({
    required this.sort,
    required this.viewMode,
    required this.isCompareMode,
    required this.onToggleCompareMode,
    required this.onOpenSort,
    required this.onViewModeChanged,
  });

  final ListingSortOption sort;
  final ListingViewMode viewMode;
  final bool isCompareMode;
  final VoidCallback onToggleCompareMode;
  final VoidCallback onOpenSort;
  final ValueChanged<ListingViewMode> onViewModeChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Row(
      children: [
        Expanded(
          child: Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              key: const ValueKey('feed-sort'),
              onPressed: onOpenSort,
              icon: const Icon(Icons.sort, size: 20),
              label: Text(listingSortLabel(l10n, sort)),
            ),
          ),
        ),
        SegmentedButton<ListingViewMode>(
          key: const ValueKey('feed-view-toggle'),
          showSelectedIcon: false,
          segments: [
            ButtonSegment(
              value: ListingViewMode.gallery,
              icon: const Icon(Icons.grid_view, size: 18),
              tooltip: l10n.sellViewGalleryTooltip,
            ),
            ButtonSegment(
              value: ListingViewMode.list,
              icon: const Icon(Icons.view_list, size: 18),
              tooltip: l10n.sellViewListTooltip,
            ),
            ButtonSegment(
              value: ListingViewMode.mosaic,
              icon: const Icon(Icons.dashboard_outlined, size: 18),
              tooltip: l10n.sellViewMosaicTooltip,
            ),
          ],
          selected: {viewMode},
          onSelectionChanged: (selection) => onViewModeChanged(selection.first),
          style: const ButtonStyle(visualDensity: VisualDensity.compact),
        ),
        IconButton(
          key: const ValueKey('feed-compare-mode'),
          tooltip: l10n.compareToolbarTooltip,
          icon: Icon(
            isCompareMode
                ? Icons.compare_arrows
                : Icons.compare_arrows_outlined,
            color: isCompareMode ? Colors.blue : null,
          ),
          onPressed: onToggleCompareMode,
        ),
      ],
    );
  }
}

class _ActiveFiltersBar extends StatelessWidget {
  const _ActiveFiltersBar({required this.count, required this.onClear});

  final int count;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 8, 0),
      child: Row(
        children: [
          Expanded(
            child: Text(
              l10n.filtersActiveCount(count),
              style: const TextStyle(fontSize: 13, color: Colors.black54),
            ),
          ),
          TextButton(onPressed: onClear, child: Text(l10n.filtersResetButton)),
        ],
      ),
    );
  }
}

class _CompareBar extends StatelessWidget {
  const _CompareBar({
    required this.count,
    required this.onOpen,
    required this.onClear,
  });

  final int count;
  final VoidCallback? onOpen;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      padding: const EdgeInsets.fromLTRB(12, 4, 4, 4),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              l10n.compareBarCount(count),
              style: const TextStyle(fontSize: 13, color: Colors.black87),
            ),
          ),
          TextButton(onPressed: onClear, child: Text(l10n.compareClear)),
          FilledButton(
            key: const ValueKey('feed-compare-open'),
            onPressed: onOpen,
            child: Text(l10n.compareOpenButton),
          ),
        ],
      ),
    );
  }
}

class _ResultsArea extends StatelessWidget {
  const _ResultsArea({
    required this.state,
    required this.showPrice,
    required this.onRetry,
    required this.onClearFilters,
    required this.onAddListing,
  });

  final ListingSearchState state;
  final bool showPrice;
  final VoidCallback onRetry;
  final VoidCallback onClearFilters;
  final VoidCallback onAddListing;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    if (state.isLoading && state.results.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.errorKey != null && state.results.isEmpty) {
      return _SearchError(errorKey: state.errorKey!, onRetry: onRetry);
    }

    if (state.results.isEmpty) {
      return _EmptyResults(
        onClearFilters: state.filters.isEmpty ? null : onClearFilters,
        onAddListing: onAddListing,
      );
    }

    final cubit = context.read<ListingSearchCubit>();
    final isGuest = context.watch<SessionCubit>().state.isAnonymousUser;

    ListingCardActions actionsFor(ListingModel listing) {
      final reservationEndsAt = state.reservations[listing.id];
      final hasPendingReservation = state.pendingReservationIds.contains(
        listing.id,
      );
      final isOwn = listing.sellerId.isNotEmpty &&
          listing.sellerId == cubit.currentUserId;

      return ListingCardActions(
        listingId: listing.id,
        isWatched: state.watchedIds.contains(listing.id),
        isViewed: state.viewedIds.contains(listing.id),
        reservationEndsAt: reservationEndsAt,
        canReserve: listing.status == ListingStatus.active &&
            !listing.isWanted &&
            !isOwn &&
            reservationEndsAt == null &&
            !hasPendingReservation,
        hasPendingReservation: hasPendingReservation,
        isGuest: isGuest,
        onOpen: () {
          unawaited(cubit.markViewed(listing.id));
          showListingDetailsSheet(
            context,
            listing,
            showPrice: showPrice,
            reservationEndsAt: reservationEndsAt,
            hasPendingReservation: hasPendingReservation,
            isWatched: state.watchedIds.contains(listing.id),
            onToggleWatched: () => cubit.toggleWatched(listing.id),
            isCompared: state.compareIds.contains(listing.id),
            onToggleCompare: () => cubit.toggleCompare(listing.id),
          );
        },
        onToggleWatched: () => cubit.toggleWatched(listing.id),
        onReserve: () => cubit.reserveListing(listing.id),
        onCancelReservation: () => cubit.cancelReservation(listing.id),
        isCompareMode: state.isCompareMode,
        isCompareSelected: state.compareIds.contains(listing.id),
        onToggleCompare: () => cubit.toggleCompare(listing.id),
        showPrice: showPrice,
      );
    }

    return Column(
      children: [
        // Keep the previous results visible when a refresh fails, but surface
        // the error so the user can retry instead of seeing stale data only.
        if (state.errorKey != null)
          _ResultsErrorBanner(errorKey: state.errorKey!, onRetry: onRetry),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  state.query.trim().isEmpty && state.photoBytes == null
                      ? l10n.sellNearbyTitle
                      : l10n.sellResultsTitle,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.black87,
                  ),
                ),
              ),
              Text(
                l10n.sellResultsCount(state.results.length),
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ],
          ),
        ),
        if (state.compareIds.isNotEmpty)
          _CompareBar(
            count: state.compareIds.length,
            onOpen: state.compareIds.length < 2
                ? null
                : () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) =>
                          ListingCompareScreen(listings: cubit.compareListings),
                    ),
                  ),
            onClear: cubit.clearCompare,
          ),
        Expanded(
          child: _ResultsGrid(
            viewMode: state.viewMode,
            results: state.results,
            actionsFor: actionsFor,
          ),
        ),
      ],
    );
  }
}

class _ResultsGrid extends StatelessWidget {
  const _ResultsGrid({
    required this.viewMode,
    required this.results,
    required this.actionsFor,
  });

  final ListingViewMode viewMode;
  final List<ListingModel> results;
  final ListingCardActions Function(ListingModel) actionsFor;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth > 600;

        return switch (viewMode) {
          ListingViewMode.list => _ListResults(
            results: results,
            actionsFor: actionsFor,
          ),
          ListingViewMode.gallery => _GridResults(
            results: results,
            actionsFor: actionsFor,
            layout: ListingResultLayout.gallery,
            crossAxisCount: isWide ? 3 : 2,
            childAspectRatio: 0.72,
          ),
          ListingViewMode.mosaic => _GridResults(
            results: results,
            actionsFor: actionsFor,
            layout: ListingResultLayout.mosaic,
            crossAxisCount: isWide ? 5 : 3,
            childAspectRatio: 0.62,
          ),
        };
      },
    );
  }
}

class _ListResults extends StatelessWidget {
  const _ListResults({required this.results, required this.actionsFor});

  final List<ListingModel> results;
  final ListingCardActions Function(ListingModel) actionsFor;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      itemCount: results.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) => ListingResultCard(
        key: ValueKey('feed-card-${results[index].id}'),
        listing: results[index],
        layout: ListingResultLayout.list,
        actions: actionsFor(results[index]),
      ),
    );
  }
}

class _GridResults extends StatelessWidget {
  const _GridResults({
    required this.results,
    required this.actionsFor,
    required this.layout,
    required this.crossAxisCount,
    required this.childAspectRatio,
  });

  final List<ListingModel> results;
  final ListingCardActions Function(ListingModel) actionsFor;
  final ListingResultLayout layout;
  final int crossAxisCount;
  final double childAspectRatio;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: childAspectRatio,
      ),
      itemCount: results.length,
      itemBuilder: (context, index) => ListingResultCard(
        key: ValueKey('feed-card-${results[index].id}'),
        listing: results[index],
        layout: layout,
        actions: actionsFor(results[index]),
      ),
    );
  }
}

class _EmptyResults extends StatelessWidget {
  const _EmptyResults({this.onClearFilters, required this.onAddListing});

  final VoidCallback? onClearFilters;
  final VoidCallback onAddListing;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Center(
      key: const ValueKey('feed-empty'),
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.search_off, size: 48, color: Colors.grey),
            const SizedBox(height: 12),
            Text(
              l10n.sellNoResultsTitle,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.sellNoResultsBody,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 13, color: Colors.black54),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              key: const ValueKey('feed-empty-add'),
              onPressed: onAddListing,
              icon: const Icon(Icons.add_circle_outline, size: 18),
              label: Text(l10n.sellNavAddListing),
            ),
            if (onClearFilters != null) ...[
              const SizedBox(height: 8),
              OutlinedButton(
                onPressed: onClearFilters,
                child: Text(l10n.sellClearFiltersButton),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Compact error banner shown above results that are still on screen, so a
/// failed refresh does not wipe out usable data.
class _ResultsErrorBanner extends StatelessWidget {
  const _ResultsErrorBanner({required this.errorKey, required this.onRetry});

  final String errorKey;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.error;

    return Container(
      key: const ValueKey('feed-error'),
      width: double.infinity,
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      padding: const EdgeInsets.fromLTRB(12, 8, 8, 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
      ),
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
            key: const ValueKey('feed-retry'),
            onPressed: onRetry,
            child: Text(context.l10n.retryButtonLabel),
          ),
        ],
      ),
    );
  }
}

class _SearchError extends StatelessWidget {
  const _SearchError({required this.errorKey, required this.onRetry});

  final String errorKey;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Center(
      key: const ValueKey('feed-error'),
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
              key: const ValueKey('feed-retry'),
              onPressed: onRetry,
              child: Text(l10n.retryButtonLabel),
            ),
          ],
        ),
      ),
    );
  }
}

class _BottomNav extends StatelessWidget {
  const _BottomNav({
    required this.onOpenWatched,
    required this.onOpenReservations,
    required this.onOpenCategories,
    required this.onAddListing,
    required this.onOpenProfile,
    required this.onOpenChat,
  });

  final VoidCallback onOpenWatched;
  final VoidCallback onOpenReservations;
  final VoidCallback onOpenCategories;
  final VoidCallback onAddListing;
  final VoidCallback onOpenProfile;
  final VoidCallback onOpenChat;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      selectedItemColor: Colors.blue,
      unselectedItemColor: Colors.grey,
      selectedFontSize: 11,
      unselectedFontSize: 10,
      currentIndex: 0,
      onTap: (index) {
        switch (index) {
          case 0:
            onOpenWatched();
          case 1:
            onOpenReservations();
          case 2:
            onOpenCategories();
          case 3:
            onAddListing();
          case 4:
            onOpenChat();
          case 5:
            onOpenProfile();
        }
      },
      items: [
        BottomNavigationBarItem(
          icon: const Icon(Icons.favorite_border),
          label: l10n.sellNavWatched,
        ),
        BottomNavigationBarItem(
          icon: const Icon(Icons.event_available_outlined),
          label: l10n.sellNavReservations,
        ),
        BottomNavigationBarItem(
          icon: const Icon(Icons.category_outlined),
          label: l10n.sellNavCategories,
        ),
        BottomNavigationBarItem(
          icon: const Icon(Icons.add_circle_outline),
          label: l10n.sellNavAddListing,
        ),
        BottomNavigationBarItem(
          icon: const Icon(Icons.chat_bubble_outline),
          label: l10n.sellNavChat,
        ),
        BottomNavigationBarItem(
          icon: const Icon(Icons.person_outline),
          label: l10n.sellNavProfile,
        ),
      ],
    );
  }
}
