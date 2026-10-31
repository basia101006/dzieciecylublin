import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../l10n/l10n.dart';
import '../../../../../shared/error_messages.dart';
import '../../../models/listing_filters.dart';
import '../../../models/saved_search_model.dart';
import '../../cubit/saved_searches_cubit.dart';
import '../listing_filter_labels.dart';

class SavedSearchesSheet extends StatelessWidget {
  const SavedSearchesSheet({
    super.key,
    required this.currentQuery,
    required this.currentFilters,
  });

  final String currentQuery;
  final ListingFilters currentFilters;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final canSave = currentQuery.trim().isNotEmpty || !currentFilters.isEmpty;

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              l10n.savedSearchesTitle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: canSave ? () => _save(context) : null,
              icon: const Icon(Icons.bookmark_add_outlined),
              label: Text(l10n.savedSearchesSaveCurrent),
            ),
            BlocBuilder<SavedSearchesCubit, SavedSearchesState>(
              buildWhen: (previous, current) =>
                  previous.actionErrorKey != current.actionErrorKey,
              builder: (context, state) {
                final errorKey = state.actionErrorKey;
                if (errorKey == null) return const SizedBox.shrink();
                return Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: SelectableText(
                    messageForErrorKey(l10n, errorKey),
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
            const Divider(height: 1),
            const SizedBox(height: 8),
            BlocBuilder<SavedSearchesCubit, SavedSearchesState>(
              builder: (context, state) {
                if (state.isLoading) {
                  return const Padding(
                    padding: EdgeInsets.all(24),
                    child: Center(child: CircularProgressIndicator()),
                  );
                }

                if (state.errorKey != null) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: Column(
                      children: [
                        SelectableText(
                          messageForErrorKey(l10n, state.errorKey!),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 12),
                        FilledButton(
                          onPressed: () =>
                              context.read<SavedSearchesCubit>().retry(),
                          child: Text(l10n.retryButtonLabel),
                        ),
                      ],
                    ),
                  );
                }

                if (state.searches.isEmpty) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 24),
                    child: Text(
                      l10n.savedSearchesEmpty,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  );
                }

                return Flexible(
                  child: ListView.separated(
                    shrinkWrap: true,
                    itemCount: state.searches.length,
                    separatorBuilder: (_, _) => const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final search = state.searches[index];
                      return _SavedSearchTile(
                        search: search,
                        isBusy: state.isMutating,
                        onRemove: () => _remove(context, search.id),
                      );
                    },
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _save(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    final l10n = context.l10n;
    final saved = await context.read<SavedSearchesCubit>().saveCurrent(
      query: currentQuery,
      filters: currentFilters,
    );
    if (!saved) return;
    messenger.showSnackBar(
      SnackBar(content: Text(l10n.savedSearchesSavedSnackbar)),
    );
  }

  Future<void> _remove(BuildContext context, String id) async {
    final messenger = ScaffoldMessenger.of(context);
    final l10n = context.l10n;
    final removed = await context.read<SavedSearchesCubit>().remove(id);
    if (!removed) return;
    messenger.showSnackBar(
      SnackBar(content: Text(l10n.savedSearchesRemovedSnackbar)),
    );
  }
}

class _SavedSearchTile extends StatelessWidget {
  const _SavedSearchTile({
    required this.search,
    required this.isBusy,
    required this.onRemove,
  });

  final SavedSearch search;
  final bool isBusy;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final activeFilters = search.filters.activeCount;

    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.bookmark_outline),
      title: Text(_label(l10n)),
      subtitle: activeFilters == 0
          ? null
          : Text(l10n.savedSearchesFiltersCount(activeFilters)),
      trailing: IconButton(
        icon: const Icon(Icons.delete_outline),
        tooltip: l10n.savedSearchesDeleteTooltip,
        onPressed: isBusy ? null : onRemove,
      ),
    );
  }

  String _label(AppLocalizations l10n) {
    if (search.query.isNotEmpty) return search.query;
    if (search.filters.categories.isNotEmpty) {
      return listingCategoryLabel(l10n, search.filters.categories.first);
    }
    if (search.filters.districts.isNotEmpty) {
      return search.filters.districts.first;
    }
    return l10n.savedSearchesAllListings;
  }
}
