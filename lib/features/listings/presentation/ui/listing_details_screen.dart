import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection.dart';
import '../../../../l10n/l10n.dart';
import '../../../../shared/error_messages.dart';
import '../cubit/listing_by_id_cubit.dart';
import 'widgets/listing_details_sheet.dart';

/// Full-screen listing preview used for deep links (e.g. notifications) where
/// only the listing id is known.
class ListingDetailsScreen extends StatelessWidget {
  const ListingDetailsScreen({super.key, required this.listingId});

  final String listingId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ListingByIdCubit>(
      create: (_) => getIt<ListingByIdCubit>(param1: listingId),
      child: const _ListingDetailsScreenBody(),
    );
  }
}

class _ListingDetailsScreenBody extends StatelessWidget {
  const _ListingDetailsScreenBody();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocBuilder<ListingByIdCubit, ListingByIdState>(
      builder: (context, state) {
        final listing = state.listing;
        if (listing != null) {
          return Scaffold(
            backgroundColor: Colors.white,
            body: SafeArea(
              child: ListingDetailsSheet(listing: listing, isFullScreen: true),
            ),
          );
        }

        return Scaffold(
          appBar: AppBar(title: Text(l10n.listingDetailsTitle)),
          body: SafeArea(
            child: state.isLoading
                ? const Center(child: CircularProgressIndicator())
                : _ListingLoadError(
                    message: messageForErrorKey(l10n, state.errorKey),
                    onRetry: () => context.read<ListingByIdCubit>().retry(),
                  ),
          ),
        );
      },
    );
  }
}

class _ListingLoadError extends StatelessWidget {
  const _ListingLoadError({required this.message, required this.onRetry});

  final String message;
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
            SelectableText(message, textAlign: TextAlign.center),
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
