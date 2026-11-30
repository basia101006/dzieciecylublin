import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection.dart';
import '../../../../l10n/l10n.dart';
import '../../../../shared/error_messages.dart';
import '../../models/offer_model.dart';
import '../cubit/offers_cubit.dart';
import 'widgets/listing_photo_image.dart';

class OffersScreen extends StatelessWidget {
  const OffersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<OffersCubit>(
      create: (_) => getIt<OffersCubit>(),
      child: const _OffersView(),
    );
  }
}

class _OffersView extends StatelessWidget {
  const _OffersView();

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
          l10n.offersTitle,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
      ),
      body: BlocBuilder<OffersCubit, OffersState>(
        builder: (context, state) {
          return Column(
            children: [
              if (state.actionErrorKey != null)
                _OffersActionError(
                  errorKey: state.actionErrorKey!,
                  onClose: () => context.read<OffersCubit>().clearActionError(),
                ),
              Expanded(
                child: _OffersBody(
                  state: state,
                  onAccept: (offer) => _respond(
                    context,
                    offer,
                    OfferStatus.accepted,
                  ),
                  onReject: (offer) => _reject(context, offer),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _reject(BuildContext context, OfferModel offer) async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.offersRejectConfirmTitle),
        content: Text(l10n.offersRejectConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.cancelButtonLabel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.offersReject),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;

    await _respond(context, offer, OfferStatus.rejected);
  }

  Future<void> _respond(
    BuildContext context,
    OfferModel offer,
    OfferStatus status,
  ) async {
    final l10n = context.l10n;
    final cubit = context.read<OffersCubit>();

    final succeeded = await cubit.respond(offer.id, status);
    if (!context.mounted || !succeeded) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          status == OfferStatus.accepted
              ? l10n.offersAcceptedSnackbar
              : l10n.offersRejectedSnackbar,
        ),
      ),
    );
  }
}

class _OffersBody extends StatelessWidget {
  const _OffersBody({
    required this.state,
    required this.onAccept,
    required this.onReject,
  });

  final OffersState state;
  final ValueChanged<OfferModel> onAccept;
  final ValueChanged<OfferModel> onReject;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    if (state.isLoading && state.offers.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.errorKey != null && state.offers.isEmpty) {
      return _OffersError(
        errorKey: state.errorKey!,
        onRetry: () => context.read<OffersCubit>().retry(),
      );
    }

    if (state.offers.isEmpty) {
      return _EmptyOffers(
        title: l10n.offersEmpty,
        hint: l10n.offersEmptyHint,
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: state.offers.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final offer = state.offers[index];
        return _OfferCard(
          key: ValueKey('offers-card-${offer.id}'),
          offer: offer,
          isMutating: state.isMutating,
          onAccept: () => onAccept(offer),
          onReject: () => onReject(offer),
        );
      },
    );
  }
}

class _OfferCard extends StatelessWidget {
  const _OfferCard({
    super.key,
    required this.offer,
    required this.isMutating,
    required this.onAccept,
    required this.onReject,
  });

  final OfferModel offer;
  final bool isMutating;
  final VoidCallback onAccept;
  final VoidCallback onReject;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isPending = offer.status == OfferStatus.pending;

    return Container(
      padding: const EdgeInsets.all(14),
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
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _OfferPhoto(url: offer.photoUrls.isEmpty ? '' : offer.photoUrls.first),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      offer.title.isEmpty ? l10n.offersTitle : offer.title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      offer.pricePln > 0
                          ? l10n.listingPriceLabel(offer.pricePln.toString())
                          : l10n.freeLabel,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                    if (offer.district.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(
                            Icons.place_outlined,
                            size: 14,
                            color: Colors.grey,
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              offer.district,
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.black54,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              _OfferStatusBadge(status: offer.status),
            ],
          ),
          if (offer.description.isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(
              offer.description,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 13, color: Colors.black54),
            ),
          ],
          if (isPending) ...[
            const SizedBox(height: 12),
            Wrap(
              alignment: WrapAlignment.end,
              spacing: 8,
              runSpacing: 8,
              children: [
                OutlinedButton(
                  key: ValueKey('offers-reject-${offer.id}'),
                  onPressed: isMutating ? null : onReject,
                  child: Text(l10n.offersReject),
                ),
                FilledButton(
                  key: ValueKey('offers-accept-${offer.id}'),
                  onPressed: isMutating ? null : onAccept,
                  child: Text(l10n.offersAccept),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _OfferPhoto extends StatelessWidget {
  const _OfferPhoto({required this.url});

  final String url;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: SizedBox(
        width: 64,
        height: 64,
        child: url.isEmpty
            ? Container(
                color: Colors.blue.shade50,
                child: const Icon(Icons.local_offer_outlined, color: Colors.blue),
              )
            : ListingPhotoImage(url: url, width: 64, height: 64),
      ),
    );
  }
}

class _OfferStatusBadge extends StatelessWidget {
  const _OfferStatusBadge({required this.status});

  final OfferStatus status;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final (label, color) = switch (status) {
      OfferStatus.pending => (l10n.offersStatusPending, Colors.orange),
      OfferStatus.accepted => (l10n.offersStatusAccepted, Colors.green),
      OfferStatus.rejected => (l10n.offersStatusRejected, Colors.red),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}

class _OffersActionError extends StatelessWidget {
  const _OffersActionError({
    required this.errorKey,
    required this.onClose,
  });

  final String errorKey;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.error;

    return Container(
      key: const ValueKey('offers-action-error'),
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

class _EmptyOffers extends StatelessWidget {
  const _EmptyOffers({required this.title, required this.hint});

  final String title;
  final String hint;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.local_offer_outlined,
              size: 56,
              color: Colors.blue.shade200,
            ),
            const SizedBox(height: 16),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              hint,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 13, color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }
}

class _OffersError extends StatelessWidget {
  const _OffersError({required this.errorKey, required this.onRetry});

  final String errorKey;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SelectableText(
              messageForErrorKey(context.l10n, errorKey),
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.red),
            ),
            const SizedBox(height: 12),
            TextButton(
              key: const ValueKey('offers-retry'),
              onPressed: onRetry,
              child: Text(context.l10n.retryButtonLabel),
            ),
          ],
        ),
      ),
    );
  }
}
