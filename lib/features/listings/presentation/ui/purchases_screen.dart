import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection.dart';
import '../../../../l10n/l10n.dart';
import '../../../../shared/error_messages.dart';
import '../../models/purchase_model.dart';
import '../cubit/purchases_cubit.dart';
import 'widgets/listing_photo_image.dart';

class PurchasesScreen extends StatelessWidget {
  const PurchasesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<PurchasesCubit>(
      create: (_) => getIt<PurchasesCubit>(),
      child: const _PurchasesView(),
    );
  }
}

class _PurchasesView extends StatelessWidget {
  const _PurchasesView();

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
          l10n.purchasesTitle,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
      ),
      body: BlocBuilder<PurchasesCubit, PurchasesState>(
        builder: (context, state) {
          return Column(
            children: [
              if (state.actionErrorKey != null)
                _PurchasesActionError(
                  errorKey: state.actionErrorKey!,
                  onClose: () =>
                      context.read<PurchasesCubit>().clearActionError(),
                ),
              Expanded(
                child: _PurchasesBody(
                  state: state,
                  onCancel: (purchase) => _cancel(context, purchase),
                  onReceived: (purchase) => _markReceived(context, purchase),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _cancel(BuildContext context, PurchaseModel purchase) async {
    final l10n = context.l10n;
    final cubit = context.read<PurchasesCubit>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.purchasesCancelConfirmTitle),
        content: Text(l10n.purchasesCancelConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.cancelButtonLabel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.purchasesCancel),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;

    await cubit.cancelPurchase(purchase.listingId);
    if (!context.mounted || cubit.state.actionErrorKey != null) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.purchasesCancelled)));
  }

  Future<void> _markReceived(
    BuildContext context,
    PurchaseModel purchase,
  ) async {
    final l10n = context.l10n;
    final cubit = context.read<PurchasesCubit>();

    await cubit.markReceived(purchase.listingId);
    if (!context.mounted || cubit.state.actionErrorKey != null) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.purchasesReceivedSuccess)));
  }
}

class _PurchasesBody extends StatelessWidget {
  const _PurchasesBody({
    required this.state,
    required this.onCancel,
    required this.onReceived,
  });

  final PurchasesState state;
  final ValueChanged<PurchaseModel> onCancel;
  final ValueChanged<PurchaseModel> onReceived;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    if (state.isLoading && state.purchases.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.errorKey != null && state.purchases.isEmpty) {
      return _PurchasesError(
        errorKey: state.errorKey!,
        onRetry: () => context.read<PurchasesCubit>().retry(),
      );
    }

    if (state.purchases.isEmpty) {
      return _EmptyPurchases(
        title: l10n.purchasesEmpty,
        hint: l10n.purchasesEmptyHint,
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: state.purchases.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final purchase = state.purchases[index];
        return _PurchaseCard(
          key: ValueKey('purchases-card-${purchase.listingId}'),
          purchase: purchase,
          isMutating: state.isMutating,
          onCancel: () => onCancel(purchase),
          onReceived: () => onReceived(purchase),
        );
      },
    );
  }
}

class _PurchaseCard extends StatelessWidget {
  const _PurchaseCard({
    super.key,
    required this.purchase,
    required this.isMutating,
    required this.onCancel,
    required this.onReceived,
  });

  final PurchaseModel purchase;
  final bool isMutating;
  final VoidCallback onCancel;
  final VoidCallback onReceived;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isReceived = purchase.receivedAt != null;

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
              _PurchasePhoto(url: purchase.photoUrl),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      purchase.title.isEmpty ? l10n.purchasesTitle : purchase.title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      purchase.pricePln > 0
                          ? l10n.listingPriceLabel(
                              purchase.pricePln.toString(),
                            )
                          : l10n.freeLabel,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                    if (purchase.district.isNotEmpty) ...[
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
                              purchase.district,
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
              if (isReceived) const _ReceivedBadge(),
            ],
          ),
          if (!isReceived) ...[
            const SizedBox(height: 12),
            Wrap(
              alignment: WrapAlignment.end,
              spacing: 8,
              runSpacing: 8,
              children: [
                OutlinedButton(
                  key: ValueKey('purchases-cancel-${purchase.listingId}'),
                  onPressed: isMutating ? null : onCancel,
                  child: Text(l10n.purchasesCancel),
                ),
                FilledButton.tonal(
                  key: ValueKey('purchases-received-${purchase.listingId}'),
                  onPressed: isMutating ? null : onReceived,
                  child: Text(l10n.purchasesMarkReceived),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _PurchasePhoto extends StatelessWidget {
  const _PurchasePhoto({required this.url});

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
                  Icons.shopping_bag_outlined,
                  color: Colors.blue,
                ),
              )
            : ListingPhotoImage(url: url, width: 64, height: 64),
      ),
    );
  }
}

class _ReceivedBadge extends StatelessWidget {
  const _ReceivedBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.green.shade50,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        context.l10n.purchasesReceived,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: Colors.green,
        ),
      ),
    );
  }
}

class _PurchasesActionError extends StatelessWidget {
  const _PurchasesActionError({
    required this.errorKey,
    required this.onClose,
  });

  final String errorKey;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.error;

    return Container(
      key: const ValueKey('purchases-action-error'),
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

class _EmptyPurchases extends StatelessWidget {
  const _EmptyPurchases({required this.title, required this.hint});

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
              Icons.shopping_bag_outlined,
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

class _PurchasesError extends StatelessWidget {
  const _PurchasesError({required this.errorKey, required this.onRetry});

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
              key: const ValueKey('purchases-retry'),
              onPressed: onRetry,
              child: Text(context.l10n.retryButtonLabel),
            ),
          ],
        ),
      ),
    );
  }
}
