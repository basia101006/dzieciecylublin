import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../../core/di/injection.dart';
import '../../../../l10n/l10n.dart';
import '../../../../shared/error_messages.dart';
import '../../models/listing_reservation.dart';
import '../cubit/reservation_requests_cubit.dart';
import 'widgets/listing_photo_image.dart';

class ReservationRequestsScreen extends StatelessWidget {
  const ReservationRequestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ReservationRequestsCubit>(
      create: (_) => getIt<ReservationRequestsCubit>(),
      child: const _ReservationRequestsView(),
    );
  }
}

class _ReservationRequestsView extends StatelessWidget {
  const _ReservationRequestsView();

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
          l10n.reservationRequestsTitle,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
      ),
      body: SafeArea(
        child: BlocBuilder<ReservationRequestsCubit, ReservationRequestsState>(
          builder: (context, state) {
            return Column(
              children: [
                if (state.actionErrorKey != null)
                  _ActionError(
                    errorKey: state.actionErrorKey!,
                    onClose: () =>
                        context.read<ReservationRequestsCubit>().clearActionError(),
                  ),
                Expanded(
                  child: _Body(
                    state: state,
                    onAccept: (request) => _respond(
                      context,
                      request,
                      ReservationStatus.accepted,
                    ),
                    onReject: (request) => _reject(context, request),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Future<void> _reject(
    BuildContext context,
    ListingReservation request,
  ) async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.reservationRequestsRejectConfirmTitle),
        content: Text(l10n.reservationRequestsRejectConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.cancelButtonLabel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.reservationRequestsReject),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;

    await _respond(context, request, ReservationStatus.rejected);
  }

  Future<void> _respond(
    BuildContext context,
    ListingReservation request,
    ReservationStatus status,
  ) async {
    final l10n = context.l10n;
    final cubit = context.read<ReservationRequestsCubit>();

    final succeeded = await cubit.respond(request.id, status);
    if (!context.mounted || !succeeded) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          status == ReservationStatus.accepted
              ? l10n.reservationRequestsAcceptedSnackbar
              : l10n.reservationRequestsRejectedSnackbar,
        ),
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({
    required this.state,
    required this.onAccept,
    required this.onReject,
  });

  final ReservationRequestsState state;
  final ValueChanged<ListingReservation> onAccept;
  final ValueChanged<ListingReservation> onReject;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    if (state.isLoading && state.requests.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.errorKey != null && state.requests.isEmpty) {
      return _Error(
        errorKey: state.errorKey!,
        onRetry: () => context.read<ReservationRequestsCubit>().retry(),
      );
    }

    if (state.requests.isEmpty) {
      return _Empty(
        title: l10n.reservationRequestsEmpty,
        hint: l10n.reservationRequestsEmptyHint,
      );
    }

    final requests = [...state.requests]
      ..sort((a, b) {
        if (a.isPending == b.isPending) return 0;
        return a.isPending ? -1 : 1;
      });

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: requests.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final request = requests[index];
        return _RequestCard(
          key: ValueKey('reservation-requests-card-${request.id}'),
          request: request,
          isMutating: state.isMutating,
          onAccept: () => onAccept(request),
          onReject: () => onReject(request),
        );
      },
    );
  }
}

class _RequestCard extends StatelessWidget {
  const _RequestCard({
    super.key,
    required this.request,
    required this.isMutating,
    required this.onAccept,
    required this.onReject,
  });

  final ListingReservation request;
  final bool isMutating;
  final VoidCallback onAccept;
  final VoidCallback onReject;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isPending = request.isPending;
    final endsAt = request.reservedUntil;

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
              _Photo(url: request.photoUrl),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      request.listingTitle.isEmpty
                          ? l10n.reservationRequestsTitle
                          : request.listingTitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      request.pricePln > 0
                          ? l10n.listingPriceLabel(
                              request.pricePln.toString(),
                            )
                          : l10n.freeLabel,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                    if (request.district.isNotEmpty) ...[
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
                              request.district,
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.black54,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                    const SizedBox(height: 6),
                    Text(
                      l10n.reservationRequestedBy(
                        request.reserverName.isEmpty
                            ? l10n.notificationsReservationUnknownName
                            : request.reserverName,
                      ),
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
              _StatusBadge(isPending: isPending),
            ],
          ),
          if (isPending) ...[
            const SizedBox(height: 12),
            Wrap(
              alignment: WrapAlignment.end,
              spacing: 8,
              runSpacing: 8,
              children: [
                OutlinedButton(
                  onPressed: isMutating ? null : onReject,
                  child: Text(l10n.reservationRequestsReject),
                ),
                FilledButton(
                  onPressed: isMutating ? null : onAccept,
                  child: Text(l10n.reservationRequestsAccept),
                ),
              ],
            ),
          ] else if (endsAt != null) ...[
            const SizedBox(height: 10),
            Text(
              l10n.reservationAcceptedUntil(DateFormat.Hm().format(endsAt)),
              style: const TextStyle(fontSize: 12, color: Colors.black54),
            ),
          ],
        ],
      ),
    );
  }
}

class _Photo extends StatelessWidget {
  const _Photo({required this.url});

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
                child: const Icon(
                  Icons.event_available_outlined,
                  color: Colors.blue,
                ),
              )
            : ListingPhotoImage(url: url, width: 64, height: 64),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.isPending});

  final bool isPending;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final color = isPending ? Colors.orange : Colors.green;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        isPending
            ? l10n.reservationRequestPending
            : l10n.reservationRequestAccepted,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}

class _ActionError extends StatelessWidget {
  const _ActionError({required this.errorKey, required this.onClose});

  final String errorKey;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.error;

    return Container(
      key: const ValueKey('reservation-requests-action-error'),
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

class _Empty extends StatelessWidget {
  const _Empty({required this.title, required this.hint});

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
              Icons.event_available_outlined,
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

class _Error extends StatelessWidget {
  const _Error({required this.errorKey, required this.onRetry});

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
              key: const ValueKey('reservation-requests-retry'),
              onPressed: onRetry,
              child: Text(context.l10n.retryButtonLabel),
            ),
          ],
        ),
      ),
    );
  }
}
