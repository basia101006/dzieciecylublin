import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../../app/moderation/models/report_target_type.dart';
import '../../../../../app/moderation/presentation/ui/report_dialog.dart';
import '../../../../../app/session/presentation/cubit/session_cubit.dart';
import '../../../../../app/session/presentation/ui/account_registration_action.dart';
import '../../../../../core/di/injection.dart';
import '../../../../../l10n/l10n.dart';
import '../../../../../shared/error_messages.dart';
import '../../../../chat/presentation/cubit/listing_contact_cubit.dart';
import '../../../../chat/presentation/ui/chat_screen.dart';
import '../../../../profiles/presentation/cubit/profile_cubit.dart';
import '../../../models/listing_model.dart';
import '../../cubit/my_listings_cubit.dart';
import '../../cubit/purchases_cubit.dart';
import '../listing_filter_labels.dart';
import '../listing_form_screen.dart';
import 'listing_photo_image.dart';

/// Read-only listing preview opened from the feed. Opening it also marks the
/// listing as viewed for the current user.
Future<void> showListingDetailsSheet(
  BuildContext context,
  ListingModel listing, {
  bool showPrice = true,
  DateTime? reservationEndsAt,
  bool hasPendingReservation = false,
  bool? isWatched,
  VoidCallback? onToggleWatched,
  bool? isCompared,
  VoidCallback? onToggleCompare,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (_) => ListingDetailsSheet(
      listing: listing,
      showPrice: showPrice,
      reservationEndsAt: reservationEndsAt,
      hasPendingReservation: hasPendingReservation,
      isWatched: isWatched,
      onToggleWatched: onToggleWatched,
      isCompared: isCompared,
      onToggleCompare: onToggleCompare,
    ),
  );
}

class ListingDetailsSheet extends StatelessWidget {
  const ListingDetailsSheet({
    super.key,
    required this.listing,
    this.showPrice = true,
    this.isFullScreen = false,
    this.reservationEndsAt,
    this.hasPendingReservation = false,
    this.isWatched,
    this.onToggleWatched,
    this.isCompared,
    this.onToggleCompare,
  });

  final ListingModel listing;

  /// Give-away and wanted sections have no price at all.
  final bool showPrice;

  /// Full-screen mode is used when the sheet is pushed as a page (deep link).
  final bool isFullScreen;

  /// Set while the current user holds an active reservation. The primary
  /// buy/give action stays hidden until this moment passes.
  final DateTime? reservationEndsAt;

  /// Set while the current user's request waits for the seller. The primary
  /// buy/give action is hidden to avoid acting on a listing being requested.
  final bool hasPendingReservation;

  /// Watch state is only available where the caller owns the search state
  /// (the feed). Deep links open the sheet without these callbacks.
  final bool? isWatched;
  final VoidCallback? onToggleWatched;
  final bool? isCompared;
  final VoidCallback? onToggleCompare;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ListingContactCubit>(
          create: (_) => getIt<ListingContactCubit>(),
        ),
        BlocProvider<ProfileCubit>.value(value: getIt<ProfileCubit>()),
        BlocProvider<SessionCubit>.value(value: getIt<SessionCubit>()),
        BlocProvider<MyListingsCubit>(create: (_) => getIt<MyListingsCubit>()),
        BlocProvider<PurchasesCubit>(create: (_) => getIt<PurchasesCubit>()),
      ],
      child: _ListingDetailsView(
        listing: listing,
        showPrice: showPrice,
        isFullScreen: isFullScreen,
        reservationEndsAt: reservationEndsAt,
        hasPendingReservation: hasPendingReservation,
        isWatched: isWatched,
        onToggleWatched: onToggleWatched,
        isCompared: isCompared,
        onToggleCompare: onToggleCompare,
      ),
    );
  }
}

class _ListingDetailsView extends StatelessWidget {
  const _ListingDetailsView({
    required this.listing,
    required this.showPrice,
    required this.isFullScreen,
    required this.reservationEndsAt,
    required this.hasPendingReservation,
    required this.isWatched,
    required this.onToggleWatched,
    required this.isCompared,
    required this.onToggleCompare,
  });

  final ListingModel listing;
  final bool showPrice;
  final bool isFullScreen;
  final DateTime? reservationEndsAt;
  final bool hasPendingReservation;
  final bool? isWatched;
  final VoidCallback? onToggleWatched;
  final bool? isCompared;
  final VoidCallback? onToggleCompare;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocListener<ListingContactCubit, ListingContactState>(
      listenWhen: (previous, current) => current.isSent && !previous.isSent,
      listener: (context, state) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.listingBuyNowSentSnackbar)));
        Navigator.of(context).pop();
      },
      child: FractionallySizedBox(
        heightFactor: isFullScreen ? 1 : 0.8,
        child: Column(
          children: [
            if (!isFullScreen) ...[
              const SizedBox(height: 12),
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ],
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 8, 0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      listing.title,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  if (onToggleWatched != null)
                    IconButton(
                      key: const ValueKey('details-watch'),
                      icon: Icon(
                        isWatched ?? false
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: isWatched ?? false ? Colors.red : null,
                      ),
                      tooltip: isWatched ?? false
                          ? l10n.sellUnwatchTooltip
                          : l10n.sellWatchTooltip,
                      onPressed: onToggleWatched,
                    ),
                  if (onToggleCompare != null)
                    IconButton(
                      key: const ValueKey('details-compare'),
                      icon: Icon(
                        isCompared ?? false
                            ? Icons.compare_arrows
                            : Icons.compare_arrows_outlined,
                        color: isCompared ?? false ? Colors.blue : null,
                      ),
                      tooltip: isCompared ?? false
                          ? l10n.compareRemoveTooltip
                          : l10n.compareAddTooltip,
                      onPressed: onToggleCompare,
                    ),
                  IconButton(
                    icon: const Icon(Icons.share_outlined),
                    tooltip: l10n.listingShareTooltip,
                    onPressed: () => _share(context),
                  ),
                  PopupMenuButton<String>(
                    key: const ValueKey('details-report'),
                    tooltip: l10n.listingMoreActionsTooltip,
                    onSelected: (_) => showReportDialog(
                      context,
                      targetType: ReportTargetType.listing,
                      targetId: listing.id,
                    ),
                    itemBuilder: (context) => [
                      PopupMenuItem(
                        value: 'report',
                        child: Text(l10n.listingReportAction),
                      ),
                    ],
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    tooltip: l10n.closeButtonLabel,
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (listing.photoUrls.isNotEmpty) ...[
                      _PhotoGallery(urls: listing.photoUrls),
                      const SizedBox(height: 16),
                    ],
                    if (showPrice ||
                        listing.status != ListingStatus.active) ...[
                      _PriceAndStatus(listing: listing, showPrice: showPrice),
                      const SizedBox(height: 16),
                    ],
                    _DetailsWrap(listing: listing),
                    const SizedBox(height: 20),
                    _ContactActions(
                      listing: listing,
                      showPrice: showPrice,
                      reservationEndsAt: reservationEndsAt,
                      hasPendingReservation: hasPendingReservation,
                    ),
                    if (listing.description.trim().isNotEmpty) ...[
                      const SizedBox(height: 20),
                      _SectionTitle(l10n.listingFormDescriptionLabel),
                      const SizedBox(height: 8),
                      SelectableText(
                        listing.description,
                        style: const TextStyle(
                          fontSize: 14,
                          height: 1.45,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                    if (listing.defects.trim().isNotEmpty) ...[
                      const SizedBox(height: 20),
                      _SectionTitle(l10n.listingFormDefectsLabel),
                      const SizedBox(height: 8),
                      SelectableText(
                        listing.defects,
                        style: const TextStyle(
                          fontSize: 14,
                          height: 1.45,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                    if (listing.swapFor.trim().isNotEmpty) ...[
                      const SizedBox(height: 20),
                      _SectionTitle(l10n.listingFormSwapLabel),
                      const SizedBox(height: 8),
                      SelectableText(
                        listing.swapFor,
                        style: const TextStyle(
                          fontSize: 14,
                          height: 1.45,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                    const SizedBox(height: 20),
                    _LocationRow(listing: listing),
                    _OwnerActions(listing: listing),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _share(BuildContext context) async {
    final l10n = context.l10n;
    final priceLine = listing.pricePln > 0
        ? '\n${l10n.listingPriceLabel(listing.pricePln.toString())}'
        : '';
    try {
      await SharePlus.instance.share(
        ShareParams(text: '${listing.title}$priceLine\n${listing.district}'),
      );
    } catch (error) {
      debugPrint('❌ [ListingDetailsSheet] share error: $error');
    }
  }
}

class _GuestAccountNotice extends StatelessWidget {
  const _GuestAccountNotice();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.guestActionRequiresAccount,
            style: const TextStyle(fontSize: 13, color: Colors.black87),
          ),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerRight,
            child: FilledButton(
              key: const ValueKey('details-guest-register'),
              onPressed: () => openAccountRegistration(context),
              child: Text(l10n.createAccountButtonLabel),
            ),
          ),
        ],
      ),
    );
  }
}

class _ContactActions extends StatefulWidget {
  const _ContactActions({
    required this.listing,
    required this.showPrice,
    required this.reservationEndsAt,
    required this.hasPendingReservation,
  });

  final ListingModel listing;
  final bool showPrice;
  final DateTime? reservationEndsAt;
  final bool hasPendingReservation;

  @override
  State<_ContactActions> createState() => _ContactActionsState();
}

class _ContactActionsState extends State<_ContactActions> {
  Timer? _expiryTimer;

  @override
  void initState() {
    super.initState();
    _scheduleExpiry();
  }

  @override
  void didUpdateWidget(_ContactActions oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.reservationEndsAt != widget.reservationEndsAt) {
      _expiryTimer?.cancel();
      _scheduleExpiry();
    }
  }

  @override
  void dispose() {
    _expiryTimer?.cancel();
    super.dispose();
  }

  /// Rebuilds exactly when the reservation ends so the buy/give action comes
  /// back without requiring the user to reopen the sheet.
  void _scheduleExpiry() {
    final endsAt = widget.reservationEndsAt;
    if (endsAt == null) return;

    final remaining = endsAt.difference(DateTime.now());
    if (remaining <= Duration.zero) return;

    _expiryTimer = Timer(remaining, () {
      if (mounted) setState(() {});
    });
  }

  bool get _isReserved =>
      widget.reservationEndsAt?.isAfter(DateTime.now()) ?? false;

  bool get _hasPendingRequest =>
      widget.hasPendingReservation && !_isReserved;

  /// "Buy now" also records a purchase and hides the listing from the feed.
  /// Give-away ("Interesuje mnie") and wanted ("Mam to") listings stay public.
  bool get _shouldPurchase =>
      widget.showPrice &&
      widget.listing.pricePln > 0 &&
      !widget.listing.isWanted &&
      widget.listing.status == ListingStatus.active;

  Future<void> _handlePrimary(
    ListingContactCubit contactCubit,
    ({String label, String message}) action,
  ) async {
    // "Mam to" opens the full listing form; the resulting offer is delivered to
    // the wanted ad's author instead of creating a public listing.
    if (widget.listing.isWanted) {
      final navigator = Navigator.of(context);
      final listing = widget.listing;
      navigator.pop();
      await navigator.push(
        MaterialPageRoute<void>(
          builder: (_) => ListingFormScreen(
            offerTarget: OfferTarget(
              wantedListingId: listing.id,
              buyerId: listing.sellerId,
            ),
          ),
        ),
      );
      return;
    }

    if (_shouldPurchase) {
      final purchased = await context.read<PurchasesCubit>().purchaseListing(
        widget.listing,
      );
      if (!mounted || !purchased) return;
    }

    await contactCubit.sendBuyNowMessage(
      sellerId: widget.listing.sellerId,
      listingId: widget.listing.id,
      listingTitle: widget.listing.title,
      message: action.message,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<ListingContactCubit>();
    final purchaseState = context.watch<PurchasesCubit>().state;

    // Guests can browse, but buying and contacting sellers needs a real
    // account so the other side always has a reachable person.
    if (context.watch<SessionCubit>().state.isAnonymousUser) {
      return const _GuestAccountNotice();
    }

    return BlocBuilder<ListingContactCubit, ListingContactState>(
      builder: (context, state) {
        final action = (_isReserved || _hasPendingRequest)
            ? null
            : _primaryAction(context);
        final endsAt = widget.reservationEndsAt;
        final isBusy = state.isSending || purchaseState.isMutating;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (_hasPendingRequest) ...[
              Text(
                l10n.listingReservationPendingNotice,
                style: TextStyle(fontSize: 13, color: Colors.grey.shade700),
              ),
              const SizedBox(height: 10),
            ] else if (_isReserved && endsAt != null) ...[
              Text(
                l10n.listingReservationActiveNotice(
                  DateFormat.Hm().format(endsAt),
                ),
                style: TextStyle(fontSize: 13, color: Colors.grey.shade700),
              ),
              const SizedBox(height: 10),
            ],
            if (action != null) ...[
              FilledButton.icon(
                key: const ValueKey('details-reserve'),
                onPressed: isBusy
                    ? null
                    : () => _handlePrimary(cubit, action),
                icon: isBusy
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.shopping_bag_outlined),
                label: Text(action.label),
              ),
              const SizedBox(height: 10),
            ],
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                OutlinedButton.icon(
                  key: const ValueKey('details-chat'),
                  onPressed: () {
                    final navigator = Navigator.of(context);
                    navigator.pop();
                    navigator.push(
                      MaterialPageRoute<void>(
                        builder: (_) => const ChatScreen(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.chat_outlined),
                  label: Text(l10n.listingContactChatButton),
                ),
                if (widget.listing.phone.trim().isNotEmpty) ...[
                  OutlinedButton.icon(
                    key: const ValueKey('details-call'),
                    onPressed: () => _launchPhone(widget.listing.phone),
                    icon: const Icon(Icons.call_outlined),
                    label: Text(l10n.listingContactCallButton),
                  ),
                  OutlinedButton.icon(
                    key: const ValueKey('details-sms'),
                    onPressed: () => _launchSms(widget.listing.phone),
                    icon: const Icon(Icons.sms_outlined),
                    label: Text(l10n.listingContactSmsButton),
                  ),
                ],
              ],
            ),
            if (purchaseState.actionErrorKey != null) ...[
              const SizedBox(height: 10),
              SelectableText(
                messageForErrorKey(l10n, purchaseState.actionErrorKey),
                style: const TextStyle(color: Colors.red),
              ),
            ],
            if (state.errorKey != null) ...[
              const SizedBox(height: 10),
              SelectableText(
                messageForErrorKey(l10n, state.errorKey),
                style: const TextStyle(color: Colors.red),
              ),
            ],
          ],
        );
      },
    );
  }

  ({String label, String message})? _primaryAction(BuildContext context) {
    if (widget.listing.status != ListingStatus.active) return null;

    final l10n = context.l10n;
    if (widget.listing.isWanted) {
      return (
        label: l10n.listingHaveItButton,
        message: l10n.listingHaveItMessage,
      );
    }

    if (widget.showPrice) {
      return (
        label: l10n.listingBuyNowButton,
        message: l10n.listingBuyNowMessage,
      );
    }

    // Give-away section: the button copy follows the user's profile gender.
    final gender = context.watch<ProfileCubit>().state.profile?.gender ?? '';
    final label = switch (gender) {
      'female' => l10n.listingActionInterestedFemale,
      'male' => l10n.listingActionInterestedMale,
      _ => l10n.listingActionInterestedNeutral,
    };
    return (label: label, message: l10n.listingBuyNowMessage);
  }

  Future<void> _launchPhone(String phone) {
    return _launch(Uri(scheme: 'tel', path: phone.replaceAll(' ', '')));
  }

  Future<void> _launchSms(String phone) {
    return _launch(Uri(scheme: 'sms', path: phone.replaceAll(' ', '')));
  }

  Future<void> _launch(Uri uri) async {
    try {
      await launchUrl(uri);
    } catch (error) {
      debugPrint('❌ [ListingDetailsSheet] launch $uri error: $error');
    }
  }
}

class _PhotoGallery extends StatelessWidget {
  const _PhotoGallery({required this.urls});

  final List<String> urls;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: urls.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) => ClipRRect(
          key: ValueKey('details-photo-$index'),
          borderRadius: BorderRadius.circular(16),
          child: ListingPhotoImage(url: urls[index], width: 220),
        ),
      ),
    );
  }
}

class _PriceAndStatus extends StatelessWidget {
  const _PriceAndStatus({required this.listing, required this.showPrice});

  final ListingModel listing;
  final bool showPrice;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final statusLabel = switch (listing.status) {
      ListingStatus.active => null,
      ListingStatus.reserved => l10n.listingStatusReserved,
      ListingStatus.finished => l10n.listingStatusFinished,
    };

    return Row(
      children: [
        if (showPrice) ...[
          Text(
            l10n.listingPriceLabel(listing.pricePln.toString()),
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.blue,
            ),
          ),
          const SizedBox(width: 12),
        ],
        if (statusLabel != null)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.orange.shade50,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              statusLabel,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.orange,
              ),
            ),
          ),
      ],
    );
  }
}

class _DetailsWrap extends StatelessWidget {
  const _DetailsWrap({required this.listing});

  final ListingModel listing;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        if (listing.category.isNotEmpty)
          _DetailChip(
            icon: Icons.category_outlined,
            label: listingCategoryLabel(l10n, listing.category),
          ),
        if (listing.condition.isNotEmpty)
          _DetailChip(
            icon: Icons.verified_outlined,
            label: listingConditionLabel(l10n, listing.condition),
          ),
        if (listing.brand.isNotEmpty)
          _DetailChip(
            icon: Icons.local_offer_outlined,
            label: listingBrandLabel(l10n, listing.brand),
          ),
        if (listing.size.isNotEmpty)
          _DetailChip(icon: Icons.straighten, label: listing.size),
        if (listing.color.isNotEmpty)
          _DetailChip(
            icon: Icons.palette_outlined,
            label: listingColorLabel(l10n, listing.color),
          ),
        if (listing.gender.isNotEmpty)
          _DetailChip(
            icon: Icons.child_care,
            label: listingGenderLabel(l10n, listing.gender),
          ),
        if (listing.isNew)
          _DetailChip(
            icon: Icons.new_releases_outlined,
            label: l10n.sellNewBadge,
          ),
      ],
    );
  }
}

class _DetailChip extends StatelessWidget {
  const _DetailChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: Colors.blue),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Colors.blue,
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w700,
        color: Colors.black54,
      ),
    );
  }
}

class _LocationRow extends StatelessWidget {
  const _LocationRow({required this.listing});

  final ListingModel listing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.place_outlined, size: 16, color: Colors.grey),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            listing.district,
            style: const TextStyle(fontSize: 13, color: Colors.black54),
          ),
        ),
      ],
    );
  }
}

/// Owner-only destructive action. Lives in the details sheet so the seller can
/// remove a listing straight from the feed, not only from "My listings".
class _OwnerActions extends StatelessWidget {
  const _OwnerActions({required this.listing});

  final ListingModel listing;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SessionCubit, SessionState>(
      builder: (context, sessionState) {
        final isOwner =
            listing.sellerId.isNotEmpty &&
            sessionState.userIdOrNull == listing.sellerId;
        if (!isOwner) return const SizedBox.shrink();

        return BlocBuilder<MyListingsCubit, MyListingsState>(
          builder: (context, state) {
            final l10n = context.l10n;

            return Padding(
              padding: const EdgeInsets.only(top: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  OutlinedButton.icon(
                    key: const ValueKey('details-delete'),
                    onPressed: state.isMutating
                        ? null
                        : () => _confirmDelete(context),
                    icon: state.isMutating
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.delete_outline),
                    label: Text(l10n.myListingsDelete),
                  ),
                  if (state.actionErrorKey != null) ...[
                    const SizedBox(height: 10),
                    SelectableText(
                      messageForErrorKey(l10n, state.actionErrorKey),
                      style: const TextStyle(color: Colors.red),
                    ),
                  ],
                ],
              ),
            );
          },
        );
      },
    );
  }

  Future<void> _confirmDelete(BuildContext context) async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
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
      ),
    );
    if (confirmed != true || !context.mounted) return;

    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final cubit = context.read<MyListingsCubit>();

    await cubit.deleteListing(listing.id, photoUrls: listing.photoUrls);
    if (!context.mounted || cubit.state.actionErrorKey != null) return;

    navigator.pop();
    messenger.showSnackBar(SnackBar(content: Text(l10n.myListingsDeleted)));
  }
}
