import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../../app/moderation/models/report_target_type.dart';
import '../../../../../app/moderation/presentation/ui/report_dialog.dart';
import '../../../../../core/di/injection.dart';
import '../../../../../l10n/l10n.dart';
import '../../../../../shared/error_messages.dart';
import '../../../../chat/presentation/cubit/listing_contact_cubit.dart';
import '../../../../chat/presentation/ui/chat_screen.dart';
import '../../../../profiles/presentation/cubit/profile_cubit.dart';
import '../../../models/listing_model.dart';
import '../listing_filter_labels.dart';
import 'listing_photo_image.dart';

/// Read-only listing preview opened from the feed. Opening it also marks the
/// listing as viewed for the current user.
Future<void> showListingDetailsSheet(
  BuildContext context,
  ListingModel listing, {
  bool showPrice = true,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (_) => ListingDetailsSheet(listing: listing, showPrice: showPrice),
  );
}

class ListingDetailsSheet extends StatelessWidget {
  const ListingDetailsSheet({
    super.key,
    required this.listing,
    this.showPrice = true,
    this.isFullScreen = false,
  });

  final ListingModel listing;

  /// Give-away and wanted sections have no price at all.
  final bool showPrice;

  /// Full-screen mode is used when the sheet is pushed as a page (deep link).
  final bool isFullScreen;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ListingContactCubit>(
          create: (_) => getIt<ListingContactCubit>(),
        ),
        BlocProvider<ProfileCubit>.value(value: getIt<ProfileCubit>()),
      ],
      child: _ListingDetailsView(
        listing: listing,
        showPrice: showPrice,
        isFullScreen: isFullScreen,
      ),
    );
  }
}

class _ListingDetailsView extends StatelessWidget {
  const _ListingDetailsView({
    required this.listing,
    required this.showPrice,
    required this.isFullScreen,
  });

  final ListingModel listing;
  final bool showPrice;
  final bool isFullScreen;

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
                  IconButton(
                    icon: const Icon(Icons.share_outlined),
                    tooltip: l10n.listingShareTooltip,
                    onPressed: () => _share(context),
                  ),
                  PopupMenuButton<String>(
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
                    _ContactActions(listing: listing, showPrice: showPrice),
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
                    const SizedBox(height: 20),
                    _LocationRow(listing: listing),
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

class _ContactActions extends StatelessWidget {
  const _ContactActions({required this.listing, required this.showPrice});

  final ListingModel listing;
  final bool showPrice;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<ListingContactCubit>();

    return BlocBuilder<ListingContactCubit, ListingContactState>(
      builder: (context, state) {
        final action = _primaryAction(context);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (action != null) ...[
              FilledButton.icon(
                onPressed: state.isSending
                    ? null
                    : () => cubit.sendBuyNowMessage(
                        sellerId: listing.sellerId,
                        listingId: listing.id,
                        listingTitle: listing.title,
                        message: action.message,
                      ),
                icon: state.isSending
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
                if (listing.phone.trim().isNotEmpty) ...[
                  OutlinedButton.icon(
                    onPressed: () => _launchPhone(listing.phone),
                    icon: const Icon(Icons.call_outlined),
                    label: Text(l10n.listingContactCallButton),
                  ),
                  OutlinedButton.icon(
                    onPressed: () => _launchSms(listing.phone),
                    icon: const Icon(Icons.sms_outlined),
                    label: Text(l10n.listingContactSmsButton),
                  ),
                ],
              ],
            ),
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
    if (listing.status != ListingStatus.active) return null;

    final l10n = context.l10n;
    if (listing.isWanted) {
      return (
        label: l10n.listingHaveItButton,
        message: l10n.listingHaveItMessage,
      );
    }

    if (showPrice) {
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
    final l10n = context.l10n;
    final distance = NumberFormat(
      '0.0',
      Localizations.localeOf(context).languageCode,
    ).format(listing.distanceKm);

    return Row(
      children: [
        const Icon(Icons.place_outlined, size: 16, color: Colors.grey),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            '${listing.district} • ${l10n.sellDistanceLabel(distance)}',
            style: const TextStyle(fontSize: 13, color: Colors.black54),
          ),
        ),
      ],
    );
  }
}
