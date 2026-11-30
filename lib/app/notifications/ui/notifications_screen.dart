import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../features/chat/models/conversation_model.dart';
import '../../../features/chat/presentation/ui/chat_thread_screen.dart';
import '../../../features/listings/presentation/ui/listing_details_screen.dart';
import '../../../features/listings/presentation/ui/listing_filter_labels.dart';
import '../../../features/notifications/models/app_notification_model.dart';
import '../../../l10n/l10n.dart';
import '../../../shared/error_messages.dart';
import '../presentation/cubit/notifications_cubit.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.notificationsTitle),
        actions: [
          BlocBuilder<NotificationsCubit, NotificationsState>(
            builder: (context, state) {
              if (state.unreadCount == 0) return const SizedBox.shrink();
              return IconButton(
                key: const ValueKey('notifications-mark-all'),
                icon: const Icon(Icons.done_all),
                tooltip: l10n.notificationsMarkAllRead,
                onPressed: () =>
                    context.read<NotificationsCubit>().markAllRead(),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: BlocBuilder<NotificationsCubit, NotificationsState>(
          builder: (context, state) {
            if (state.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state.errorKey != null && state.notifications.isEmpty) {
              return _NotificationsError(
                message: messageForErrorKey(l10n, state.errorKey!),
                onRetry: () => context.read<NotificationsCubit>().retry(),
              );
            }

            if (state.notifications.isEmpty) {
              return const _NotificationsEmpty();
            }

            return ListView.separated(
              key: const ValueKey('notifications-list'),
              padding: const EdgeInsets.all(16),
              itemCount: state.notifications.length,
              separatorBuilder: (_, _) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final notification = state.notifications[index];
                return _NotificationTile(
                  key: ValueKey('notifications-item-${notification.id}'),
                  notification: notification,
                  onTap: () => _openNotification(context, notification),
                );
              },
            );
          },
        ),
      ),
    );
  }

  void _openNotification(BuildContext context, AppNotification notification) {
    context.read<NotificationsCubit>().markRead(notification.id);

    final conversationId = notification.conversationId;
    if (conversationId != null && conversationId.isNotEmpty) {
      final conversation = ConversationModel(
        id: conversationId,
        peerName: notification.peerName,
        listingTitle: notification.listingTitle,
        lastMessage: '',
        lastMessageAt: notification.createdAt,
      );
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => ChatThreadScreen(conversation: conversation),
        ),
      );
      return;
    }

    final listingId = notification.listingId;
    if (listingId != null && listingId.isNotEmpty) {
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => ListingDetailsScreen(listingId: listingId),
        ),
      );
    }
  }
}

class _NotificationTile extends StatelessWidget {
  const _NotificationTile({
    super.key,
    required this.notification,
    required this.onTap,
  });

  final AppNotification notification;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final isUnread = !notification.isRead;

    return Material(
      color: isUnread
          ? theme.colorScheme.primaryContainer.withValues(alpha: 0.35)
          : theme.colorScheme.surfaceContainerHighest,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(switch (notification.type) {
                AppNotificationType.message => Icons.chat_bubble_outline,
                AppNotificationType.listingMatch => Icons.sell_outlined,
                AppNotificationType.listingWatched =>
                  Icons.bookmark_add_outlined,
                AppNotificationType.reservation =>
                  Icons.event_available_outlined,
                AppNotificationType.reservationAccepted =>
                  Icons.check_circle_outline,
                AppNotificationType.reservationRejected =>
                  Icons.cancel_outlined,
                AppNotificationType.broadcast => Icons.campaign_outlined,
              }, color: theme.colorScheme.primary),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _title(l10n, notification),
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: isUnread
                            ? FontWeight.w700
                            : FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _body(l10n, notification),
                      style: theme.textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      _timestamp(context, notification.createdAt),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              if (isUnread)
                Padding(
                  padding: const EdgeInsets.only(left: 8, top: 4),
                  child: Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  String _title(AppLocalizations l10n, AppNotification notification) {
    return switch (notification.type) {
      AppNotificationType.message => l10n.notificationsNewMessageTitle,
      AppNotificationType.listingMatch => l10n.notificationsListingMatchTitle,
      AppNotificationType.listingWatched =>
        l10n.notificationsListingWatchedTitle,
      AppNotificationType.reservation => l10n.notificationsReservationTitle,
      AppNotificationType.reservationAccepted =>
        l10n.notificationsReservationAcceptedTitle,
      AppNotificationType.reservationRejected =>
        l10n.notificationsReservationRejectedTitle,
      AppNotificationType.broadcast => l10n.notificationsBroadcastTitle,
    };
  }

  String _body(AppLocalizations l10n, AppNotification notification) {
    return switch (notification.type) {
      AppNotificationType.message => l10n.notificationsNewMessageBody(
        notification.listingTitle,
      ),
      AppNotificationType.listingMatch => l10n.notificationsListingMatchBody(
        notification.listingTitle,
        _searchLabel(l10n, notification),
      ),
      AppNotificationType.listingWatched =>
        l10n.notificationsListingWatchedBody(notification.listingTitle),
      AppNotificationType.reservation => l10n.notificationsReservationBody(
        notification.listingTitle,
        notification.peerName.isEmpty
            ? l10n.notificationsReservationUnknownName
            : notification.peerName,
      ),
      AppNotificationType.reservationAccepted =>
        l10n.notificationsReservationAcceptedBody(
          notification.listingTitle,
          notification.peerName.isEmpty
              ? l10n.notificationsReservationUnknownName
              : notification.peerName,
        ),
      AppNotificationType.reservationRejected =>
        l10n.notificationsReservationRejectedBody(
          notification.listingTitle,
        ),
      AppNotificationType.broadcast => notification.searchQuery,
    };
  }

  String _searchLabel(AppLocalizations l10n, AppNotification notification) {
    if (notification.searchQuery.isNotEmpty) return notification.searchQuery;
    if (notification.searchCategory.isNotEmpty) {
      return listingCategoryLabel(l10n, notification.searchCategory);
    }
    return l10n.savedSearchesAllListings;
  }

  String _timestamp(BuildContext context, DateTime createdAt) {
    final localizations = MaterialLocalizations.of(context);
    final date = localizations.formatShortDate(createdAt);
    final time = localizations.formatTimeOfDay(
      TimeOfDay.fromDateTime(createdAt),
      alwaysUse24HourFormat: true,
    );
    return '$date, $time';
  }
}

class _NotificationsEmpty extends StatelessWidget {
  const _NotificationsEmpty();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    return Center(
      key: const ValueKey('notifications-empty'),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.notifications_none,
              size: 56,
              color: theme.colorScheme.onSurfaceVariant,
            ),
            const SizedBox(height: 16),
            Text(
              l10n.notificationsEmpty,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyLarge,
            ),
          ],
        ),
      ),
    );
  }
}

class _NotificationsError extends StatelessWidget {
  const _NotificationsError({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Center(
      key: const ValueKey('notifications-error'),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SelectableText(message, textAlign: TextAlign.center),
            const SizedBox(height: 16),
            FilledButton(
              key: const ValueKey('notifications-retry'),
              onPressed: onRetry,
              child: Text(l10n.retryButtonLabel),
            ),
          ],
        ),
      ),
    );
  }
}
